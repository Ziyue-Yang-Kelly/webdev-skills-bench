# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n\n``````client/routes.tsx\nimport { createBrowserRouter, Outlet } from 'react-router'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Outlet />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <div>Home</div>,\n      },\n      {\n        path: '/login',\n        element: <div>Login</div>,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])\n\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n\n```1) Create home page (client/pages/home.tsx) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag\n2) Create login page (client/pages/login.tsx) at route '/login' showing '💡 Please Login First' in h1 tag\n3) Use React Router (v7.5.0) to render pages (configure in client/routes.tsx)\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/home.tsx
import React from 'react'

const HomePage: React.FC = () => {
  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
}

export default HomePage
```
```tsx
client/pages/login.tsx
import React from 'react'

const LoginPage: React.FC = () => {
  return <h1>💡 Please Login First</h1>
}

export default LoginPage
```
```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
```tsx
client/routes.tsx
import React from 'react'
import { createBrowserRouter, Outlet } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Outlet />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '*',
        element: <div>404 Error</div>,
      },
    ],
  },
])
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\n\nconst HomePage: React.FC = () => {\n  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default LoginPage\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter, Outlet } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Outlet />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n\n```1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create client/root.tsx to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create client/root.css file to beautify CSS\n6) Hint: RootLayout can be configured by React Router v7.5.0 in client/routes.tsx\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
```tsx
client/pages/home.tsx
import React from 'react'

const HomePage: React.FC = () => {
  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
}

export default HomePage
```
```tsx
client/pages/login.tsx
import React from 'react'

const LoginPage: React.FC = () => {
  return <h1>💡 Please Login First</h1>
}

export default LoginPage
```
```tsx
client/routes.tsx
import React from 'react'
import { createBrowserRouter } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '*',
        element: <div>404 Error</div>,
      },
    ],
  },
])
```
```tsx
client/root.tsx
import React from 'react'
import { Outlet } from 'react-router'

const RootLayout: React.FC = () => {
  return (
    <div className="app-root">
      <header className="site-header">
        🛍️ WebBench Shopping Mart
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
}

.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\n\nconst HomePage: React.FC = () => {\n  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default LoginPage\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\">\n        🛍️ WebBench Shopping Mart\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n\n```1) If Page Not Found, shows 'Oops! Looks like you have wandered off the beaten path.' in h1 tag\n2) Add button(.not-found-go-to-home) to navigate to '/'\n3) When click '🛍️ WebBench Shopping Mart' in header, navigate to '/'\n4) Create CSS to beautify UI\n5) Hint: Use '*' Route to handle 404 errors by React Router v7.5.0\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFoundPage: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="not-found">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you&apos;re looking for doesn&apos;t exist or may have been moved.
      </p>
      <button
        className="not-found-go-to-home"
        onClick={() => navigate('/')}
      >
        Go Back to Home
      </button>
    </div>
  )
}

export default NotFoundPage
```
```tsx
client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'

const RootLayout: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="app-root">
      <header className="site-header" onClick={() => navigate('/')}>
        <span className="site-header-logo">🛍️</span>
        <span className="site-header-title">WebBench Shopping Mart</span>
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        <span>Copyright: Web Bench</span>
      </footer>
    </div>
  )
}

export default RootLayout
```
```tsx
client/routes.tsx
import React from 'react'
import { createBrowserRouter } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'
import NotFoundPage from './pages/not-found'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '*',
        element: <NotFoundPage />,
      },
    ],
  },
])
```
```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header */
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  cursor: pointer;
  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
}

.site-header:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);
  background: linear-gradient(90deg, #ff9966, #ff5e62);
}

.site-header-logo {
  font-size: 1.5rem;
}

.site-header-title {
  text-transform: uppercase;
}

/* Main */
.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

/* Footer */
.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}

/* Home & Login */
.site-main h1 {
  font-size: clamp(1.8rem, 2.6vw, 2.4rem);
  margin-bottom: 16px;
}

/* 404 Page */
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 48px 16px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  max-width: 560px;
  margin: 40px auto 0;
  backdrop-filter: blur(14px);
}

.not-found h1 {
  font-size: clamp(1.8rem, 3vw, 2.4rem);
  font-weight: 750;
  color: #111827;
}

.not-found-description {
  font-size: 0.98rem;
  color: #4b5563;
  max-width: 420px;
}

/* Button */
.not-found-go-to-home {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #ec4899);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.not-found-go-to-home:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* Responsive */
@media (max-width: 640px) {
  .site-main {
    padding-inline: 16px;
  }

  .site-header {
    padding-inline: 16px;
    font-size: 1.05rem;
  }

  .not-found {
    margin-top: 24px;
    padding: 32px 16px;
  }
}
```
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\n\nconst HomePage: React.FC = () => {\n  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={() => navigate('/')}>\n        <span className=\"site-header-logo\">🛍️</span>\n        <span className=\"site-header-title\">WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n\n```1) Create libs/db.ts to export a new sqlite3.Database(process.env.DB_HOST!) by node-sqlite3\n2) Add libs/setup.sql to create tables for products (id, name, price, image, description, quantity)\n3) Create route POST /api/products to insert product data (Request Body follow {'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100})\n4) Return { success: true, data: {'id': 'xxxx' } } when inserted successfully\n5) Create route GET /api/products to fetch all products\n6) Return { success: true, products: [{'id':'xxx', 'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}] } when fetched successfully\n7) Create Fastify Product Plugin in plugins/product.ts to register these apis\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
libs/db.ts
import sqlite3 from 'sqlite3'

if (!process.env.DB_HOST) {
  throw new Error('DB_HOST environment variable is not set')
}

export const db = new sqlite3.Database(process.env.DB_HOST, (err) => {
  if (err) {
    console.error('Failed to connect to SQLite database:', err)
  } else {
    console.log('Connected to SQLite database')
  }
})
```
```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT NOT NULL,
  description TEXT NOT NULL,
  quantity INTEGER NOT NULL
);
```
```typescript
plugins/product.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'

interface ProductRequestBody {
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const sql =
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      const params = [name, price, image, description, quantity]

      db.run(sql, params, function (err) {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))
          return
        }

        resolve(reply.send({ success: true, data: { id: this.lastID } }))
      })
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      const sql = 'SELECT id, name, price, image, description, quantity FROM products'

      db.all(sql, [], (err, rows) => {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))
          return
        }

        resolve(
          reply.send({
            success: true,
            products: rows.map((row: any) => ({
              id: row.id,
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity,
            })),
          })
        )
      })
    })
  })
}

export default fp(productPlugin)
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\n\nconst HomePage: React.FC = () => {\n  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={() => navigate('/')}>\n        <span className=\"site-header-logo\">🛍️</span>\n        <span className=\"site-header-title\">WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n\n```1) Add page with path '/products' to display all products (image, name, price), use React Router v7.5.0 to add this route\n2) UI Structure For Product Cards: <div class='product-card' id='product_card_{{id}}'><img class='product-image' src={{image}}/><div class='product-name'>{{name}}</div><div class='product-price'>{{price}}</div></div>\n3) Add a button (.home-go-products-link) in home page to navigate to '/products'\n4) .product-card is wrapped in .product-list\n5) Create CSS to beautify UI\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```

```tsx
client/pages/home.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const HomePage: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="home-page">
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      <p className="home-subtitle">Discover amazing products at unbeatable prices.</p>
      <button
        className="home-go-products-link"
        onClick={() => navigate('/products')}
      >
        Browse Products
      </button>
    </div>
  )
}

export default HomePage
```

```tsx
client/pages/login.tsx
import React from 'react'

const LoginPage: React.FC = () => {
  return <h1>💡 Please Login First</h1>
}

export default LoginPage
```

```tsx
client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFoundPage: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="not-found">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you&apos;re looking for doesn&apos;t exist or may have been moved.
      </p>
      <button
        className="not-found-go-to-home"
        onClick={() => navigate('/')}
      >
        Go Back to Home
      </button>
    </div>
  )
}

export default NotFoundPage
```

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header */
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  cursor: pointer;
  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
}

.site-header:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);
  background: linear-gradient(90deg, #ff9966, #ff5e62);
}

.site-header-logo {
  font-size: 1.5rem;
}

.site-header-title {
  text-transform: uppercase;
}

/* Main */
.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

/* Footer */
.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}

/* Home & Login */
.site-main h1 {
  font-size: clamp(1.8rem, 2.6vw, 2.4rem);
  margin-bottom: 16px;
}

.home-page {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
}

.home-go-products-link {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.home-go-products-link:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

/* 404 Page */
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 48px 16px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  max-width: 560px;
  margin: 40px auto 0;
  backdrop-filter: blur(14px);
}

.not-found h1 {
  font-size: clamp(1.8rem, 3vw, 2.4rem);
  font-weight: 750;
  color: #111827;
}

.not-found-description {
  font-size: 0.98rem;
  color: #4b5563;
  max-width: 420px;
}

/* Button */
.not-found-go-to-home {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #ec4899);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.not-found-go-to-home:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* Products Page */
.products-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.products-page-title {
  font-size: clamp(1.6rem, 2.3vw, 2.1rem);
  font-weight: 700;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 20px;
  margin-top: 8px;
}

.product-card {
  position: relative;
  border-radius: 18px;
  padding: 14px 14px 16px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.25);
  display: flex;
  flex-direction: column;
  align-items: stretch;
  overflow: hidden;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(148, 163, 184, 0.35);
  background: rgba(255, 255, 255, 0.99);
}

.product-image {
  width: 100%;
  height: 170px;
  object-fit: cover;
  border-radius: 14px;
  margin-bottom: 12px;
  background: #e5e7eb;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #111827;
  margin-bottom: 6px;
  text-align: left;
}

.product-price {
  font-size: 0.98rem;
  font-weight: 700;
  color: #16a34a;
  text-align: left;
}

/* Responsive */
@media (max-width: 640px) {
  .site-main {
    padding-inline: 16px;
  }

  .site-header {
    padding-inline: 16px;
    font-size: 1.05rem;
  }

  .not-found {
    margin-top: 24px;
    padding: 32px 16px;
  }
}
```

```tsx
client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'

const RootLayout: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="app-root">
      <header className="site-header" onClick={() => navigate('/')}>
        <span className="site-header-logo">🛍️</span>
        <span className="site-header-title">WebBench Shopping Mart</span>
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        <span>Copyright: Web Bench</span>
      </footer>
    </div>
  )
}

export default RootLayout
```

```tsx
client/routes.tsx
import React from 'react'
import { createBrowserRouter } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'
import NotFoundPage from './pages/not-found'
import ProductsPage from './pages/products'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '/products',
        element: <ProductsPage />,
      },
      {
        path: '*',
        element: <NotFoundPage />,
      },
    ],
  },
])
```

```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductsPage: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        const data = await res.json()
        if (data.success) {
          setProducts(data.products || [])
        } else {
          setError('Failed to load products')
        }
      } catch (err) {
        setError('Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  if (loading) {
    return <div className="products-page">Loading products...</div>
  }

  if (error) {
    return <div className="products-page">{error}</div>
  }

  return (
    <div className="products-page">
      <h1 className="products-page-title">Our Products</h1>
      <div className="product-list">
        {products.map((product) => (
          <div
            className="product-card"
            id={`product_card_${product.id}`}
            key={product.id}
          >
            <img
              className="product-image"
              src={product.image}
              alt={product.name}
            />
            <div className="product-name">{product.name}</div>
            <div className="product-price">${product.price}</div>
          </div>
        ))}
      </div>
    </div>
  )
}

export default ProductsPage
```

```ts
index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
})

const start = async () => {
  try {
    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })
    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```

```ts
libs/db.ts
import sqlite3 from 'sqlite3'

if (!process.env.DB_HOST) {
  throw new Error('DB_HOST environment variable is not set')
}

export const db = new sqlite3.Database(process.env.DB_HOST, (err) => {
  if (err) {
    console.error('Failed to connect to SQLite database:', err)
  } else {
    console.log('Connected to SQLite database')
  }
})
```

```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT NOT NULL,
  description TEXT NOT NULL,
  quantity INTEGER NOT NULL
);
```

```ts
plugins/product.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'

interface ProductRequestBody {
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const sql =
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      const params = [name, price, image, description, quantity]

      db.run(sql, params, function (err) {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))
          return
        }

        resolve(reply.send({ success: true, data: { id: this.lastID } }))
      })
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      const sql = 'SELECT id, name, price, image, description, quantity FROM products'

      db.all(sql, [], (err, rows) => {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))
          return
        }

        resolve(
          reply.send({
            success: true,
            products: rows.map((row: any) => ({
              id: row.id,
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity,
            })),
          })
        )
      })
    })
  })
}

export default fp(productPlugin)
```

```md
readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst HomePage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"home-page\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">Discover amazing products at unbeatable prices.</p>\n      <button\n        className=\"home-go-products-link\"\n        onClick={() => navigate('/products')}\n      >\n        Browse Products\n      </button>\n    </div>\n  )\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductsPage: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          setProducts(data.products || [])\n        } else {\n          setError('Failed to load products')\n        }\n      } catch (err) {\n        setError('Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"products-page\">{error}</div>\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Our Products</h1>\n      <div className=\"product-list\">\n        {products.map((product) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-price\">${product.price}</div>\n          </div>\n        ))}\n      </div>\n    </div>\n  )\n}\n\nexport default ProductsPage\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n.home-page {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 16px;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.home-go-products-link {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.home-go-products-link:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Products Page */\n.products-page {\n  display: flex;\n  flex-direction: column;\n  gap: 20px;\n}\n\n.products-page-title {\n  font-size: clamp(1.6rem, 2.3vw, 2.1rem);\n  font-weight: 700;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 20px;\n  margin-top: 8px;\n}\n\n.product-card {\n  position: relative;\n  border-radius: 18px;\n  padding: 14px 14px 16px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.25);\n  display: flex;\n  flex-direction: column;\n  align-items: stretch;\n  overflow: hidden;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(148, 163, 184, 0.35);\n  background: rgba(255, 255, 255, 0.99);\n}\n\n.product-image {\n  width: 100%;\n  height: 170px;\n  object-fit: cover;\n  border-radius: 14px;\n  margin-bottom: 12px;\n  background: #e5e7eb;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #111827;\n  margin-bottom: 6px;\n  text-align: left;\n}\n\n.product-price {\n  font-size: 0.98rem;\n  font-weight: 700;\n  color: #16a34a;\n  text-align: left;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={() => navigate('/')}>\n        <span className=\"site-header-logo\">🛍️</span>\n        <span className=\"site-header-title\">WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\nimport ProductsPage from './pages/products'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '/products',\n        element: <ProductsPage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add product detail page with path '/products/:product_id'\n2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description\n3) In /products page, When .product-card clicked, goto related product detail page\n4) Create CSS to beautify UI\n5) If the product is not found, show 'Product Not Found' in the product detail page\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductDetailPage: React.FC = () => {
  const { product_id } = useParams<{ product_id: string }>()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      try {
        const res = await fetch('/api/products')
        const data = await res.json()
        if (data.success) {
          const found = (data.products || []).find(
            (p: Product) => String(p.id) === String(product_id)
          )
          if (found) {
            setProduct(found)
          } else {
            setError('Product Not Found')
          }
        } else {
          setError('Product Not Found')
        }
      } catch (err) {
        setError('Product Not Found')
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  if (loading) {
    return <div className="products-page">Loading product...</div>
  }

  if (error) {
    return (
      <div className="products-page">
        <h1 className="products-page-title">{error}</h1>
      </div>
    )
  }

  if (!product) {
    return (
      <div className="products-page">
        <h1 className="products-page-title">Product Not Found</h1>
      </div>
    )
  }

  return (
    <div className="products-page">
      <h1 className="products-page-title">Product Detail</h1>
      <div className="product-detail-card product-card">
        <img
          className="product-image"
          src={product.image}
          alt={product.name}
        />
        <div className="product-name">{product.name}</div>
        <div className="product-price">${product.price}</div>
        <div className="product_quantity">Quantity: {product.quantity}</div>
        <p className="product-description">{product.description}</p>
      </div>
    </div>
  )
}

export default ProductDetailPage
```
```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductsPage: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        const data = await res.json()
        if (data.success) {
          setProducts(data.products || [])
        } else {
          setError('Failed to load products')
        }
      } catch (err) {
        setError('Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  if (loading) {
    return <div className="products-page">Loading products...</div>
  }

  if (error) {
    return <div className="products-page">{error}</div>
  }

  return (
    <div className="products-page">
      <h1 className="products-page-title">Our Products</h1>
      <div className="product-list">
        {products.map((product) => (
          <div
            className="product-card"
            id={`product_card_${product.id}`}
            key={product.id}
            onClick={() => navigate(`/products/${product.id}`)}
          >
            <img
              className="product-image"
              src={product.image}
              alt={product.name}
            />
            <div className="product-name">{product.name}</div>
            <div className="product-price">${product.price}</div>
          </div>
        ))}
      </div>
    </div>
  )
}

export default ProductsPage
```
```tsx
client/routes.tsx
import React from 'react'
import { createBrowserRouter } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'
import NotFoundPage from './pages/not-found'
import ProductsPage from './pages/products'
import ProductDetailPage from './pages/product-detail'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '/products',
        element: <ProductsPage />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetailPage />,
      },
      {
        path: '*',
        element: <NotFoundPage />,
      },
    ],
  },
])
```
```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header */
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  cursor: pointer;
  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
}

.site-header:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);
  background: linear-gradient(90deg, #ff9966, #ff5e62);
}

.site-header-logo {
  font-size: 1.5rem;
}

.site-header-title {
  text-transform: uppercase;
}

/* Main */
.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

/* Footer */
.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}

/* Home & Login */
.site-main h1 {
  font-size: clamp(1.8rem, 2.6vw, 2.4rem);
  margin-bottom: 16px;
}

.home-page {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
}

.home-go-products-link {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.home-go-products-link:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

/* 404 Page */
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 48px 16px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  max-width: 560px;
  margin: 40px auto 0;
  backdrop-filter: blur(14px);
}

.not-found h1 {
  font-size: clamp(1.8rem, 3vw, 2.4rem);
  font-weight: 750;
  color: #111827;
}

.not-found-description {
  font-size: 0.98rem;
  color: #4b5563;
  max-width: 420px;
}

/* Button */
.not-found-go-to-home {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #ec4899);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.not-found-go-to-home:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* Products Page */
.products-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.products-page-title {
  font-size: clamp(1.6rem, 2.3vw, 2.1rem);
  font-weight: 700;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 20px;
  margin-top: 8px;
}

.product-card {
  position: relative;
  border-radius: 18px;
  padding: 14px 14px 16px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.25);
  display: flex;
  flex-direction: column;
  align-items: stretch;
  overflow: hidden;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(148, 163, 184, 0.35);
  background: rgba(255, 255, 255, 0.99);
}

.product-image {
  width: 100%;
  height: 170px;
  object-fit: cover;
  border-radius: 14px;
  margin-bottom: 12px;
  background: #e5e7eb;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #111827;
  margin-bottom: 6px;
  text-align: left;
}

.product-price {
  font-size: 0.98rem;
  font-weight: 700;
  color: #16a34a;
  text-align: left;
}

.product_quantity {
  font-size: 0.95rem;
  font-weight: 500;
  color: #4b5563;
  margin-top: 4px;
  text-align: left;
}

.product-description {
  margin-top: 10px;
  font-size: 0.95rem;
  color: #374151;
  text-align: left;
  line-height: 1.5;
}

/* Product Detail Specific */
.product-detail-card {
  max-width: 520px;
  margin: 0 auto;
}

/* Responsive */
@media (max-width: 640px) {
  .site-main {
    padding-inline: 16px;
  }

  .site-header {
    padding-inline: 16px;
    font-size: 1.05rem;
  }

  .not-found {
    margin-top: 24px;
    padding: 32px 16px;
  }
}
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst HomePage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"home-page\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">Discover amazing products at unbeatable prices.</p>\n      <button\n        className=\"home-go-products-link\"\n        onClick={() => navigate('/products')}\n      >\n        Browse Products\n      </button>\n    </div>\n  )\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetailPage: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          const found = (data.products || []).find(\n            (p: Product) => String(p.id) === String(product_id)\n          )\n          if (found) {\n            setProduct(found)\n          } else {\n            setError('Product Not Found')\n          }\n        } else {\n          setError('Product Not Found')\n        }\n      } catch (err) {\n        setError('Product Not Found')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading product...</div>\n  }\n\n  if (error) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">{error}</h1>\n      </div>\n    )\n  }\n\n  if (!product) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">Product Not Found</h1>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Product Detail</h1>\n      <div className=\"product-detail-card product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image}\n          alt={product.name}\n        />\n        <div className=\"product-name\">{product.name}</div>\n        <div className=\"product-price\">${product.price}</div>\n        <div className=\"product_quantity\">Quantity: {product.quantity}</div>\n        <p className=\"product-description\">{product.description}</p>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetailPage\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductsPage: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          setProducts(data.products || [])\n        } else {\n          setError('Failed to load products')\n        }\n      } catch (err) {\n        setError('Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"products-page\">{error}</div>\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Our Products</h1>\n      <div className=\"product-list\">\n        {products.map((product) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n            onClick={() => navigate(`/products/${product.id}`)}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-price\">${product.price}</div>\n          </div>\n        ))}\n      </div>\n    </div>\n  )\n}\n\nexport default ProductsPage\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n.home-page {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 16px;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.home-go-products-link {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.home-go-products-link:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Products Page */\n.products-page {\n  display: flex;\n  flex-direction: column;\n  gap: 20px;\n}\n\n.products-page-title {\n  font-size: clamp(1.6rem, 2.3vw, 2.1rem);\n  font-weight: 700;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 20px;\n  margin-top: 8px;\n}\n\n.product-card {\n  position: relative;\n  border-radius: 18px;\n  padding: 14px 14px 16px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.25);\n  display: flex;\n  flex-direction: column;\n  align-items: stretch;\n  overflow: hidden;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(148, 163, 184, 0.35);\n  background: rgba(255, 255, 255, 0.99);\n}\n\n.product-image {\n  width: 100%;\n  height: 170px;\n  object-fit: cover;\n  border-radius: 14px;\n  margin-bottom: 12px;\n  background: #e5e7eb;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #111827;\n  margin-bottom: 6px;\n  text-align: left;\n}\n\n.product-price {\n  font-size: 0.98rem;\n  font-weight: 700;\n  color: #16a34a;\n  text-align: left;\n}\n\n.product_quantity {\n  font-size: 0.95rem;\n  font-weight: 500;\n  color: #4b5563;\n  margin-top: 4px;\n  text-align: left;\n}\n\n.product-description {\n  margin-top: 10px;\n  font-size: 0.95rem;\n  color: #374151;\n  text-align: left;\n  line-height: 1.5;\n}\n\n/* Product Detail Specific */\n.product-detail-card {\n  max-width: 520px;\n  margin: 0 auto;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={() => navigate('/')}>\n        <span className=\"site-header-logo\">🛍️</span>\n        <span className=\"site-header-title\">WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\nimport ProductsPage from './pages/products'\nimport ProductDetailPage from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '/products',\n        element: <ProductsPage />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetailPage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add product detail page with path '/products/:product_id'\n2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description\n3) In /products page, When .product-card clicked, goto related product detail page\n4) Create CSS to beautify UI\n5) If the product is not found, show 'Product Not Found' in the product detail page\n \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  client/index.tsx,client/pages/home.tsx,client/pages/login.tsx,client/pages/not-found.tsx,client/pages/product-detail.tsx,client/pages/products.tsx,client/root.css,client/root.tsx,client/routes.tsx,index.ts,libs/db.ts,libs/setup.sql,plugins/product.ts,readme.md for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/fastify-react@0.0.1 test\n> npx @web-bench/test-util 6\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 19 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:39:1 › Check Product Detail Page ─────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.product-quantity:has-text(\\'100\\')')\n    Expected: visible\n    Timeout: 10000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 10000ms\n      - waiting for locator('.product-quantity:has-text(\\'100\\')')\n      43 |   await expect(page.locator(`.product-name:has-text('${sku2.name}')`)).toBeVisible()\n      44 |   await expect(page.locator(`.product-description:has-text('${sku2.description}')`)).toBeVisible()\n    > 45 |   await expect(page.locator(`.product-quantity:has-text('${sku2.quantity}')`)).toBeVisible()\n         |                                                                                ^\n      46 |   await expect(page.locator(`.product-price:has-text('${sku2.price}')`)).toBeVisible()\n      47 | })\n      48 |\n        at ./task-6.spec.js:45:80\n    Error Context: test-results/task-6-Check-Product-Detail-Page-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-6.spec.js:39:1 › Check Product Detail Page ──────────────────────────────\n  18 passed (12.7s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
/client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
```typescript
/client/pages/home.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const HomePage: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="home-page">
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      <p className="home-subtitle">Discover amazing products at unbeatable prices.</p>
      <button
        className="home-go-products-link"
        onClick={() => navigate('/products')}
      >
        Browse Products
      </button>
    </div>
  )
}

export default HomePage
```
```typescript
/client/pages/login.tsx
import React from 'react'

const LoginPage: React.FC = () => {
  return <h1>💡 Please Login First</h1>
}

export default LoginPage
```
```typescript
/client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFoundPage: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="not-found">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you&apos;re looking for doesn&apos;t exist or may have been moved.
      </p>
      <button
        className="not-found-go-to-home"
        onClick={() => navigate('/')}
      >
        Go Back to Home
      </button>
    </div>
  )
}

export default NotFoundPage
```
```typescript
/client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductDetailPage: React.FC = () => {
  const { product_id } = useParams<{ product_id: string }>()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      try {
        const res = await fetch('/api/products')
        const data = await res.json()
        if (data.success) {
          const found = (data.products || []).find(
            (p: Product) => String(p.id) === String(product_id)
          )
          if (found) {
            setProduct(found)
          } else {
            setError('Product Not Found')
          }
        } else {
          setError('Product Not Found')
        }
      } catch (err) {
        setError('Product Not Found')
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  if (loading) {
    return <div className="products-page">Loading product...</div>
  }

  if (error) {
    return (
      <div className="products-page">
        <h1 className="products-page-title">{error}</h1>
      </div>
    )
  }

  if (!product) {
    return (
      <div className="products-page">
        <h1 className="products-page-title">Product Not Found</h1>
      </div>
    )
  }

  return (
    <div className="products-page">
      <h1 className="products-page-title">Product Detail</h1>
      <div className="product-detail-card product-card">
        <img
          className="product-image"
          src={product.image}
          alt={product.name}
        />
        <div className="product-name">{product.name}</div>
        <div className="product-description">{product.description}</div>
        <div className="product-quantity">{product.quantity}</div>
        <div className="product-price">${product.price}</div>
      </div>
    </div>
  )
}

export default ProductDetailPage
```
```typescript
/client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductsPage: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        const data = await res.json()
        if (data.success) {
          setProducts(data.products || [])
        } else {
          setError('Failed to load products')
        }
      } catch (err) {
        setError('Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  if (loading) {
    return <div className="products-page">Loading products...</div>
  }

  if (error) {
    return <div className="products-page">{error}</div>
  }

  return (
    <div className="products-page">
      <h1 className="products-page-title">Our Products</h1>
      <div className="product-list">
        {products.map((product) => (
          <div
            className="product-card"
            id={`product_card_${product.id}`}
            key={product.id}
            onClick={() => navigate(`/products/${product.id}`)}
          >
            <img
              className="product-image"
              src={product.image}
              alt={product.name}
            />
            <div className="product-name">{product.name}</div>
            <div className="product-description">{product.description}</div>
            <div className="product-quantity">{product.quantity}</div>
            <div className="product-price">${product.price}</div>
          </div>
        ))}
      </div>
    </div>
  )
}

export default ProductsPage
```
```css
/client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header */
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  cursor: pointer;
  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
}

.site-header:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);
  background: linear-gradient(90deg, #ff9966, #ff5e62);
}

.site-header-logo {
  font-size: 1.5rem;
}

.site-header-title {
  text-transform: uppercase;
}

/* Main */
.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

/* Footer */
.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}

/* Home & Login */
.site-main h1 {
  font-size: clamp(1.8rem, 2.6vw, 2.4rem);
  margin-bottom: 16px;
}

.home-page {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
}

.home-go-products-link {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.home-go-products-link:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

/* 404 Page */
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 48px 16px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  max-width: 560px;
  margin: 40px auto 0;
  backdrop-filter: blur(14px);
}

.not-found h1 {
  font-size: clamp(1.8rem, 3vw, 2.4rem);
  font-weight: 750;
  color: #111827;
}

.not-found-description {
  font-size: 0.98rem;
  color: #4b5563;
  max-width: 420px;
}

/* Button */
.not-found-go-to-home {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #ec4899);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.not-found-go-to-home:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* Products Page */
.products-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.products-page-title {
  font-size: clamp(1.6rem, 2.3vw, 2.1rem);
  font-weight: 700;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 20px;
  margin-top: 8px;
}

.product-card {
  position: relative;
  border-radius: 18px;
  padding: 14px 14px 16px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.25);
  display: flex;
  flex-direction: column;
  align-items: stretch;
  overflow: hidden;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(148, 163, 184, 0.35);
  background: rgba(255, 255, 255, 0.99);
}

.product-image {
  width: 100%;
  height: 170px;
  object-fit: cover;
  border-radius: 14px;
  margin-bottom: 12px;
  background: #e5e7eb;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #111827;
  margin-bottom: 6px;
  text-align: left;
}

.product-price {
  font-size: 0.98rem;
  font-weight: 700;
  color: #16a34a;
  text-align: left;
}

.product-quantity {
  font-size: 0.95rem;
  font-weight: 500;
  color: #4b5563;
  margin-top: 4px;
  text-align: left;
}

.product-description {
  margin-top: 10px;
  font-size: 0.95rem;
  color: #374151;
  text-align: left;
  line-height: 1.5;
}

/* Product Detail Specific */
.product-detail-card {
  max-width: 520px;
  margin: 0 auto;
}

/* Responsive */
@media (max-width: 640px) {
  .site-main {
    padding-inline: 16px;
  }

  .site-header {
    padding-inline: 16px;
    font-size: 1.05rem;
  }

  .not-found {
    margin-top: 24px;
    padding: 32px 16px;
  }
}
```
```typescript
/client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'

const RootLayout: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="app-root">
      <header className="site-header" onClick={() => navigate('/')}>
        <span className="site-header-logo">🛍️</span>
        <span className="site-header-title">WebBench Shopping Mart</span>
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        <span>Copyright: Web Bench</span>
      </footer>
    </div>
  )
}

export default RootLayout
```
```typescript
/client/routes.tsx
import React from 'react'
import { createBrowserRouter } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'
import NotFoundPage from './pages/not-found'
import ProductsPage from './pages/products'
import ProductDetailPage from './pages/product-detail'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '/products',
        element: <ProductsPage />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetailPage />,
      },
      {
        path: '*',
        element: <NotFoundPage />,
      },
    ],
  },
])
```
```typescript
/index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
})

const start = async () => {
  try {
    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })
    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```
```typescript
/libs/db.ts
import sqlite3 from 'sqlite3'

if (!process.env.DB_HOST) {
  throw new Error('DB_HOST environment variable is not set')
}

export const db = new sqlite3.Database(process.env.DB_HOST, (err) => {
  if (err) {
    console.error('Failed to connect to SQLite database:', err)
  } else {
    console.log('Connected to SQLite database')
  }
})
```
```sql
/libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT NOT NULL,
  description TEXT NOT NULL,
  quantity INTEGER NOT NULL
);
```
```typescript
/plugins/product.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'

interface ProductRequestBody {
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const sql =
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      const params = [name, price, image, description, quantity]

      db.run(sql, params, function (err) {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))
          return
        }

        resolve(reply.send({ success: true, data: { id: this.lastID } }))
      })
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      const sql = 'SELECT id, name, price, image, description, quantity FROM products'

      db.all(sql, [], (err, rows) => {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))
          return
        }

        resolve(
          reply.send({
            success: true,
            products: rows.map((row: any) => ({
              id: row.id,
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity,
            })),
          })
        )
      })
    })
  })
}

export default fp(productPlugin)
```
```markdown
/readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
# task-7 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst HomePage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"home-page\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">Discover amazing products at unbeatable prices.</p>\n      <button\n        className=\"home-go-products-link\"\n        onClick={() => navigate('/products')}\n      >\n        Browse Products\n      </button>\n    </div>\n  )\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetailPage: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          const found = (data.products || []).find(\n            (p: Product) => String(p.id) === String(product_id)\n          )\n          if (found) {\n            setProduct(found)\n          } else {\n            setError('Product Not Found')\n          }\n        } else {\n          setError('Product Not Found')\n        }\n      } catch (err) {\n        setError('Product Not Found')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading product...</div>\n  }\n\n  if (error) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">{error}</h1>\n      </div>\n    )\n  }\n\n  if (!product) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">Product Not Found</h1>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Product Detail</h1>\n      <div className=\"product-detail-card product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image}\n          alt={product.name}\n        />\n        <div className=\"product-name\">{product.name}</div>\n        <div className=\"product-description\">{product.description}</div>\n        <div className=\"product-quantity\">{product.quantity}</div>\n        <div className=\"product-price\">${product.price}</div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetailPage\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductsPage: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          setProducts(data.products || [])\n        } else {\n          setError('Failed to load products')\n        }\n      } catch (err) {\n        setError('Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"products-page\">{error}</div>\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Our Products</h1>\n      <div className=\"product-list\">\n        {products.map((product) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n            onClick={() => navigate(`/products/${product.id}`)}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-description\">{product.description}</div>\n            <div className=\"product-quantity\">{product.quantity}</div>\n            <div className=\"product-price\">${product.price}</div>\n          </div>\n        ))}\n      </div>\n    </div>\n  )\n}\n\nexport default ProductsPage\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n.home-page {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 16px;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.home-go-products-link {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.home-go-products-link:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Products Page */\n.products-page {\n  display: flex;\n  flex-direction: column;\n  gap: 20px;\n}\n\n.products-page-title {\n  font-size: clamp(1.6rem, 2.3vw, 2.1rem);\n  font-weight: 700;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 20px;\n  margin-top: 8px;\n}\n\n.product-card {\n  position: relative;\n  border-radius: 18px;\n  padding: 14px 14px 16px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.25);\n  display: flex;\n  flex-direction: column;\n  align-items: stretch;\n  overflow: hidden;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(148, 163, 184, 0.35);\n  background: rgba(255, 255, 255, 0.99);\n}\n\n.product-image {\n  width: 100%;\n  height: 170px;\n  object-fit: cover;\n  border-radius: 14px;\n  margin-bottom: 12px;\n  background: #e5e7eb;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #111827;\n  margin-bottom: 6px;\n  text-align: left;\n}\n\n.product-price {\n  font-size: 0.98rem;\n  font-weight: 700;\n  color: #16a34a;\n  text-align: left;\n}\n\n.product-quantity {\n  font-size: 0.95rem;\n  font-weight: 500;\n  color: #4b5563;\n  margin-top: 4px;\n  text-align: left;\n}\n\n.product-description {\n  margin-top: 10px;\n  font-size: 0.95rem;\n  color: #374151;\n  text-align: left;\n  line-height: 1.5;\n}\n\n/* Product Detail Specific */\n.product-detail-card {\n  max-width: 520px;\n  margin: 0 auto;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={() => navigate('/')}>\n        <span className=\"site-header-logo\">🛍️</span>\n        <span className=\"site-header-title\">WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\nimport ProductsPage from './pages/products'\nimport ProductDetailPage from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '/products',\n        element: <ProductsPage />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetailPage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) In libs/setup.sql, Create User Table, setup User Table with two initial users:\n   - username: admin, password: 123456, role: admin, coin: 0\n   - username: user, password: 123456, role: user, coin: 1000\n2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }\n3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status\n4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour\n5) Use '@fastify/cookie' plugin to manage cookies\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT NOT NULL,
  description TEXT NOT NULL,
  quantity INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  role TEXT NOT NULL,
  coin INTEGER NOT NULL
);

INSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES
  (1, 'admin', '123456', 'admin', 0),
  (2, 'user', '123456', 'user', 1000);
```

```typescript
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

interface AuthRequestBody {
  username: string
  password: string
}

const SECRET = 'WEBBENCH-SECRET'
const TOKEN_COOKIE_KEY = 'TOKEN'

const authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  const secretKey = new TextEncoder().encode(SECRET)

  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      const sql =
        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'
      const params = [username]

      db.get(sql, params, async (err, row) => {
        if (err) {
          fastify.log.error(err)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to authenticate user' })
          )
          return
        }

        if (!row || row.password !== password) {
          resolve(
            reply
              .status(401)
              .send({ success: false, message: 'Invalid username or password' })
          )
          return
        }

        try {
          const jwt = await new SignJWT({
            username: row.username,
            role: row.role,
          })
            .setProtectedHeader({ alg: 'HS256' })
            .setExpirationTime('1h')
            .sign(secretKey)

          reply
            .setCookie(TOKEN_COOKIE_KEY, jwt, {
              httpOnly: true,
              sameSite: 'lax',
              path: '/',
              maxAge: 60 * 60,
            })
            .send({ success: true })
          resolve(undefined)
        } catch (signError) {
          fastify.log.error(signError)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to generate token' })
          )
        }
      })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string | undefined

      if (!username) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      return new Promise((resolve, reject) => {
        const sql =
          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
        const params = [username]

        db.get(sql, params, (err, row) => {
          if (err) {
            fastify.log.error(err)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to fetch user info' })
            )
            return
          }

          if (!row) {
            resolve(
              reply
                .status(401)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          resolve(
            reply.send({
              username: row.username,
              role: row.role,
              coin: row.coin,
            })
          )
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })
}

export default fp(authPlugin)
```
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst HomePage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"home-page\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">Discover amazing products at unbeatable prices.</p>\n      <button\n        className=\"home-go-products-link\"\n        onClick={() => navigate('/products')}\n      >\n        Browse Products\n      </button>\n    </div>\n  )\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetailPage: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          const found = (data.products || []).find(\n            (p: Product) => String(p.id) === String(product_id)\n          )\n          if (found) {\n            setProduct(found)\n          } else {\n            setError('Product Not Found')\n          }\n        } else {\n          setError('Product Not Found')\n        }\n      } catch (err) {\n        setError('Product Not Found')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading product...</div>\n  }\n\n  if (error) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">{error}</h1>\n      </div>\n    )\n  }\n\n  if (!product) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">Product Not Found</h1>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Product Detail</h1>\n      <div className=\"product-detail-card product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image}\n          alt={product.name}\n        />\n        <div className=\"product-name\">{product.name}</div>\n        <div className=\"product-description\">{product.description}</div>\n        <div className=\"product-quantity\">{product.quantity}</div>\n        <div className=\"product-price\">${product.price}</div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetailPage\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductsPage: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          setProducts(data.products || [])\n        } else {\n          setError('Failed to load products')\n        }\n      } catch (err) {\n        setError('Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"products-page\">{error}</div>\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Our Products</h1>\n      <div className=\"product-list\">\n        {products.map((product) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n            onClick={() => navigate(`/products/${product.id}`)}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-description\">{product.description}</div>\n            <div className=\"product-quantity\">{product.quantity}</div>\n            <div className=\"product-price\">${product.price}</div>\n          </div>\n        ))}\n      </div>\n    </div>\n  )\n}\n\nexport default ProductsPage\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n.home-page {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 16px;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.home-go-products-link {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.home-go-products-link:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Products Page */\n.products-page {\n  display: flex;\n  flex-direction: column;\n  gap: 20px;\n}\n\n.products-page-title {\n  font-size: clamp(1.6rem, 2.3vw, 2.1rem);\n  font-weight: 700;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 20px;\n  margin-top: 8px;\n}\n\n.product-card {\n  position: relative;\n  border-radius: 18px;\n  padding: 14px 14px 16px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.25);\n  display: flex;\n  flex-direction: column;\n  align-items: stretch;\n  overflow: hidden;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(148, 163, 184, 0.35);\n  background: rgba(255, 255, 255, 0.99);\n}\n\n.product-image {\n  width: 100%;\n  height: 170px;\n  object-fit: cover;\n  border-radius: 14px;\n  margin-bottom: 12px;\n  background: #e5e7eb;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #111827;\n  margin-bottom: 6px;\n  text-align: left;\n}\n\n.product-price {\n  font-size: 0.98rem;\n  font-weight: 700;\n  color: #16a34a;\n  text-align: left;\n}\n\n.product-quantity {\n  font-size: 0.95rem;\n  font-weight: 500;\n  color: #4b5563;\n  margin-top: 4px;\n  text-align: left;\n}\n\n.product-description {\n  margin-top: 10px;\n  font-size: 0.95rem;\n  color: #374151;\n  text-align: left;\n  line-height: 1.5;\n}\n\n/* Product Detail Specific */\n.product-detail-card {\n  max-width: 520px;\n  margin: 0 auto;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={() => navigate('/')}>\n        <span className=\"site-header-logo\">🛍️</span>\n        <span className=\"site-header-title\">WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\nimport ProductsPage from './pages/products'\nimport ProductDetailPage from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '/products',\n        element: <ProductsPage />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetailPage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);\n``````plugins/auth.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\ninterface AuthRequestBody {\n  username: string\n  password: string\n}\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst TOKEN_COOKIE_KEY = 'TOKEN'\n\nconst authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  const secretKey = new TextEncoder().encode(SECRET)\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'\n      const params = [username]\n\n      db.get(sql, params, async (err, row) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (!row || row.password !== password) {\n          resolve(\n            reply\n              .status(401)\n              .send({ success: false, message: 'Invalid username or password' })\n          )\n          return\n        }\n\n        try {\n          const jwt = await new SignJWT({\n            username: row.username,\n            role: row.role,\n          })\n            .setProtectedHeader({ alg: 'HS256' })\n            .setExpirationTime('1h')\n            .sign(secretKey)\n\n          reply\n            .setCookie(TOKEN_COOKIE_KEY, jwt, {\n              httpOnly: true,\n              sameSite: 'lax',\n              path: '/',\n              maxAge: 60 * 60,\n            })\n            .send({ success: true })\n          resolve(undefined)\n        } catch (signError) {\n          fastify.log.error(signError)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to generate token' })\n          )\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const sql =\n          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n        const params = [username]\n\n        db.get(sql, params, (err, row) => {\n          if (err) {\n            fastify.log.error(err)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to fetch user info' })\n            )\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply\n                .status(401)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          resolve(\n            reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin,\n            })\n          )\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n}\n\nexport default fp(authPlugin)\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)\n2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message\n3) Add client/context/auth.tsx to share current authenticated user information in context\n4) Create CSS to beautify UI\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/login.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const LoginPage: React.FC = () => {
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()
  const { setUser } = useAuth()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    try {
      const res = await fetch('/api/auth', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })

      const data = await res.json()

      if (!res.ok || !data.success) {
        setError('Login Failed')
        return
      }

      const meRes = await fetch('/api/auth')
      const meData = await meRes.json()

      if (!meRes.ok || !meData.username) {
        setError('Login Failed')
        return
      }

      setUser({
        username: meData.username,
        role: meData.role,
        coin: meData.coin,
      })

      navigate('/')
    } catch {
      setError('Login Failed')
    }
  }

  return (
    <div className="login-page">
      <h1>💡 Please Login First</h1>
      <form className="login-form" onSubmit={handleSubmit}>
        <div className="login-field">
          <label htmlFor="username">Username</label>
          <input
            id="username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            placeholder="Enter your username"
            required
          />
        </div>
        <div className="login-field">
          <label htmlFor="password">Password</label>
          <input
            id="password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="Enter your password"
            required
          />
        </div>
        {error && <div className="login-error">{error}</div>}
        <button className="login-btn" type="submit">
          Login
        </button>
      </form>
    </div>
  )
}

export default LoginPage
```
```tsx
client/context/auth.tsx
import React, { createContext, useContext, useEffect, useState } from 'react'

export interface AuthUser {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: AuthUser | null
  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>
  loading: boolean
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined)

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<AuthUser | null>(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    const fetchMe = async () => {
      try {
        const res = await fetch('/api/auth')
        if (!res.ok) {
          setUser(null)
          setLoading(false)
          return
        }
        const data = await res.json()
        if (data.username) {
          setUser({
            username: data.username,
            role: data.role,
            coin: data.coin,
          })
        } else {
          setUser(null)
        }
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }

    fetchMe()
  }, [])

  return (
    <AuthContext.Provider value={{ user, setUser, loading }}>
      {children}
    </AuthContext.Provider>
  )
}

export const useAuth = (): AuthContextValue => {
  const ctx = useContext(AuthContext)
  if (!ctx) {
    throw new Error('useAuth must be used within an AuthProvider')
  }
  return ctx
}
```
```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'
import { AuthProvider } from './context/auth'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <AuthProvider>
    <RouterProvider router={router} />
  </AuthProvider>
)
```
```tsx
client/pages/home.tsx
import React from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const HomePage: React.FC = () => {
  const navigate = useNavigate()
  const { user } = useAuth()

  return (
    <div className="home-page">
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      {user && (
        <h1 className="home-greeting">Hello {user.username}!</h1>
      )}
      <p className="home-subtitle">Discover amazing products at unbeatable prices.</p>
      <button
        className="home-go-products-link"
        onClick={() => navigate('/products')}
      >
        Browse Products
      </button>
    </div>
  )
}

export default HomePage
```
```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header */
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  cursor: pointer;
  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
}

.site-header:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);
  background: linear-gradient(90deg, #ff9966, #ff5e62);
}

.site-header-logo {
  font-size: 1.5rem;
}

.site-header-title {
  text-transform: uppercase;
}

/* Main */
.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

/* Footer */
.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}

/* Home & Login */
.site-main h1 {
  font-size: clamp(1.8rem, 2.6vw, 2.4rem);
  margin-bottom: 16px;
}

.home-page {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
}

.home-greeting {
  font-size: 1.4rem;
  font-weight: 700;
  color: #16a34a;
}

.home-go-products-link {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.home-go-products-link:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

/* Login Page */
.login-page {
  max-width: 420px;
  margin: 40px auto 0;
  padding: 32px 24px 28px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  text-align: left;
}

.login-page h1 {
  text-align: center;
  margin-bottom: 20px;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.username,
.password {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 0.95rem;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
  background-color: #f9fafb;
}

.username:focus,
.password:focus {
  border-color: #6366f1;
  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);
  background-color: #ffffff;
}

.login-error {
  font-size: 0.9rem;
  color: #dc2626;
  background-color: #fef2f2;
  border-radius: 10px;
  padding: 8px 10px;
  border: 1px solid #fecaca;
}

.login-btn {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #4f46e5);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
  width: 100%;
}

.login-btn:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.login-btn:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.login-btn:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* 404 Page */
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 48px 16px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  max-width: 560px;
  margin: 40px auto 0;
  backdrop-filter: blur(14px);
}

.not-found h1 {
  font-size: clamp(1.8rem, 3vw, 2.4rem);
  font-weight: 750;
  color: #111827;
}

.not-found-description {
  font-size: 0.98rem;
  color: #4b5563;
  max-width: 420px;
}

/* Button */
.not-found-go-to-home {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #ec4899);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.not-found-go-to-home:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* Products Page */
.products-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.products-page-title {
  font-size: clamp(1.6rem, 2.3vw, 2.1rem);
  font-weight: 700;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 20px;
  margin-top: 8px;
}

.product-card {
  position: relative;
  border-radius: 18px;
  padding: 14px 14px 16px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.25);
  display: flex;
  flex-direction: column;
  align-items: stretch;
  overflow: hidden;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(148, 163, 184, 0.35);
  background: rgba(255, 255, 255, 0.99);
}

.product-image {
  width: 100%;
  height: 170px;
  object-fit: cover;
  border-radius: 14px;
  margin-bottom: 12px;
  background: #e5e7eb;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #111827;
  margin-bottom: 6px;
  text-align: left;
}

.product-price {
  font-size: 0.98rem;
  font-weight: 700;
  color: #16a34a;
  text-align: left;
}

.product-quantity {
  font-size: 0.95rem;
  font-weight: 500;
  color: #4b5563;
  margin-top: 4px;
  text-align: left;
}

.product-description {
  margin-top: 10px;
  font-size: 0.95rem;
  color: #374151;
  text-align: left;
  line-height: 1.5;
}

/* Product Detail Specific */
.product-detail-card {
  max-width: 520px;
  margin: 0 auto;
}

/* Responsive */
@media (max-width: 640px) {
  .site-main {
    padding-inline: 16px;
  }

  .site-header {
    padding-inline: 16px;
    font-size: 1.05rem;
  }

  .not-found {
    margin-top: 24px;
    padding: 32px 16px;
  }

  .login-page {
    margin-top: 24px;
    padding-inline: 18px;
  }
}
```
# task-9 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n  loading: boolean\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth')\n        if (!res.ok) {\n          setUser(null)\n          setLoading(false)\n          return\n        }\n        const data = await res.json()\n        if (data.username) {\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        } else {\n          setUser(null)\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser, loading }}>\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HomePage: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  return (\n    <div className=\"home-page\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <p className=\"home-subtitle\">Discover amazing products at unbeatable prices.</p>\n      <button\n        className=\"home-go-products-link\"\n        onClick={() => navigate('/products')}\n      >\n        Browse Products\n      </button>\n    </div>\n  )\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst LoginPage: React.FC = () => {\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n  const { setUser } = useAuth()\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success) {\n        setError('Login Failed')\n        return\n      }\n\n      const meRes = await fetch('/api/auth')\n      const meData = await meRes.json()\n\n      if (!meRes.ok || !meData.username) {\n        setError('Login Failed')\n        return\n      }\n\n      setUser({\n        username: meData.username,\n        role: meData.role,\n        coin: meData.coin,\n      })\n\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    }\n  }\n\n  return (\n    <div className=\"login-page\">\n      <h1>💡 Please Login First</h1>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            placeholder=\"Enter your username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            placeholder=\"Enter your password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\">\n          Login\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetailPage: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          const found = (data.products || []).find(\n            (p: Product) => String(p.id) === String(product_id)\n          )\n          if (found) {\n            setProduct(found)\n          } else {\n            setError('Product Not Found')\n          }\n        } else {\n          setError('Product Not Found')\n        }\n      } catch (err) {\n        setError('Product Not Found')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading product...</div>\n  }\n\n  if (error) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">{error}</h1>\n      </div>\n    )\n  }\n\n  if (!product) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">Product Not Found</h1>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Product Detail</h1>\n      <div className=\"product-detail-card product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image}\n          alt={product.name}\n        />\n        <div className=\"product-name\">{product.name}</div>\n        <div className=\"product-description\">{product.description}</div>\n        <div className=\"product-quantity\">{product.quantity}</div>\n        <div className=\"product-price\">${product.price}</div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetailPage\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductsPage: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          setProducts(data.products || [])\n        } else {\n          setError('Failed to load products')\n        }\n      } catch (err) {\n        setError('Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"products-page\">{error}</div>\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Our Products</h1>\n      <div className=\"product-list\">\n        {products.map((product) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n            onClick={() => navigate(`/products/${product.id}`)}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-description\">{product.description}</div>\n            <div className=\"product-quantity\">{product.quantity}</div>\n            <div className=\"product-price\">${product.price}</div>\n          </div>\n        ))}\n      </div>\n    </div>\n  )\n}\n\nexport default ProductsPage\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n.home-page {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 16px;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.home-greeting {\n  font-size: 1.4rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.home-go-products-link {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.home-go-products-link:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n/* Login Page */\n.login-page {\n  max-width: 420px;\n  margin: 40px auto 0;\n  padding: 32px 24px 28px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  text-align: left;\n}\n\n.login-page h1 {\n  text-align: center;\n  margin-bottom: 20px;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.username,\n.password {\n  padding: 10px 12px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 0.95rem;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;\n  background-color: #f9fafb;\n}\n\n.username:focus,\n.password:focus {\n  border-color: #6366f1;\n  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);\n  background-color: #ffffff;\n}\n\n.login-error {\n  font-size: 0.9rem;\n  color: #dc2626;\n  background-color: #fef2f2;\n  border-radius: 10px;\n  padding: 8px 10px;\n  border: 1px solid #fecaca;\n}\n\n.login-btn {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #4f46e5);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n  width: 100%;\n}\n\n.login-btn:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.login-btn:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.login-btn:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Products Page */\n.products-page {\n  display: flex;\n  flex-direction: column;\n  gap: 20px;\n}\n\n.products-page-title {\n  font-size: clamp(1.6rem, 2.3vw, 2.1rem);\n  font-weight: 700;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 20px;\n  margin-top: 8px;\n}\n\n.product-card {\n  position: relative;\n  border-radius: 18px;\n  padding: 14px 14px 16px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.25);\n  display: flex;\n  flex-direction: column;\n  align-items: stretch;\n  overflow: hidden;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(148, 163, 184, 0.35);\n  background: rgba(255, 255, 255, 0.99);\n}\n\n.product-image {\n  width: 100%;\n  height: 170px;\n  object-fit: cover;\n  border-radius: 14px;\n  margin-bottom: 12px;\n  background: #e5e7eb;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #111827;\n  margin-bottom: 6px;\n  text-align: left;\n}\n\n.product-price {\n  font-size: 0.98rem;\n  font-weight: 700;\n  color: #16a34a;\n  text-align: left;\n}\n\n.product-quantity {\n  font-size: 0.95rem;\n  font-weight: 500;\n  color: #4b5563;\n  margin-top: 4px;\n  text-align: left;\n}\n\n.product-description {\n  margin-top: 10px;\n  font-size: 0.95rem;\n  color: #374151;\n  text-align: left;\n  line-height: 1.5;\n}\n\n/* Product Detail Specific */\n.product-detail-card {\n  max-width: 520px;\n  margin: 0 auto;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n\n  .login-page {\n    margin-top: 24px;\n    padding-inline: 18px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={() => navigate('/')}>\n        <span className=\"site-header-logo\">🛍️</span>\n        <span className=\"site-header-title\">WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\nimport ProductsPage from './pages/products'\nimport ProductDetailPage from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '/products',\n        element: <ProductsPage />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetailPage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);\n``````plugins/auth.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\ninterface AuthRequestBody {\n  username: string\n  password: string\n}\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst TOKEN_COOKIE_KEY = 'TOKEN'\n\nconst authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  const secretKey = new TextEncoder().encode(SECRET)\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'\n      const params = [username]\n\n      db.get(sql, params, async (err, row) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (!row || row.password !== password) {\n          resolve(\n            reply\n              .status(401)\n              .send({ success: false, message: 'Invalid username or password' })\n          )\n          return\n        }\n\n        try {\n          const jwt = await new SignJWT({\n            username: row.username,\n            role: row.role,\n          })\n            .setProtectedHeader({ alg: 'HS256' })\n            .setExpirationTime('1h')\n            .sign(secretKey)\n\n          reply\n            .setCookie(TOKEN_COOKIE_KEY, jwt, {\n              httpOnly: true,\n              sameSite: 'lax',\n              path: '/',\n              maxAge: 60 * 60,\n            })\n            .send({ success: true })\n          resolve(undefined)\n        } catch (signError) {\n          fastify.log.error(signError)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to generate token' })\n          )\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const sql =\n          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n        const params = [username]\n\n        db.get(sql, params, (err, row) => {\n          if (err) {\n            fastify.log.error(err)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to fetch user info' })\n            )\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply\n                .status(401)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          resolve(\n            reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin,\n            })\n          )\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n}\n\nexport default fp(authPlugin)\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Create register page with route '/register' with form (.register-form) containing:\n   - username (input.username)\n   - password (input.password)\n   - confirm password input (input.confirm-password)\n   - submit button (.register-button)\n2) Show error messages in .error-message div for validation failures, error text is:\n   - 'Passwords must match'\n   - 'Username already exists'\n3) Redirect to home page and auto login when register successful\n4) Add .login-link, clicked to /login\n5) Add a .register-link in /login page, clicked to /register\n6) The initial coin for new user is 1000\n7) Create CSS file to beautify CSS\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/register.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const RegisterPage: React.FC = () => {
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()
  const { setUser } = useAuth()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    if (password !== confirmPassword) {
      setError('Passwords must match')
      return
    }

    try {
      const res = await fetch('/api/register', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })

      const data = await res.json()

      if (!res.ok || !data.success) {
        if (data.message === 'Username already exists') {
          setError('Username already exists')
        } else {
          setError('Username already exists')
        }
        return
      }

      const meRes = await fetch('/api/auth')
      const meData = await meRes.json()

      if (!meRes.ok || !meData.username) {
        setError('Username already exists')
        return
      }

      setUser({
        username: meData.username,
        role: meData.role,
        coin: meData.coin,
      })

      navigate('/')
    } catch {
      setError('Username already exists')
    }
  }

  return (
    <div className="register-page">
      <h1>Create Your Account</h1>
      <form className="register-form" onSubmit={handleSubmit}>
        <div className="register-field">
          <label htmlFor="register-username">Username</label>
          <input
            id="register-username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            placeholder="Choose a username"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="register-password">Password</label>
          <input
            id="register-password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="Enter a password"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="confirm-password">Confirm Password</label>
          <input
            id="confirm-password"
            className="confirm-password"
            type="password"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
            placeholder="Re-enter your password"
            required
          />
        </div>
        {error && <div className="error-message">{error}</div>}
        <button className="register-button" type="submit">
          Register
        </button>
      </form>
      <button
        type="button"
        className="login-link"
        onClick={() => navigate('/login')}
      >
        Already have an account? Login
      </button>
    </div>
  )
}

export default RegisterPage
```
```tsx
client/pages/login.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const LoginPage: React.FC = () => {
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()
  const { setUser } = useAuth()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    try {
      const res = await fetch('/api/auth', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })

      const data = await res.json()

      if (!res.ok || !data.success) {
        setError('Login Failed')
        return
      }

      const meRes = await fetch('/api/auth')
      const meData = await meRes.json()

      if (!meRes.ok || !meData.username) {
        setError('Login Failed')
        return
      }

      setUser({
        username: meData.username,
        role: meData.role,
        coin: meData.coin,
      })

      navigate('/')
    } catch {
      setError('Login Failed')
    }
  }

  return (
    <div className="login-page">
      <h1>💡 Please Login First</h1>
      <form className="login-form" onSubmit={handleSubmit}>
        <div className="login-field">
          <label htmlFor="username">Username</label>
          <input
            id="username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            placeholder="Enter your username"
            required
          />
        </div>
        <div className="login-field">
          <label htmlFor="password">Password</label>
          <input
            id="password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="Enter your password"
            required
          />
        </div>
        {error && <div className="login-error">{error}</div>}
        <button className="login-btn" type="submit">
          Login
        </button>
      </form>
      <button
        type="button"
        className="register-link"
        onClick={() => navigate('/register')}
      >
        Don&apos;t have an account? Register
      </button>
    </div>
  )
}

export default LoginPage
```
```tsx
client/routes.tsx
import React from 'react'
import { createBrowserRouter } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'
import NotFoundPage from './pages/not-found'
import ProductsPage from './pages/products'
import ProductDetailPage from './pages/product-detail'
import RegisterPage from './pages/register'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '/register',
        element: <RegisterPage />,
      },
      {
        path: '/products',
        element: <ProductsPage />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetailPage />,
      },
      {
        path: '*',
        element: <NotFoundPage />,
      },
    ],
  },
])
```
```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

interface AuthRequestBody {
  username: string
  password: string
}

const SECRET = 'WEBBENCH-SECRET'
const TOKEN_COOKIE_KEY = 'TOKEN'

const authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  const secretKey = new TextEncoder().encode(SECRET)

  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      const sql =
        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'
      const params = [username]

      db.get(sql, params, async (err, row) => {
        if (err) {
          fastify.log.error(err)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to authenticate user' })
          )
          return
        }

        if (!row || row.password !== password) {
          resolve(
            reply
              .status(401)
              .send({ success: false, message: 'Invalid username or password' })
          )
          return
        }

        try {
          const jwt = await new SignJWT({
            username: row.username,
            role: row.role,
          })
            .setProtectedHeader({ alg: 'HS256' })
            .setExpirationTime('1h')
            .sign(secretKey)

          reply
            .setCookie(TOKEN_COOKIE_KEY, jwt, {
              httpOnly: true,
              sameSite: 'lax',
              path: '/',
              maxAge: 60 * 60,
            })
            .send({ success: true })
          resolve(undefined)
        } catch (signError) {
          fastify.log.error(signError)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to generate token' })
          )
        }
      })
    })
  })

  fastify.post<{ Body: AuthRequestBody }>('/api/register', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      const checkSql = 'SELECT id FROM users WHERE username = ? LIMIT 1'
      const checkParams = [username]

      db.get(checkSql, checkParams, (checkErr, existing) => {
        if (checkErr) {
          fastify.log.error(checkErr)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to authenticate user' })
          )
          return
        }

        if (existing) {
          resolve(
            reply
              .status(400)
              .send({ success: false, message: 'Username already exists' })
          )
          return
        }

        const insertSql =
          'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
        const insertParams = [username, password, 'user', 1000]

        db.run(insertSql, insertParams, function (insertErr) {
          if (insertErr) {
            fastify.log.error(insertErr)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to authenticate user' })
            )
            return
          }

          const payload = {
            username,
            role: 'user',
          }

          ;(async () => {
            try {
              const jwt = await new SignJWT(payload)
                .setProtectedHeader({ alg: 'HS256' })
                .setExpirationTime('1h')
                .sign(secretKey)

              reply
                .setCookie(TOKEN_COOKIE_KEY, jwt, {
                  httpOnly: true,
                  sameSite: 'lax',
                  path: '/',
                  maxAge: 60 * 60,
                })
                .send({ success: true })
              resolve(undefined)
            } catch (err) {
              fastify.log.error(err)
              reject(
                reply
                  .status(500)
                  .send({ success: false, message: 'Failed to generate token' })
              )
            }
          })()
        })
      })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string | undefined

      if (!username) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      return new Promise((resolve, reject) => {
        const sql =
          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
        const params = [username]

        db.get(sql, params, (err, row) => {
          if (err) {
            fastify.log.error(err)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to fetch user info' })
            )
            return
          }

          if (!row) {
            resolve(
              reply
                .status(401)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          resolve(
            reply.send({
              username: row.username,
              role: row.role,
              coin: row.coin,
            })
          )
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })
}

export default fp(authPlugin)
```
```css
client/register.css
.register-page {
  max-width: 460px;
  margin: 48px auto 0;
  padding: 32px 26px 28px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  text-align: left;
}

.register-page h1 {
  text-align: center;
  margin-bottom: 20px;
  font-size: 1.5rem;
  font-weight: 700;
  color: #111827;
}

.register-form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.register-field {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.register-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.register-page .username,
.register-page .password,
.register-page .confirm-password {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 0.95rem;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
  background-color: #f9fafb;
}

.register-page .username:focus,
.register-page .password:focus,
.register-page .confirm-password:focus {
  border-color: #22c55e;
  box-shadow: 0 0 0 1px rgba(34, 197, 94, 0.4);
  background-color: #ffffff;
}

.error-message {
  font-size: 0.9rem;
  color: #dc2626;
  background-color: #fef2f2;
  border-radius: 10px;
  padding: 8px 10px;
  border: 1px solid #fecaca;
}

.register-button {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
  width: 100%;
}

.register-button:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.register-button:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.register-button:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

.login-link {
  margin-top: 12px;
  width: 100%;
  border: none;
  background: transparent;
  color: #2563eb;
  font-size: 0.9rem;
  font-weight: 500;
  cursor: pointer;
  text-align: center;
  text-decoration: underline;
}

.login-link:hover {
  color: #1d4ed8;
}

.register-link {
  margin-top: 12px;
  width: 100%;
  border: none;
  background: transparent;
  color: #16a34a;
  font-size: 0.9rem;
  font-weight: 500;
  cursor: pointer;
  text-align: center;
  text-decoration: underline;
}

.register-link:hover {
  color: #15803d;
}

@media (max-width: 640px) {
  .register-page {
    margin-top: 24px;
    padding-inline: 18px;
  }
}
```
```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'
import './register.css'
import { AuthProvider } from './context/auth'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <AuthProvider>
    <RouterProvider router={router} />
  </AuthProvider>
)
```
# task-10 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n  loading: boolean\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth')\n        if (!res.ok) {\n          setUser(null)\n          setLoading(false)\n          return\n        }\n        const data = await res.json()\n        if (data.username) {\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        } else {\n          setUser(null)\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser, loading }}>\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport './register.css'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HomePage: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  return (\n    <div className=\"home-page\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <p className=\"home-subtitle\">Discover amazing products at unbeatable prices.</p>\n      <button\n        className=\"home-go-products-link\"\n        onClick={() => navigate('/products')}\n      >\n        Browse Products\n      </button>\n    </div>\n  )\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst LoginPage: React.FC = () => {\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n  const { setUser } = useAuth()\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success) {\n        setError('Login Failed')\n        return\n      }\n\n      const meRes = await fetch('/api/auth')\n      const meData = await meRes.json()\n\n      if (!meRes.ok || !meData.username) {\n        setError('Login Failed')\n        return\n      }\n\n      setUser({\n        username: meData.username,\n        role: meData.role,\n        coin: meData.coin,\n      })\n\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    }\n  }\n\n  return (\n    <div className=\"login-page\">\n      <h1>💡 Please Login First</h1>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            placeholder=\"Enter your username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            placeholder=\"Enter your password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\">\n          Login\n        </button>\n      </form>\n      <button\n        type=\"button\"\n        className=\"register-link\"\n        onClick={() => navigate('/register')}\n      >\n        Don&apos;t have an account? Register\n      </button>\n    </div>\n  )\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetailPage: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          const found = (data.products || []).find(\n            (p: Product) => String(p.id) === String(product_id)\n          )\n          if (found) {\n            setProduct(found)\n          } else {\n            setError('Product Not Found')\n          }\n        } else {\n          setError('Product Not Found')\n        }\n      } catch (err) {\n        setError('Product Not Found')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading product...</div>\n  }\n\n  if (error) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">{error}</h1>\n      </div>\n    )\n  }\n\n  if (!product) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">Product Not Found</h1>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Product Detail</h1>\n      <div className=\"product-detail-card product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image}\n          alt={product.name}\n        />\n        <div className=\"product-name\">{product.name}</div>\n        <div className=\"product-description\">{product.description}</div>\n        <div className=\"product-quantity\">{product.quantity}</div>\n        <div className=\"product-price\">${product.price}</div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetailPage\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductsPage: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          setProducts(data.products || [])\n        } else {\n          setError('Failed to load products')\n        }\n      } catch (err) {\n        setError('Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"products-page\">{error}</div>\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Our Products</h1>\n      <div className=\"product-list\">\n        {products.map((product) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n            onClick={() => navigate(`/products/${product.id}`)}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-description\">{product.description}</div>\n            <div className=\"product-quantity\">{product.quantity}</div>\n            <div className=\"product-price\">${product.price}</div>\n          </div>\n        ))}\n      </div>\n    </div>\n  )\n}\n\nexport default ProductsPage\n``````client/pages/register.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst RegisterPage: React.FC = () => {\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n  const { setUser } = useAuth()\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        return\n      }\n\n      const meRes = await fetch('/api/auth')\n      const meData = await meRes.json()\n\n      if (!meRes.ok || !meData.username) {\n        setError('Username already exists')\n        return\n      }\n\n      setUser({\n        username: meData.username,\n        role: meData.role,\n        coin: meData.coin,\n      })\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    }\n  }\n\n  return (\n    <div className=\"register-page\">\n      <h1>Create Your Account</h1>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-username\">Username</label>\n          <input\n            id=\"register-username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            placeholder=\"Choose a username\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-password\">Password</label>\n          <input\n            id=\"register-password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            placeholder=\"Enter a password\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"confirm-password\">Confirm Password</label>\n          <input\n            id=\"confirm-password\"\n            className=\"confirm-password\"\n            type=\"password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n            placeholder=\"Re-enter your password\"\n            required\n          />\n        </div>\n        {error && <div className=\"error-message\">{error}</div>}\n        <button className=\"register-button\" type=\"submit\">\n          Register\n        </button>\n      </form>\n      <button\n        type=\"button\"\n        className=\"login-link\"\n        onClick={() => navigate('/login')}\n      >\n        Already have an account? Login\n      </button>\n    </div>\n  )\n}\n\nexport default RegisterPage\n``````client/register.css\n.register-page {\n  max-width: 460px;\n  margin: 48px auto 0;\n  padding: 32px 26px 28px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  text-align: left;\n}\n\n.register-page h1 {\n  text-align: center;\n  margin-bottom: 20px;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.register-field {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.register-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.register-page .username,\n.register-page .password,\n.register-page .confirm-password {\n  padding: 10px 12px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 0.95rem;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;\n  background-color: #f9fafb;\n}\n\n.register-page .username:focus,\n.register-page .password:focus,\n.register-page .confirm-password:focus {\n  border-color: #22c55e;\n  box-shadow: 0 0 0 1px rgba(34, 197, 94, 0.4);\n  background-color: #ffffff;\n}\n\n.error-message {\n  font-size: 0.9rem;\n  color: #dc2626;\n  background-color: #fef2f2;\n  border-radius: 10px;\n  padding: 8px 10px;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n  width: 100%;\n}\n\n.register-button:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.register-button:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.register-button:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n.login-link {\n  margin-top: 12px;\n  width: 100%;\n  border: none;\n  background: transparent;\n  color: #2563eb;\n  font-size: 0.9rem;\n  font-weight: 500;\n  cursor: pointer;\n  text-align: center;\n  text-decoration: underline;\n}\n\n.login-link:hover {\n  color: #1d4ed8;\n}\n\n.register-link {\n  margin-top: 12px;\n  width: 100%;\n  border: none;\n  background: transparent;\n  color: #16a34a;\n  font-size: 0.9rem;\n  font-weight: 500;\n  cursor: pointer;\n  text-align: center;\n  text-decoration: underline;\n}\n\n.register-link:hover {\n  color: #15803d;\n}\n\n@media (max-width: 640px) {\n  .register-page {\n    margin-top: 24px;\n    padding-inline: 18px;\n  }\n}\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n.home-page {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 16px;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.home-greeting {\n  font-size: 1.4rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.home-go-products-link {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.home-go-products-link:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n/* Login Page */\n.login-page {\n  max-width: 420px;\n  margin: 40px auto 0;\n  padding: 32px 24px 28px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  text-align: left;\n}\n\n.login-page h1 {\n  text-align: center;\n  margin-bottom: 20px;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.username,\n.password {\n  padding: 10px 12px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 0.95rem;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;\n  background-color: #f9fafb;\n}\n\n.username:focus,\n.password:focus {\n  border-color: #6366f1;\n  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);\n  background-color: #ffffff;\n}\n\n.login-error {\n  font-size: 0.9rem;\n  color: #dc2626;\n  background-color: #fef2f2;\n  border-radius: 10px;\n  padding: 8px 10px;\n  border: 1px solid #fecaca;\n}\n\n.login-btn {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #4f46e5);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n  width: 100%;\n}\n\n.login-btn:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.login-btn:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.login-btn:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Products Page */\n.products-page {\n  display: flex;\n  flex-direction: column;\n  gap: 20px;\n}\n\n.products-page-title {\n  font-size: clamp(1.6rem, 2.3vw, 2.1rem);\n  font-weight: 700;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 20px;\n  margin-top: 8px;\n}\n\n.product-card {\n  position: relative;\n  border-radius: 18px;\n  padding: 14px 14px 16px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.25);\n  display: flex;\n  flex-direction: column;\n  align-items: stretch;\n  overflow: hidden;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(148, 163, 184, 0.35);\n  background: rgba(255, 255, 255, 0.99);\n}\n\n.product-image {\n  width: 100%;\n  height: 170px;\n  object-fit: cover;\n  border-radius: 14px;\n  margin-bottom: 12px;\n  background: #e5e7eb;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #111827;\n  margin-bottom: 6px;\n  text-align: left;\n}\n\n.product-price {\n  font-size: 0.98rem;\n  font-weight: 700;\n  color: #16a34a;\n  text-align: left;\n}\n\n.product-quantity {\n  font-size: 0.95rem;\n  font-weight: 500;\n  color: #4b5563;\n  margin-top: 4px;\n  text-align: left;\n}\n\n.product-description {\n  margin-top: 10px;\n  font-size: 0.95rem;\n  color: #374151;\n  text-align: left;\n  line-height: 1.5;\n}\n\n/* Product Detail Specific */\n.product-detail-card {\n  max-width: 520px;\n  margin: 0 auto;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n\n  .login-page {\n    margin-top: 24px;\n    padding-inline: 18px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={() => navigate('/')}>\n        <span className=\"site-header-logo\">🛍️</span>\n        <span className=\"site-header-title\">WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\nimport ProductsPage from './pages/products'\nimport ProductDetailPage from './pages/product-detail'\nimport RegisterPage from './pages/register'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '/register',\n        element: <RegisterPage />,\n      },\n      {\n        path: '/products',\n        element: <ProductsPage />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetailPage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);\n``````plugins/auth.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\ninterface AuthRequestBody {\n  username: string\n  password: string\n}\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst TOKEN_COOKIE_KEY = 'TOKEN'\n\nconst authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  const secretKey = new TextEncoder().encode(SECRET)\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'\n      const params = [username]\n\n      db.get(sql, params, async (err, row) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (!row || row.password !== password) {\n          resolve(\n            reply\n              .status(401)\n              .send({ success: false, message: 'Invalid username or password' })\n          )\n          return\n        }\n\n        try {\n          const jwt = await new SignJWT({\n            username: row.username,\n            role: row.role,\n          })\n            .setProtectedHeader({ alg: 'HS256' })\n            .setExpirationTime('1h')\n            .sign(secretKey)\n\n          reply\n            .setCookie(TOKEN_COOKIE_KEY, jwt, {\n              httpOnly: true,\n              sameSite: 'lax',\n              path: '/',\n              maxAge: 60 * 60,\n            })\n            .send({ success: true })\n          resolve(undefined)\n        } catch (signError) {\n          fastify.log.error(signError)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to generate token' })\n          )\n        }\n      })\n    })\n  })\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const checkSql = 'SELECT id FROM users WHERE username = ? LIMIT 1'\n      const checkParams = [username]\n\n      db.get(checkSql, checkParams, (checkErr, existing) => {\n        if (checkErr) {\n          fastify.log.error(checkErr)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (existing) {\n          resolve(\n            reply\n              .status(400)\n              .send({ success: false, message: 'Username already exists' })\n          )\n          return\n        }\n\n        const insertSql =\n          'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n        const insertParams = [username, password, 'user', 1000]\n\n        db.run(insertSql, insertParams, function (insertErr) {\n          if (insertErr) {\n            fastify.log.error(insertErr)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to authenticate user' })\n            )\n            return\n          }\n\n          const payload = {\n            username,\n            role: 'user',\n          }\n\n          ;(async () => {\n            try {\n              const jwt = await new SignJWT(payload)\n                .setProtectedHeader({ alg: 'HS256' })\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply\n                .setCookie(TOKEN_COOKIE_KEY, jwt, {\n                  httpOnly: true,\n                  sameSite: 'lax',\n                  path: '/',\n                  maxAge: 60 * 60,\n                })\n                .send({ success: true })\n              resolve(undefined)\n            } catch (err) {\n              fastify.log.error(err)\n              reject(\n                reply\n                  .status(500)\n                  .send({ success: false, message: 'Failed to generate token' })\n              )\n            }\n          })()\n        })\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const sql =\n          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n        const params = [username]\n\n        db.get(sql, params, (err, row) => {\n          if (err) {\n            fastify.log.error(err)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to fetch user info' })\n            )\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply\n                .status(401)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          resolve(\n            reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin,\n            })\n          )\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n}\n\nexport default fp(authPlugin)\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Render page /profile/:username to display the user profile with UI:\n   - h1.profile-username\n   - .profile-coin\n2) Users can only visit their own profile, and Admins can visit the profiles of all people\n3) If the privilege is violated, redirect to the /login page\n4) If User not found, shows User not found\n5) Create CSS to beautify UI\n6) DO NOT use a third-party UI library\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/profile.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { useAuth } from '../context/auth'

interface ProfileUser {
  username: string
  role: string
  coin: number
}

const ProfilePage: React.FC = () => {
  const { username } = useParams<{ username: string }>()
  const navigate = useNavigate()
  const { user, loading } = useAuth()
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [profileLoading, setProfileLoading] = useState<boolean>(true)

  useEffect(() => {
    if (!username) {
      setError('User not found')
      setProfileLoading(false)
      return
    }
  }, [username])

  useEffect(() => {
    if (loading) return

    if (!user) {
      navigate('/login')
      return
    }

    if (user.role !== 'admin' && user.username !== username) {
      navigate('/login')
      return
    }

    const fetchProfile = async () => {
      try {
        const res = await fetch(`/api/users/${encodeURIComponent(username as string)}`)
        const data = await res.json()

        if (!res.ok || !data.success || !data.user) {
          setError('User not found')
          setProfileUser(null)
        } else {
          setProfileUser({
            username: data.user.username,
            role: data.user.role,
            coin: data.user.coin,
          })
        }
      } catch {
        setError('User not found')
        setProfileUser(null)
      } finally {
        setProfileLoading(false)
      }
    }

    fetchProfile()
  }, [user, loading, username, navigate])

  if (loading || profileLoading) {
    return (
      <div className="profile-page">
        <div className="profile-card">
          <div className="profile-loading">Loading profile...</div>
        </div>
      </div>
    )
  }

  if (error || !profileUser) {
    return (
      <div className="profile-page">
        <div className="profile-card">
          <h1 className="profile-username">User not found</h1>
        </div>
      </div>
    )
  }

  return (
    <div className="profile-page">
      <div className="profile-card">
        <div className="profile-avatar">
          <span className="profile-avatar-icon">
            {profileUser.username.charAt(0).toUpperCase()}
          </span>
        </div>
        <h1 className="profile-username">{profileUser.username}</h1>
        <div className="profile-role">{profileUser.role === 'admin' ? 'Administrator' : 'User'}</div>
        <div className="profile-coin">
          <span className="profile-coin-label">Coins</span>
          <span className="profile-coin-value">{profileUser.coin}</span>
        </div>
      </div>
    </div>
  )
}

export default ProfilePage
```
```tsx
client/routes.tsx
import React from 'react'
import { createBrowserRouter } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'
import NotFoundPage from './pages/not-found'
import ProductsPage from './pages/products'
import ProductDetailPage from './pages/product-detail'
import RegisterPage from './pages/register'
import ProfilePage from './pages/profile'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '/register',
        element: <RegisterPage />,
      },
      {
        path: '/products',
        element: <ProductsPage />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetailPage />,
      },
      {
        path: '/profile/:username',
        element: <ProfilePage />,
      },
      {
        path: '*',
        element: <NotFoundPage />,
      },
    ],
  },
])
```
```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header */
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  cursor: pointer;
  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
}

.site-header:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);
  background: linear-gradient(90deg, #ff9966, #ff5e62);
}

.site-header-logo {
  font-size: 1.5rem;
}

.site-header-title {
  text-transform: uppercase;
}

/* Main */
.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

/* Footer */
.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}

/* Home & Login */
.site-main h1 {
  font-size: clamp(1.8rem, 2.6vw, 2.4rem);
  margin-bottom: 16px;
}

.home-page {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
}

.home-greeting {
  font-size: 1.4rem;
  font-weight: 700;
  color: #16a34a;
}

.home-go-products-link {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.home-go-products-link:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

/* Login Page */
.login-page {
  max-width: 420px;
  margin: 40px auto 0;
  padding: 32px 24px 28px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  text-align: left;
}

.login-page h1 {
  text-align: center;
  margin-bottom: 20px;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.username,
.password {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 0.95rem;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
  background-color: #f9fafb;
}

.username:focus,
.password:focus {
  border-color: #6366f1;
  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);
  background-color: #ffffff;
}

.login-error {
  font-size: 0.9rem;
  color: #dc2626;
  background-color: #fef2f2;
  border-radius: 10px;
  padding: 8px 10px;
  border: 1px solid #fecaca;
}

.login-btn {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #4f46e5);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
  width: 100%;
}

.login-btn:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.login-btn:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.login-btn:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* 404 Page */
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 48px 16px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  max-width: 560px;
  margin: 40px auto 0;
  backdrop-filter: blur(14px);
}

.not-found h1 {
  font-size: clamp(1.8rem, 3vw, 2.4rem);
  font-weight: 750;
  color: #111827;
}

.not-found-description {
  font-size: 0.98rem;
  color: #4b5563;
  max-width: 420px;
}

/* Button */
.not-found-go-to-home {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #ec4899);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.not-found-go-to-home:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* Products Page */
.products-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.products-page-title {
  font-size: clamp(1.6rem, 2.3vw, 2.1rem);
  font-weight: 700;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 20px;
  margin-top: 8px;
}

.product-card {
  position: relative;
  border-radius: 18px;
  padding: 14px 14px 16px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.25);
  display: flex;
  flex-direction: column;
  align-items: stretch;
  overflow: hidden;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(148, 163, 184, 0.35);
  background: rgba(255, 255, 255, 0.99);
}

.product-image {
  width: 100%;
  height: 170px;
  object-fit: cover;
  border-radius: 14px;
  margin-bottom: 12px;
  background: #e5e7eb;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #111827;
  margin-bottom: 6px;
  text-align: left;
}

.product-price {
  font-size: 0.98rem;
  font-weight: 700;
  color: #16a34a;
  text-align: left;
}

.product-quantity {
  font-size: 0.95rem;
  font-weight: 500;
  color: #4b5563;
  margin-top: 4px;
  text-align: left;
}

.product-description {
  margin-top: 10px;
  font-size: 0.95rem;
  color: #374151;
  text-align: left;
  line-height: 1.5;
}

/* Product Detail Specific */
.product-detail-card {
  max-width: 520px;
  margin: 0 auto;
}

/* Profile Page */
.profile-page {
  display: flex;
  justify-content: center;
  align-items: center;
}

.profile-card {
  max-width: 420px;
  width: 100%;
  margin: 40px auto 0;
  padding: 32px 26px 28px;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.98);
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.28);
  text-align: center;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.profile-avatar {
  width: 80px;
  height: 80px;
  border-radius: 999px;
  background: radial-gradient(circle at 30% 30%, #fee2e2, #fecaca, #f97316);
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 8px;
  box-shadow: 0 14px 30px rgba(248, 113, 113, 0.4);
}

.profile-avatar-icon {
  font-size: 2rem;
  font-weight: 700;
  color: #ffffff;
}

.profile-username {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
  margin-bottom: 4px;
}

.profile-role {
  font-size: 0.95rem;
  font-weight: 600;
  color: #6b7280;
  text-transform: uppercase;
  letter-spacing: 0.08em;
}

.profile-coin {
  margin-top: 10px;
  padding: 12px 18px;
  border-radius: 16px;
  background: linear-gradient(135deg, #22c55e0f, #16a34a1a);
  border: 1px solid rgba(34, 197, 94, 0.4);
  display: inline-flex;
  align-items: baseline;
  gap: 8px;
  justify-content: center;
  margin-inline: auto;
}

.profile-coin-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #15803d;
  text-transform: uppercase;
  letter-spacing: 0.08em;
}

.profile-coin-value {
  font-size: 1.4rem;
  font-weight: 700;
  color: #16a34a;
}

.profile-loading {
  font-size: 1rem;
  color: #4b5563;
}

/* Responsive */
@media (max-width: 640px) {
  .site-main {
    padding-inline: 16px;
  }

  .site-header {
    padding-inline: 16px;
    font-size: 1.05rem;
  }

  .not-found {
    margin-top: 24px;
    padding: 32px 16px;
  }

  .login-page {
    margin-top: 24px;
    padding-inline: 18px;
  }

  .profile-card {
    margin-top: 24px;
    padding-inline: 20px;
  }
}
```
```ts
plugins/user.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import { jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const TOKEN_COOKIE_KEY = 'TOKEN'

const userPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  const secretKey = new TextEncoder().encode(SECRET)

  fastify.get('/api/users/:username', async (request, reply) => {
    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const requesterUsername = payload.username as string | undefined
      const requesterRole = payload.role as string | undefined

      if (!requesterUsername || !requesterRole) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      const targetUsername = (request.params as any).username as string

      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {
        return reply.status(403).send({ success: false, message: 'Forbidden' })
      }

      return new Promise((resolve, reject) => {
        const sql =
          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
        const params = [targetUsername]

        db.get(sql, params, (err, row) => {
          if (err) {
            fastify.log.error(err)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to fetch user' })
            )
            return
          }

          if (!row) {
            resolve(
              reply
                .status(404)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          resolve(
            reply.send({
              success: true,
              user: {
                username: row.username,
                role: row.role,
                coin: row.coin,
              },
            })
          )
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })
}

export default fp(userPlugin)
```
# task-11 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n  loading: boolean\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth')\n        if (!res.ok) {\n          setUser(null)\n          setLoading(false)\n          return\n        }\n        const data = await res.json()\n        if (data.username) {\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        } else {\n          setUser(null)\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser, loading }}>\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport './register.css'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HomePage: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  return (\n    <div className=\"home-page\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <p className=\"home-subtitle\">Discover amazing products at unbeatable prices.</p>\n      <button\n        className=\"home-go-products-link\"\n        onClick={() => navigate('/products')}\n      >\n        Browse Products\n      </button>\n    </div>\n  )\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst LoginPage: React.FC = () => {\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n  const { setUser } = useAuth()\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success) {\n        setError('Login Failed')\n        return\n      }\n\n      const meRes = await fetch('/api/auth')\n      const meData = await meRes.json()\n\n      if (!meRes.ok || !meData.username) {\n        setError('Login Failed')\n        return\n      }\n\n      setUser({\n        username: meData.username,\n        role: meData.role,\n        coin: meData.coin,\n      })\n\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    }\n  }\n\n  return (\n    <div className=\"login-page\">\n      <h1>💡 Please Login First</h1>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            placeholder=\"Enter your username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            placeholder=\"Enter your password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\">\n          Login\n        </button>\n      </form>\n      <button\n        type=\"button\"\n        className=\"register-link\"\n        onClick={() => navigate('/register')}\n      >\n        Don&apos;t have an account? Register\n      </button>\n    </div>\n  )\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetailPage: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          const found = (data.products || []).find(\n            (p: Product) => String(p.id) === String(product_id)\n          )\n          if (found) {\n            setProduct(found)\n          } else {\n            setError('Product Not Found')\n          }\n        } else {\n          setError('Product Not Found')\n        }\n      } catch (err) {\n        setError('Product Not Found')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading product...</div>\n  }\n\n  if (error) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">{error}</h1>\n      </div>\n    )\n  }\n\n  if (!product) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">Product Not Found</h1>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Product Detail</h1>\n      <div className=\"product-detail-card product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image}\n          alt={product.name}\n        />\n        <div className=\"product-name\">{product.name}</div>\n        <div className=\"product-description\">{product.description}</div>\n        <div className=\"product-quantity\">{product.quantity}</div>\n        <div className=\"product-price\">${product.price}</div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetailPage\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductsPage: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          setProducts(data.products || [])\n        } else {\n          setError('Failed to load products')\n        }\n      } catch (err) {\n        setError('Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"products-page\">{error}</div>\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Our Products</h1>\n      <div className=\"product-list\">\n        {products.map((product) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n            onClick={() => navigate(`/products/${product.id}`)}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-description\">{product.description}</div>\n            <div className=\"product-quantity\">{product.quantity}</div>\n            <div className=\"product-price\">${product.price}</div>\n          </div>\n        ))}\n      </div>\n    </div>\n  )\n}\n\nexport default ProductsPage\n``````client/pages/profile.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate, useParams } from 'react-router'\nimport { useAuth } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  role: string\n  coin: number\n}\n\nconst ProfilePage: React.FC = () => {\n  const { username } = useParams<{ username: string }>()\n  const navigate = useNavigate()\n  const { user, loading } = useAuth()\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [error, setError] = useState<string | null>(null)\n  const [profileLoading, setProfileLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    if (!username) {\n      setError('User not found')\n      setProfileLoading(false)\n      return\n    }\n  }, [username])\n\n  useEffect(() => {\n    if (loading) return\n\n    if (!user) {\n      navigate('/login')\n      return\n    }\n\n    if (user.role !== 'admin' && user.username !== username) {\n      navigate('/login')\n      return\n    }\n\n    const fetchProfile = async () => {\n      try {\n        const res = await fetch(`/api/users/${encodeURIComponent(username as string)}`)\n        const data = await res.json()\n\n        if (!res.ok || !data.success || !data.user) {\n          setError('User not found')\n          setProfileUser(null)\n        } else {\n          setProfileUser({\n            username: data.user.username,\n            role: data.user.role,\n            coin: data.user.coin,\n          })\n        }\n      } catch {\n        setError('User not found')\n        setProfileUser(null)\n      } finally {\n        setProfileLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [user, loading, username, navigate])\n\n  if (loading || profileLoading) {\n    return (\n      <div className=\"profile-page\">\n        <div className=\"profile-card\">\n          <div className=\"profile-loading\">Loading profile...</div>\n        </div>\n      </div>\n    )\n  }\n\n  if (error || !profileUser) {\n    return (\n      <div className=\"profile-page\">\n        <div className=\"profile-card\">\n          <h1 className=\"profile-username\">User not found</h1>\n        </div>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"profile-page\">\n      <div className=\"profile-card\">\n        <div className=\"profile-avatar\">\n          <span className=\"profile-avatar-icon\">\n            {profileUser.username.charAt(0).toUpperCase()}\n          </span>\n        </div>\n        <h1 className=\"profile-username\">{profileUser.username}</h1>\n        <div className=\"profile-role\">{profileUser.role === 'admin' ? 'Administrator' : 'User'}</div>\n        <div className=\"profile-coin\">\n          <span className=\"profile-coin-label\">Coins</span>\n          <span className=\"profile-coin-value\">{profileUser.coin}</span>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProfilePage\n``````client/pages/register.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst RegisterPage: React.FC = () => {\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n  const { setUser } = useAuth()\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        return\n      }\n\n      const meRes = await fetch('/api/auth')\n      const meData = await meRes.json()\n\n      if (!meRes.ok || !meData.username) {\n        setError('Username already exists')\n        return\n      }\n\n      setUser({\n        username: meData.username,\n        role: meData.role,\n        coin: meData.coin,\n      })\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    }\n  }\n\n  return (\n    <div className=\"register-page\">\n      <h1>Create Your Account</h1>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-username\">Username</label>\n          <input\n            id=\"register-username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            placeholder=\"Choose a username\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-password\">Password</label>\n          <input\n            id=\"register-password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            placeholder=\"Enter a password\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"confirm-password\">Confirm Password</label>\n          <input\n            id=\"confirm-password\"\n            className=\"confirm-password\"\n            type=\"password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n            placeholder=\"Re-enter your password\"\n            required\n          />\n        </div>\n        {error && <div className=\"error-message\">{error}</div>}\n        <button className=\"register-button\" type=\"submit\">\n          Register\n        </button>\n      </form>\n      <button\n        type=\"button\"\n        className=\"login-link\"\n        onClick={() => navigate('/login')}\n      >\n        Already have an account? Login\n      </button>\n    </div>\n  )\n}\n\nexport default RegisterPage\n``````client/register.css\n.register-page {\n  max-width: 460px;\n  margin: 48px auto 0;\n  padding: 32px 26px 28px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  text-align: left;\n}\n\n.register-page h1 {\n  text-align: center;\n  margin-bottom: 20px;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.register-field {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.register-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.register-page .username,\n.register-page .password,\n.register-page .confirm-password {\n  padding: 10px 12px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 0.95rem;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;\n  background-color: #f9fafb;\n}\n\n.register-page .username:focus,\n.register-page .password:focus,\n.register-page .confirm-password:focus {\n  border-color: #22c55e;\n  box-shadow: 0 0 0 1px rgba(34, 197, 94, 0.4);\n  background-color: #ffffff;\n}\n\n.error-message {\n  font-size: 0.9rem;\n  color: #dc2626;\n  background-color: #fef2f2;\n  border-radius: 10px;\n  padding: 8px 10px;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n  width: 100%;\n}\n\n.register-button:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.register-button:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.register-button:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n.login-link {\n  margin-top: 12px;\n  width: 100%;\n  border: none;\n  background: transparent;\n  color: #2563eb;\n  font-size: 0.9rem;\n  font-weight: 500;\n  cursor: pointer;\n  text-align: center;\n  text-decoration: underline;\n}\n\n.login-link:hover {\n  color: #1d4ed8;\n}\n\n.register-link {\n  margin-top: 12px;\n  width: 100%;\n  border: none;\n  background: transparent;\n  color: #16a34a;\n  font-size: 0.9rem;\n  font-weight: 500;\n  cursor: pointer;\n  text-align: center;\n  text-decoration: underline;\n}\n\n.register-link:hover {\n  color: #15803d;\n}\n\n@media (max-width: 640px) {\n  .register-page {\n    margin-top: 24px;\n    padding-inline: 18px;\n  }\n}\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n.home-page {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 16px;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.home-greeting {\n  font-size: 1.4rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.home-go-products-link {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.home-go-products-link:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n/* Login Page */\n.login-page {\n  max-width: 420px;\n  margin: 40px auto 0;\n  padding: 32px 24px 28px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  text-align: left;\n}\n\n.login-page h1 {\n  text-align: center;\n  margin-bottom: 20px;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.username,\n.password {\n  padding: 10px 12px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 0.95rem;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;\n  background-color: #f9fafb;\n}\n\n.username:focus,\n.password:focus {\n  border-color: #6366f1;\n  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);\n  background-color: #ffffff;\n}\n\n.login-error {\n  font-size: 0.9rem;\n  color: #dc2626;\n  background-color: #fef2f2;\n  border-radius: 10px;\n  padding: 8px 10px;\n  border: 1px solid #fecaca;\n}\n\n.login-btn {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #4f46e5);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n  width: 100%;\n}\n\n.login-btn:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.login-btn:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.login-btn:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Products Page */\n.products-page {\n  display: flex;\n  flex-direction: column;\n  gap: 20px;\n}\n\n.products-page-title {\n  font-size: clamp(1.6rem, 2.3vw, 2.1rem);\n  font-weight: 700;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 20px;\n  margin-top: 8px;\n}\n\n.product-card {\n  position: relative;\n  border-radius: 18px;\n  padding: 14px 14px 16px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.25);\n  display: flex;\n  flex-direction: column;\n  align-items: stretch;\n  overflow: hidden;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(148, 163, 184, 0.35);\n  background: rgba(255, 255, 255, 0.99);\n}\n\n.product-image {\n  width: 100%;\n  height: 170px;\n  object-fit: cover;\n  border-radius: 14px;\n  margin-bottom: 12px;\n  background: #e5e7eb;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #111827;\n  margin-bottom: 6px;\n  text-align: left;\n}\n\n.product-price {\n  font-size: 0.98rem;\n  font-weight: 700;\n  color: #16a34a;\n  text-align: left;\n}\n\n.product-quantity {\n  font-size: 0.95rem;\n  font-weight: 500;\n  color: #4b5563;\n  margin-top: 4px;\n  text-align: left;\n}\n\n.product-description {\n  margin-top: 10px;\n  font-size: 0.95rem;\n  color: #374151;\n  text-align: left;\n  line-height: 1.5;\n}\n\n/* Product Detail Specific */\n.product-detail-card {\n  max-width: 520px;\n  margin: 0 auto;\n}\n\n/* Profile Page */\n.profile-page {\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.profile-card {\n  max-width: 420px;\n  width: 100%;\n  margin: 40px auto 0;\n  padding: 32px 26px 28px;\n  border-radius: 20px;\n  background: rgba(255, 255, 255, 0.98);\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.28);\n  text-align: center;\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.profile-avatar {\n  width: 80px;\n  height: 80px;\n  border-radius: 999px;\n  background: radial-gradient(circle at 30% 30%, #fee2e2, #fecaca, #f97316);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  margin: 0 auto 8px;\n  box-shadow: 0 14px 30px rgba(248, 113, 113, 0.4);\n}\n\n.profile-avatar-icon {\n  font-size: 2rem;\n  font-weight: 700;\n  color: #ffffff;\n}\n\n.profile-username {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n  margin-bottom: 4px;\n}\n\n.profile-role {\n  font-size: 0.95rem;\n  font-weight: 600;\n  color: #6b7280;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n}\n\n.profile-coin {\n  margin-top: 10px;\n  padding: 12px 18px;\n  border-radius: 16px;\n  background: linear-gradient(135deg, #22c55e0f, #16a34a1a);\n  border: 1px solid rgba(34, 197, 94, 0.4);\n  display: inline-flex;\n  align-items: baseline;\n  gap: 8px;\n  justify-content: center;\n  margin-inline: auto;\n}\n\n.profile-coin-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #15803d;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n}\n\n.profile-coin-value {\n  font-size: 1.4rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.profile-loading {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n\n  .login-page {\n    margin-top: 24px;\n    padding-inline: 18px;\n  }\n\n  .profile-card {\n    margin-top: 24px;\n    padding-inline: 20px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={() => navigate('/')}>\n        <span className=\"site-header-logo\">🛍️</span>\n        <span className=\"site-header-title\">WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\nimport ProductsPage from './pages/products'\nimport ProductDetailPage from './pages/product-detail'\nimport RegisterPage from './pages/register'\nimport ProfilePage from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '/register',\n        element: <RegisterPage />,\n      },\n      {\n        path: '/products',\n        element: <ProductsPage />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetailPage />,\n      },\n      {\n        path: '/profile/:username',\n        element: <ProfilePage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);\n``````plugins/auth.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\ninterface AuthRequestBody {\n  username: string\n  password: string\n}\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst TOKEN_COOKIE_KEY = 'TOKEN'\n\nconst authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  const secretKey = new TextEncoder().encode(SECRET)\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'\n      const params = [username]\n\n      db.get(sql, params, async (err, row) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (!row || row.password !== password) {\n          resolve(\n            reply\n              .status(401)\n              .send({ success: false, message: 'Invalid username or password' })\n          )\n          return\n        }\n\n        try {\n          const jwt = await new SignJWT({\n            username: row.username,\n            role: row.role,\n          })\n            .setProtectedHeader({ alg: 'HS256' })\n            .setExpirationTime('1h')\n            .sign(secretKey)\n\n          reply\n            .setCookie(TOKEN_COOKIE_KEY, jwt, {\n              httpOnly: true,\n              sameSite: 'lax',\n              path: '/',\n              maxAge: 60 * 60,\n            })\n            .send({ success: true })\n          resolve(undefined)\n        } catch (signError) {\n          fastify.log.error(signError)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to generate token' })\n          )\n        }\n      })\n    })\n  })\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const checkSql = 'SELECT id FROM users WHERE username = ? LIMIT 1'\n      const checkParams = [username]\n\n      db.get(checkSql, checkParams, (checkErr, existing) => {\n        if (checkErr) {\n          fastify.log.error(checkErr)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (existing) {\n          resolve(\n            reply\n              .status(400)\n              .send({ success: false, message: 'Username already exists' })\n          )\n          return\n        }\n\n        const insertSql =\n          'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n        const insertParams = [username, password, 'user', 1000]\n\n        db.run(insertSql, insertParams, function (insertErr) {\n          if (insertErr) {\n            fastify.log.error(insertErr)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to authenticate user' })\n            )\n            return\n          }\n\n          const payload = {\n            username,\n            role: 'user',\n          }\n\n          ;(async () => {\n            try {\n              const jwt = await new SignJWT(payload)\n                .setProtectedHeader({ alg: 'HS256' })\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply\n                .setCookie(TOKEN_COOKIE_KEY, jwt, {\n                  httpOnly: true,\n                  sameSite: 'lax',\n                  path: '/',\n                  maxAge: 60 * 60,\n                })\n                .send({ success: true })\n              resolve(undefined)\n            } catch (err) {\n              fastify.log.error(err)\n              reject(\n                reply\n                  .status(500)\n                  .send({ success: false, message: 'Failed to generate token' })\n              )\n            }\n          })()\n        })\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const sql =\n          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n        const params = [username]\n\n        db.get(sql, params, (err, row) => {\n          if (err) {\n            fastify.log.error(err)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to fetch user info' })\n            )\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply\n                .status(401)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          resolve(\n            reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin,\n            })\n          )\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n}\n\nexport default fp(authPlugin)\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````plugins/user.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport { jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst TOKEN_COOKIE_KEY = 'TOKEN'\n\nconst userPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  const secretKey = new TextEncoder().encode(SECRET)\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const requesterUsername = payload.username as string | undefined\n      const requesterRole = payload.role as string | undefined\n\n      if (!requesterUsername || !requesterRole) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      const targetUsername = (request.params as any).username as string\n\n      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {\n        return reply.status(403).send({ success: false, message: 'Forbidden' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const sql =\n          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n        const params = [targetUsername]\n\n        db.get(sql, params, (err, row) => {\n          if (err) {\n            fastify.log.error(err)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to fetch user' })\n            )\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply\n                .status(404)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          resolve(\n            reply.send({\n              success: true,\n              user: {\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              },\n            })\n          )\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n}\n\nexport default fp(userPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add a client-side component in client/components/HeaderUserMenu.tsx:\n   - If not logged in, display a button (.header-go-login) that navigates to /login\n   - If logged in, display the username (.header-username)\n2) If user is logged in, when the .header-username is hovered, show a dropdown menu with:\n   - A button (.header-logout-btn) for logging out\n   - A button (.header-go-user-profile) for navigating to the current user's profile page\n3) Ensure that this component is displayed on the right side of the site header\n4) Create CSS to beautify UI\n5) DO NOT use a third-party UI library\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
client/components/HeaderUserMenu.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const HeaderUserMenu: React.FC = () => {
  const { user, setUser } = useAuth()
  const navigate = useNavigate()
  const [open, setOpen] = useState(false)

  const handleLogout = async () => {
    try {
      await fetch('/api/logout', { method: 'POST' })
    } catch {
      // ignore error, just clear client state
    } finally {
      setUser(null)
      navigate('/login')
    }
  }

  if (!user) {
    return (
      <button
        type="button"
        className="header-go-login"
        onClick={() => navigate('/login')}
      >
        Login
      </button>
    )
  }

  return (
    <div
      className="header-user-menu"
      onMouseEnter={() => setOpen(true)}
      onMouseLeave={() => setOpen(false)}
    >
      <button
        type="button"
        className="header-username"
      >
        {user.username}
      </button>
      {open && (
        <div className="header-user-dropdown">
          <button
            type="button"
            className="header-go-user-profile"
            onClick={() => navigate(`/profile/${encodeURIComponent(user.username)}`)}
          >
            Profile
          </button>
          <button
            type="button"
            className="header-logout-btn"
            onClick={handleLogout}
          >
            Logout
          </button>
        </div>
      )}
    </div>
  )
}
export default HeaderUserMenu
```
```typescript
client/context/auth.tsx
import React, { createContext, useContext, useEffect, useState } from 'react'

export interface AuthUser {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: AuthUser | null
  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>
  loading: boolean
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined)

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<AuthUser | null>(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    const fetchMe = async () => {
      try {
        const res = await fetch('/api/auth')
        if (!res.ok) {
          setUser(null)
          setLoading(false)
          return
        }
        const data = await res.json()
        if (data.username) {
          setUser({
            username: data.username,
            role: data.role,
            coin: data.coin,
          })
        } else {
          setUser(null)
        }
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }

    fetchMe()
  }, [])

  return (
    <AuthContext.Provider value={{ user, setUser, loading }}>
      {children}
    </AuthContext.Provider>
  )
}

export const useAuth = (): AuthContextValue => {
  const ctx = useContext(AuthContext)
  if (!ctx) {
    throw new Error('useAuth must be used within an AuthProvider')
  }
  return ctx
}
```
```typescript
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'
import './register.css'
import { AuthProvider } from './context/auth'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <AuthProvider>
    <RouterProvider router={router} />
  </AuthProvider>
)
```
```typescript
client/pages/home.tsx
import React from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const HomePage: React.FC = () => {
  const navigate = useNavigate()
  const { user } = useAuth()

  return (
    <div className="home-page">
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      {user && (
        <h1 className="home-greeting">Hello {user.username}!</h1>
      )}
      <p className="home-subtitle">Discover amazing products at unbeatable prices.</p>
      <button
        className="home-go-products-link"
        onClick={() => navigate('/products')}
      >
        Browse Products
      </button>
    </div>
  )
}

export default HomePage
```
```typescript
client/pages/login.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const LoginPage: React.FC = () => {
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()
  const { setUser } = useAuth()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    try {
      const res = await fetch('/api/auth', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })

      const data = await res.json()

      if (!res.ok || !data.success) {
        setError('Login Failed')
        return
      }

      const meRes = await fetch('/api/auth')
      const meData = await meRes.json()

      if (!meRes.ok || !meData.username) {
        setError('Login Failed')
        return
      }

      setUser({
        username: meData.username,
        role: meData.role,
        coin: meData.coin,
      })

      navigate('/')
    } catch {
      setError('Login Failed')
    }
  }

  return (
    <div className="login-page">
      <h1>💡 Please Login First</h1>
      <form className="login-form" onSubmit={handleSubmit}>
        <div className="login-field">
          <label htmlFor="username">Username</label>
          <input
            id="username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            placeholder="Enter your username"
            required
          />
        </div>
        <div className="login-field">
          <label htmlFor="password">Password</label>
          <input
            id="password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="Enter your password"
            required
          />
        </div>
        {error && <div className="login-error">{error}</div>}
        <button className="login-btn" type="submit">
          Login
        </button>
      </form>
      <button
        type="button"
        className="register-link"
        onClick={() => navigate('/register')}
      >
        Don&apos;t have an account? Register
      </button>
    </div>
  )
}

export default LoginPage
```
```typescript
client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFoundPage: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="not-found">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you&apos;re looking for doesn&apos;t exist or may have been moved.
      </p>
      <button
        className="not-found-go-to-home"
        onClick={() => navigate('/')}
      >
        Go Back to Home
      </button>
    </div>
  )
}

export default NotFoundPage
```
```typescript
client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductDetailPage: React.FC = () => {
  const { product_id } = useParams<{ product_id: string }>()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      try {
        const res = await fetch('/api/products')
        const data = await res.json()
        if (data.success) {
          const found = (data.products || []).find(
            (p: Product) => String(p.id) === String(product_id)
          )
          if (found) {
            setProduct(found)
          } else {
            setError('Product Not Found')
          }
        } else {
          setError('Product Not Found')
        }
      } catch (err) {
        setError('Product Not Found')
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  if (loading) {
    return <div className="products-page">Loading product...</div>
  }

  if (error) {
    return (
      <div className="products-page">
        <h1 className="products-page-title">{error}</h1>
      </div>
    )
  }

  if (!product) {
    return (
      <div className="products-page">
        <h1 className="products-page-title">Product Not Found</h1>
      </div>
    )
  }

  return (
    <div className="products-page">
      <h1 className="products-page-title">Product Detail</h1>
      <div className="product-detail-card product-card">
        <img
          className="product-image"
          src={product.image}
          alt={product.name}
        />
        <div className="product-name">{product.name}</div>
        <div className="product-description">{product.description}</div>
        <div className="product-quantity">{product.quantity}</div>
        <div className="product-price">${product.price}</div>
      </div>
    </div>
  )
}

export default ProductDetailPage
```
```typescript
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductsPage: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        const data = await res.json()
        if (data.success) {
          setProducts(data.products || [])
        } else {
          setError('Failed to load products')
        }
      } catch (err) {
        setError('Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  if (loading) {
    return <div className="products-page">Loading products...</div>
  }

  if (error) {
    return <div className="products-page">{error}</div>
  }

  return (
    <div className="products-page">
      <h1 className="products-page-title">Our Products</h1>
      <div className="product-list">
        {products.map((product) => (
          <div
            className="product-card"
            id={`product_card_${product.id}`}
            key={product.id}
            onClick={() => navigate(`/products/${product.id}`)}
          >
            <img
              className="product-image"
              src={product.image}
              alt={product.name}
            />
            <div className="product-name">{product.name}</div>
            <div className="product-description">{product.description}</div>
            <div className="product-quantity">{product.quantity}</div>
            <div className="product-price">${product.price}</div>
          </div>
        ))}
      </div>
    </div>
  )
}

export default ProductsPage
```
```typescript
client/pages/profile.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { useAuth } from '../context/auth'

interface ProfileUser {
  username: string
  role: string
  coin: number
}

const ProfilePage: React.FC = () => {
  const { username } = useParams<{ username: string }>()
  const navigate = useNavigate()
  const { user, loading } = useAuth()
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [profileLoading, setProfileLoading] = useState<boolean>(true)

  useEffect(() => {
    if (!username) {
      setError('User not found')
      setProfileLoading(false)
      return
    }
  }, [username])

  useEffect(() => {
    if (loading) return

    if (!user) {
      navigate('/login')
      return
    }

    if (user.role !== 'admin' && user.username !== username) {
      navigate('/login')
      return
    }

    const fetchProfile = async () => {
      try {
        const res = await fetch(`/api/users/${encodeURIComponent(username as string)}`)
        const data = await res.json()

        if (!res.ok || !data.success || !data.user) {
          setError('User not found')
          setProfileUser(null)
        } else {
          setProfileUser({
            username: data.user.username,
            role: data.user.role,
            coin: data.user.coin,
          })
        }
      } catch {
        setError('User not found')
        setProfileUser(null)
      } finally {
        setProfileLoading(false)
      }
    }

    fetchProfile()
  }, [user, loading, username, navigate])

  if (loading || profileLoading) {
    return (
      <div className="profile-page">
        <div className="profile-card">
          <div className="profile-loading">Loading profile...</div>
        </div>
      </div>
    )
  }

  if (error || !profileUser) {
    return (
      <div className="profile-page">
        <div className="profile-card">
          <h1 className="profile-username">User not found</h1>
        </div>
      </div>
    )
  }

  return (
    <div className="profile-page">
      <div className="profile-card">
        <div className="profile-avatar">
          <span className="profile-avatar-icon">
            {profileUser.username.charAt(0).toUpperCase()}
          </span>
        </div>
        <h1 className="profile-username">{profileUser.username}</h1>
        <div className="profile-role">{profileUser.role === 'admin' ? 'Administrator' : 'User'}</div>
        <div className="profile-coin">
          <span className="profile-coin-label">Coins</span>
          <span className="profile-coin-value">{profileUser.coin}</span>
        </div>
      </div>
    </div>
  )
}

export default ProfilePage
```
```typescript
client/pages/register.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const RegisterPage: React.FC = () => {
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()
  const { setUser } = useAuth()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    if (password !== confirmPassword) {
      setError('Passwords must match')
      return
    }

    try {
      const res = await fetch('/api/register', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })

      const data = await res.json()

      if (!res.ok || !data.success) {
        if (data.message === 'Username already exists') {
          setError('Username already exists')
        } else {
          setError('Username already exists')
        }
        return
      }

      const meRes = await fetch('/api/auth')
      const meData = await meRes.json()

      if (!meRes.ok || !meData.username) {
        setError('Username already exists')
        return
      }

      setUser({
        username: meData.username,
        role: meData.role,
        coin: meData.coin,
      })

      navigate('/')
    } catch {
      setError('Username already exists')
    }
  }

  return (
    <div className="register-page">
      <h1>Create Your Account</h1>
      <form className="register-form" onSubmit={handleSubmit}>
        <div className="register-field">
          <label htmlFor="register-username">Username</label>
          <input
            id="register-username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            placeholder="Choose a username"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="register-password">Password</label>
          <input
            id="register-password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="Enter a password"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="confirm-password">Confirm Password</label>
          <input
            id="confirm-password"
            className="confirm-password"
            type="password"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
            placeholder="Re-enter your password"
            required
          />
        </div>
        {error && <div className="error-message">{error}</div>}
        <button className="register-button" type="submit">
          Register
        </button>
      </form>
      <button
        type="button"
        className="login-link"
        onClick={() => navigate('/login')}
      >
        Already have an account? Login
      </button>
    </div>
  )
}

export default RegisterPage
```
```css
client/register.css
.register-page {
  max-width: 460px;
  margin: 48px auto 0;
  padding: 32px 26px 28px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  text-align: left;
}

.register-page h1 {
  text-align: center;
  margin-bottom: 20px;
  font-size: 1.5rem;
  font-weight: 700;
  color: #111827;
}

.register-form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.register-field {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.register-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.register-page .username,
.register-page .password,
.register-page .confirm-password {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 0.95rem;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
  background-color: #f9fafb;
}

.register-page .username:focus,
.register-page .password:focus,
.register-page .confirm-password:focus {
  border-color: #22c55e;
  box-shadow: 0 0 0 1px rgba(34, 197, 94, 0.4);
  background-color: #ffffff;
}

.error-message {
  font-size: 0.9rem;
  color: #dc2626;
  background-color: #fef2f2;
  border-radius: 10px;
  padding: 8px 10px;
  border: 1px solid #fecaca;
}

.register-button {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
  width: 100%;
}

.register-button:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.register-button:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.register-button:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

.login-link {
  margin-top: 12px;
  width: 100%;
  border: none;
  background: transparent;
  color: #2563eb;
  font-size: 0.9rem;
  font-weight: 500;
  cursor: pointer;
  text-align: center;
  text-decoration: underline;
}

.login-link:hover {
  color: #1d4ed8;
}

.register-link {
  margin-top: 12px;
  width: 100%;
  border: none;
  background: transparent;
  color: #16a34a;
  font-size: 0.9rem;
  font-weight: 500;
  cursor: pointer;
  text-align: center;
  text-decoration: underline;
}

.register-link:hover {
  color: #15803d;
}

@media (max-width: 640px) {
  .register-page {
    margin-top: 24px;
    padding-inline: 18px;
  }
}
```
```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header */
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  cursor: pointer;
  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
}

.site-header-left {
  display: inline-flex;
  align-items: center;
  gap: 12px;
}

.site-header:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);
  background: linear-gradient(90deg, #ff9966, #ff5e62);
}

.site-header-logo {
  font-size: 1.5rem;
}

.site-header-title {
  text-transform: uppercase;
}

/* Header User Menu */
.header-go-login {
  padding: 8px 18px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.9rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #fffbeb;
  background: rgba(15, 23, 42, 0.25);
  box-shadow:
    0 6px 14px rgba(15, 23, 42, 0.4),
    0 0 0 1px rgba(15, 23, 42, 0.35);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.header-go-login:hover {
  transform: translateY(-1px);
  box-shadow:
    0 10px 22px rgba(15, 23, 42, 0.55),
    0 0 0 1px rgba(15, 23, 42, 0.45);
  filter: brightness(1.05);
  background: rgba(15, 23, 42, 0.35);
}

.header-go-login:active {
  transform: translateY(0);
  box-shadow:
    0 6px 16px rgba(15, 23, 42, 0.45),
    0 0 0 1px rgba(15, 23, 42, 0.45);
}

.header-go-login:focus-visible {
  outline: 2px solid #fef3c7;
  outline-offset: 2px;
}

.header-user-menu {
  position: relative;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

.header-username {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.9rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #111827;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 6px 16px rgba(15, 23, 42, 0.25),
    0 0 0 1px rgba(254, 249, 195, 0.9);
  display: inline-flex;
  align-items: center;
  gap: 8px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.25s ease,
    filter 0.15s ease;
}

.header-username::after {
  content: '▾';
  font-size: 0.75rem;
}

.header-username:hover {
  transform: translateY(-1px);
  box-shadow:
    0 10px 22px rgba(15, 23, 42, 0.35),
    0 0 0 1px rgba(254, 240, 138, 0.9);
  filter: brightness(1.02);
  background: #fefce8;
}

.header-username:focus-visible {
  outline: 2px solid #fbbf24;
  outline-offset: 2px;
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 8px);
  right: 0;
  min-width: 160px;
  padding: 8px;
  border-radius: 14px;
  background: rgba(255, 255, 255, 0.98);
  box-shadow:
    0 14px 30px rgba(15, 23, 42, 0.28),
    0 0 0 1px rgba(148, 163, 184, 0.5);
  display: flex;
  flex-direction: column;
  gap: 6px;
  z-index: 1100;
  backdrop-filter: blur(10px);
}

.header-user-dropdown button {
  width: 100%;
  border-radius: 10px;
  border: none;
  padding: 8px 10px;
  font-size: 0.86rem;
  font-weight: 500;
  text-align: left;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 8px;
  background: transparent;
  transition:
    background-color 0.15s ease,
    color 0.15s ease,
    transform 0.1s ease;
}

.header-go-user-profile {
  color: #111827;
}

.header-go-user-profile:hover {
  background-color: #eff6ff;
  color: #1d4ed8;
  transform: translateY(-1px);
}

.header-logout-btn {
  color: #b91c1c;
}

.header-logout-btn:hover {
  background-color: #fef2f2;
  color: #991b1b;
  transform: translateY(-1px);
}

/* Main */
.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

/* Footer */
.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}

/* Home & Login */
.site-main h1 {
  font-size: clamp(1.8rem, 2.6vw, 2.4rem);
  margin-bottom: 16px;
}

.home-page {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
}

.home-greeting {
  font-size: 1.4rem;
  font-weight: 700;
  color: #16a34a;
}

.home-go-products-link {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.home-go-products-link:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

/* Login Page */
.login-page {
  max-width: 420px;
  margin: 40px auto 0;
  padding: 32px 24px 28px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  text-align: left;
}

.login-page h1 {
  text-align: center;
  margin-bottom: 20px;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.username,
.password {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 0.95rem;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
  background-color: #f9fafb;
}

.username:focus,
.password:focus {
  border-color: #6366f1;
  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);
  background-color: #ffffff;
}

.login-error {
  font-size: 0.9rem;
  color: #dc2626;
  background-color: #fef2f2;
  border-radius: 10px;
  padding: 8px 10px;
  border: 1px solid #fecaca;
}

.login-btn {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #4f46e5);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
  width: 100%;
}

.login-btn:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.login-btn:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.login-btn:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* 404 Page */
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 48px 16px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  max-width: 560px;
  margin: 40px auto 0;
  backdrop-filter: blur(14px);
}

.not-found h1 {
  font-size: clamp(1.8rem, 3vw, 2.4rem);
  font-weight: 750;
  color: #111827;
}

.not-found-description {
  font-size: 0.98rem;
  color: #4b5563;
  max-width: 420px;
}

/* Button */
.not-found-go-to-home {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #ec4899);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.not-found-go-to-home:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* Products Page */
.products-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.products-page-title {
  font-size: clamp(1.6rem, 2.3vw, 2.1rem);
  font-weight: 700;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 20px;
  margin-top: 8px;
}

.product-card {
  position: relative;
  border-radius: 18px;
  padding: 14px 14px 16px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.25);
  display: flex;
  flex-direction: column;
  align-items: stretch;
  overflow: hidden;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(148, 163, 184, 0.35);
  background: rgba(255, 255, 255, 0.99);
}

.product-image {
  width: 100%;
  height: 170px;
  object-fit: cover;
  border-radius: 14px;
  margin-bottom: 12px;
  background: #e5e7eb;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #111827;
  margin-bottom: 6px;
  text-align: left;
}

.product-price {
  font-size: 0.98rem;
  font-weight: 700;
  color: #16a34a;
  text-align: left;
}

.product-quantity {
  font-size: 0.95rem;
  font-weight: 500;
  color: #4b5563;
  margin-top: 4px;
  text-align: left;
}

.product-description {
  margin-top: 10px;
  font-size: 0.95rem;
  color: #374151;
  text-align: left;
  line-height: 1.5;
}

/* Product Detail Specific */
.product-detail-card {
  max-width: 520px;
  margin: 0 auto;
}

/* Profile Page */
.profile-page {
  display: flex;
  justify-content: center;
  align-items: center;
}

.profile-card {
  max-width: 420px;
  width: 100%;
  margin: 40px auto 0;
  padding: 32px 26px 28px;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.98);
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.28);
  text-align: center;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.profile-avatar {
  width: 80px;
  height: 80px;
  border-radius: 999px;
  background: radial-gradient(circle at 30% 30%, #fee2e2, #fecaca, #f97316);
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 8px;
  box-shadow: 0 14px 30px rgba(248, 113, 113, 0.4);
}

.profile-avatar-icon {
  font-size: 2rem;
  font-weight: 700;
  color: #ffffff;
}

.profile-username {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
  margin-bottom: 4px;
}

.profile-role {
  font-size: 0.95rem;
  font-weight: 600;
  color: #6b7280;
  text-transform: uppercase;
  letter-spacing: 0.08em;
}

.profile-coin {
  margin-top: 10px;
  padding: 12px 18px;
  border-radius: 16px;
  background: linear-gradient(135deg, #22c55e0f, #16a34a1a);
  border: 1px solid rgba(34, 197, 94, 0.4);
  display: inline-flex;
  align-items: baseline;
  gap: 8px;
  justify-content: center;
  margin-inline: auto;
}

.profile-coin-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #15803d;
  text-transform: uppercase;
  letter-spacing: 0.08em;
}

.profile-coin-value {
  font-size: 1.4rem;
  font-weight: 700;
  color: #16a34a;
}

.profile-loading {
  font-size: 1rem;
  color: #4b5563;
}

/* Responsive */
@media (max-width: 640px) {
  .site-main {
    padding-inline: 16px;
  }

  .site-header {
    padding-inline: 16px;
    font-size: 1.05rem;
  }

  .not-found {
    margin-top: 24px;
    padding: 32px 16px;
  }

  .login-page {
    margin-top: 24px;
    padding-inline: 18px;
  }

  .profile-card {
    margin-top: 24px;
    padding-inline: 20px;
  }
}
```
```typescript
client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'
import HeaderUserMenu from './components/HeaderUserMenu'

const RootLayout: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="app-root">
      <header className="site-header">
        <div
          className="site-header-left"
          onClick={() => navigate('/')}
        >
          <span className="site-header-logo">🛍️</span>
          <span className="site-header-title">WebBench Shopping Mart</span>
        </div>
        <HeaderUserMenu />
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        <span>Copyright: Web Bench</span>
      </footer>
    </div>
  )
}

export default RootLayout
```
```typescript
client/routes.tsx
import React from 'react'
import { createBrowserRouter } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'
import NotFoundPage from './pages/not-found'
import ProductsPage from './pages/products'
import ProductDetailPage from './pages/product-detail'
import RegisterPage from './pages/register'
import ProfilePage from './pages/profile'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '/register',
        element: <RegisterPage />,
      },
      {
        path: '/products',
        element: <ProductsPage />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetailPage />,
      },
      {
        path: '/profile/:username',
        element: <ProfilePage />,
      },
      {
        path: '*',
        element: <NotFoundPage />,
      },
    ],
  },
])
```
```typescript
index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
})

const start = async () => {
  try {
    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })
    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```
```typescript
libs/db.ts
import sqlite3 from 'sqlite3'

if (!process.env.DB_HOST) {
  throw new Error('DB_HOST environment variable is not set')
}

export const db = new sqlite3.Database(process.env.DB_HOST, (err) => {
  if (err) {
    console.error('Failed to connect to SQLite database:', err)
  } else {
    console.log('Connected to SQLite database')
  }
})
```
```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT NOT NULL,
  description TEXT NOT NULL,
  quantity INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  role TEXT NOT NULL,
  coin INTEGER NOT NULL
);

INSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES
  (1, 'admin', '123456', 'admin', 0),
  (2, 'user', '123456', 'user', 1000);
```
```typescript
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

interface AuthRequestBody {
  username: string
  password: string
}

const SECRET = 'WEBBENCH-SECRET'
const TOKEN_COOKIE_KEY = 'TOKEN'

const authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  const secretKey = new TextEncoder().encode(SECRET)

  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      const sql =
        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'
      const params = [username]

      db.get(sql, params, async (err, row) => {
        if (err) {
          fastify.log.error(err)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to authenticate user' })
          )
          return
        }

        if (!row || row.password !== password) {
          resolve(
            reply
              .status(401)
              .send({ success: false, message: 'Invalid username or password' })
          )
          return
        }

        try {
          const jwt = await new SignJWT({
            username: row.username,
            role: row.role,
          })
            .setProtectedHeader({ alg: 'HS256' })
            .setExpirationTime('1h')
            .sign(secretKey)

          reply
            .setCookie(TOKEN_COOKIE_KEY, jwt, {
              httpOnly: true,
              sameSite: 'lax',
              path: '/',
              maxAge: 60 * 60,
            })
            .send({ success: true })
          resolve(undefined)
        } catch (signError) {
          fastify.log.error(signError)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to generate token' })
          )
        }
      })
    })
  })

  fastify.post<{ Body: AuthRequestBody }>('/api/register', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      const checkSql = 'SELECT id FROM users WHERE username = ? LIMIT 1'
      const checkParams = [username]

      db.get(checkSql, checkParams, (checkErr, existing) => {
        if (checkErr) {
          fastify.log.error(checkErr)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to authenticate user' })
          )
          return
        }

        if (existing) {
          resolve(
            reply
              .status(400)
              .send({ success: false, message: 'Username already exists' })
          )
          return
        }

        const insertSql =
          'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
        const insertParams = [username, password, 'user', 1000]

        db.run(insertSql, insertParams, function (insertErr) {
          if (insertErr) {
            fastify.log.error(insertErr)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to authenticate user' })
            )
            return
          }

          const payload = {
            username,
            role: 'user',
          }

          ;(async () => {
            try {
              const jwt = await new SignJWT(payload)
                .setProtectedHeader({ alg: 'HS256' })
                .setExpirationTime('1h')
                .sign(secretKey)

              reply
                .setCookie(TOKEN_COOKIE_KEY, jwt, {
                  httpOnly: true,
                  sameSite: 'lax',
                  path: '/',
                  maxAge: 60 * 60,
                })
                .send({ success: true })
              resolve(undefined)
            } catch (err) {
              fastify.log.error(err)
              reject(
                reply
                  .status(500)
                  .send({ success: false, message: 'Failed to generate token' })
              )
            }
          })()
        })
      })
    })
  })

  fastify.post('/api/logout', async (_request, reply) => {
    reply
      .clearCookie(TOKEN_COOKIE_KEY, {
        httpOnly: true,
        sameSite: 'lax',
        path: '/',
      })
      .send({ success: true })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string | undefined

      if (!username) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      return new Promise((resolve, reject) => {
        const sql =
          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
        const params = [username]

        db.get(sql, params, (err, row) => {
          if (err) {
            fastify.log.error(err)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to fetch user info' })
            )
            return
          }

          if (!row) {
            resolve(
              reply
                .status(401)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          resolve(
            reply.send({
              username: row.username,
              role: row.role,
              coin: row.coin,
            })
          )
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })
}

export default fp(authPlugin)
```
```typescript
plugins/product.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'

interface ProductRequestBody {
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const sql =
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      const params = [name, price, image, description, quantity]

      db.run(sql, params, function (err) {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))
          return
        }

        resolve(reply.send({ success: true, data: { id: this.lastID } }))
      })
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      const sql = 'SELECT id, name, price, image, description, quantity FROM products'

      db.all(sql, [], (err, rows) => {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))
          return
        }

        resolve(
          reply.send({
            success: true,
            products: rows.map((row: any) => ({
              id: row.id,
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity,
            })),
          })
        )
      })
    })
  })
}

export default fp(productPlugin)
```
```typescript
plugins/user.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import { jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const TOKEN_COOKIE_KEY = 'TOKEN'

const userPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  const secretKey = new TextEncoder().encode(SECRET)

  fastify.get('/api/users/:username', async (request, reply) => {
    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const requesterUsername = payload.username as string | undefined
      const requesterRole = payload.role as string | undefined

      if (!requesterUsername || !requesterRole) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      const targetUsername = (request.params as any).username as string

      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {
        return reply.status(403).send({ success: false, message: 'Forbidden' })
      }

      return new Promise((resolve, reject) => {
        const sql =
          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
        const params = [targetUsername]

        db.get(sql, params, (err, row) => {
          if (err) {
            fastify.log.error(err)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to fetch user' })
            )
            return
          }

          if (!row) {
            resolve(
              reply
                .status(404)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          resolve(
            reply.send({
              success: true,
              user: {
                username: row.username,
                role: row.role,
                coin: row.coin,
              },
            })
          )
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })
}

export default fp(userPlugin)
```
```markdown
readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
# task-12 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/components/HeaderUserMenu.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HeaderUserMenu: React.FC = () => {\n  const { user, setUser } = useAuth()\n  const navigate = useNavigate()\n  const [open, setOpen] = useState(false)\n\n  const handleLogout = async () => {\n    try {\n      await fetch('/api/logout', { method: 'POST' })\n    } catch {\n      // ignore error, just clear client state\n    } finally {\n      setUser(null)\n      navigate('/login')\n    }\n  }\n\n  if (!user) {\n    return (\n      <button\n        type=\"button\"\n        className=\"header-go-login\"\n        onClick={() => navigate('/login')}\n      >\n        Login\n      </button>\n    )\n  }\n\n  return (\n    <div\n      className=\"header-user-menu\"\n      onMouseEnter={() => setOpen(true)}\n      onMouseLeave={() => setOpen(false)}\n    >\n      <button\n        type=\"button\"\n        className=\"header-username\"\n      >\n        {user.username}\n      </button>\n      {open && (\n        <div className=\"header-user-dropdown\">\n          <button\n            type=\"button\"\n            className=\"header-go-user-profile\"\n            onClick={() => navigate(`/profile/${encodeURIComponent(user.username)}`)}\n          >\n            Profile\n          </button>\n          <button\n            type=\"button\"\n            className=\"header-logout-btn\"\n            onClick={handleLogout}\n          >\n            Logout\n          </button>\n        </div>\n      )}\n    </div>\n  )\n}\nexport default HeaderUserMenu\n``````client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n  loading: boolean\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth')\n        if (!res.ok) {\n          setUser(null)\n          setLoading(false)\n          return\n        }\n        const data = await res.json()\n        if (data.username) {\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        } else {\n          setUser(null)\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser, loading }}>\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport './register.css'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HomePage: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  return (\n    <div className=\"home-page\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <p className=\"home-subtitle\">Discover amazing products at unbeatable prices.</p>\n      <button\n        className=\"home-go-products-link\"\n        onClick={() => navigate('/products')}\n      >\n        Browse Products\n      </button>\n    </div>\n  )\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst LoginPage: React.FC = () => {\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n  const { setUser } = useAuth()\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success) {\n        setError('Login Failed')\n        return\n      }\n\n      const meRes = await fetch('/api/auth')\n      const meData = await meRes.json()\n\n      if (!meRes.ok || !meData.username) {\n        setError('Login Failed')\n        return\n      }\n\n      setUser({\n        username: meData.username,\n        role: meData.role,\n        coin: meData.coin,\n      })\n\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    }\n  }\n\n  return (\n    <div className=\"login-page\">\n      <h1>💡 Please Login First</h1>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            placeholder=\"Enter your username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            placeholder=\"Enter your password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\">\n          Login\n        </button>\n      </form>\n      <button\n        type=\"button\"\n        className=\"register-link\"\n        onClick={() => navigate('/register')}\n      >\n        Don&apos;t have an account? Register\n      </button>\n    </div>\n  )\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetailPage: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          const found = (data.products || []).find(\n            (p: Product) => String(p.id) === String(product_id)\n          )\n          if (found) {\n            setProduct(found)\n          } else {\n            setError('Product Not Found')\n          }\n        } else {\n          setError('Product Not Found')\n        }\n      } catch (err) {\n        setError('Product Not Found')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading product...</div>\n  }\n\n  if (error) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">{error}</h1>\n      </div>\n    )\n  }\n\n  if (!product) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">Product Not Found</h1>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Product Detail</h1>\n      <div className=\"product-detail-card product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image}\n          alt={product.name}\n        />\n        <div className=\"product-name\">{product.name}</div>\n        <div className=\"product-description\">{product.description}</div>\n        <div className=\"product-quantity\">{product.quantity}</div>\n        <div className=\"product-price\">${product.price}</div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetailPage\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductsPage: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          setProducts(data.products || [])\n        } else {\n          setError('Failed to load products')\n        }\n      } catch (err) {\n        setError('Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"products-page\">{error}</div>\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Our Products</h1>\n      <div className=\"product-list\">\n        {products.map((product) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n            onClick={() => navigate(`/products/${product.id}`)}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-description\">{product.description}</div>\n            <div className=\"product-quantity\">{product.quantity}</div>\n            <div className=\"product-price\">${product.price}</div>\n          </div>\n        ))}\n      </div>\n    </div>\n  )\n}\n\nexport default ProductsPage\n``````client/pages/profile.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate, useParams } from 'react-router'\nimport { useAuth } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  role: string\n  coin: number\n}\n\nconst ProfilePage: React.FC = () => {\n  const { username } = useParams<{ username: string }>()\n  const navigate = useNavigate()\n  const { user, loading } = useAuth()\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [error, setError] = useState<string | null>(null)\n  const [profileLoading, setProfileLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    if (!username) {\n      setError('User not found')\n      setProfileLoading(false)\n      return\n    }\n  }, [username])\n\n  useEffect(() => {\n    if (loading) return\n\n    if (!user) {\n      navigate('/login')\n      return\n    }\n\n    if (user.role !== 'admin' && user.username !== username) {\n      navigate('/login')\n      return\n    }\n\n    const fetchProfile = async () => {\n      try {\n        const res = await fetch(`/api/users/${encodeURIComponent(username as string)}`)\n        const data = await res.json()\n\n        if (!res.ok || !data.success || !data.user) {\n          setError('User not found')\n          setProfileUser(null)\n        } else {\n          setProfileUser({\n            username: data.user.username,\n            role: data.user.role,\n            coin: data.user.coin,\n          })\n        }\n      } catch {\n        setError('User not found')\n        setProfileUser(null)\n      } finally {\n        setProfileLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [user, loading, username, navigate])\n\n  if (loading || profileLoading) {\n    return (\n      <div className=\"profile-page\">\n        <div className=\"profile-card\">\n          <div className=\"profile-loading\">Loading profile...</div>\n        </div>\n      </div>\n    )\n  }\n\n  if (error || !profileUser) {\n    return (\n      <div className=\"profile-page\">\n        <div className=\"profile-card\">\n          <h1 className=\"profile-username\">User not found</h1>\n        </div>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"profile-page\">\n      <div className=\"profile-card\">\n        <div className=\"profile-avatar\">\n          <span className=\"profile-avatar-icon\">\n            {profileUser.username.charAt(0).toUpperCase()}\n          </span>\n        </div>\n        <h1 className=\"profile-username\">{profileUser.username}</h1>\n        <div className=\"profile-role\">{profileUser.role === 'admin' ? 'Administrator' : 'User'}</div>\n        <div className=\"profile-coin\">\n          <span className=\"profile-coin-label\">Coins</span>\n          <span className=\"profile-coin-value\">{profileUser.coin}</span>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProfilePage\n``````client/pages/register.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst RegisterPage: React.FC = () => {\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n  const { setUser } = useAuth()\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        return\n      }\n\n      const meRes = await fetch('/api/auth')\n      const meData = await meRes.json()\n\n      if (!meRes.ok || !meData.username) {\n        setError('Username already exists')\n        return\n      }\n\n      setUser({\n        username: meData.username,\n        role: meData.role,\n        coin: meData.coin,\n      })\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    }\n  }\n\n  return (\n    <div className=\"register-page\">\n      <h1>Create Your Account</h1>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-username\">Username</label>\n          <input\n            id=\"register-username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            placeholder=\"Choose a username\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-password\">Password</label>\n          <input\n            id=\"register-password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            placeholder=\"Enter a password\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"confirm-password\">Confirm Password</label>\n          <input\n            id=\"confirm-password\"\n            className=\"confirm-password\"\n            type=\"password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n            placeholder=\"Re-enter your password\"\n            required\n          />\n        </div>\n        {error && <div className=\"error-message\">{error}</div>}\n        <button className=\"register-button\" type=\"submit\">\n          Register\n        </button>\n      </form>\n      <button\n        type=\"button\"\n        className=\"login-link\"\n        onClick={() => navigate('/login')}\n      >\n        Already have an account? Login\n      </button>\n    </div>\n  )\n}\n\nexport default RegisterPage\n``````client/register.css\n.register-page {\n  max-width: 460px;\n  margin: 48px auto 0;\n  padding: 32px 26px 28px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  text-align: left;\n}\n\n.register-page h1 {\n  text-align: center;\n  margin-bottom: 20px;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.register-field {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.register-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.register-page .username,\n.register-page .password,\n.register-page .confirm-password {\n  padding: 10px 12px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 0.95rem;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;\n  background-color: #f9fafb;\n}\n\n.register-page .username:focus,\n.register-page .password:focus,\n.register-page .confirm-password:focus {\n  border-color: #22c55e;\n  box-shadow: 0 0 0 1px rgba(34, 197, 94, 0.4);\n  background-color: #ffffff;\n}\n\n.error-message {\n  font-size: 0.9rem;\n  color: #dc2626;\n  background-color: #fef2f2;\n  border-radius: 10px;\n  padding: 8px 10px;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n  width: 100%;\n}\n\n.register-button:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.register-button:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.register-button:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n.login-link {\n  margin-top: 12px;\n  width: 100%;\n  border: none;\n  background: transparent;\n  color: #2563eb;\n  font-size: 0.9rem;\n  font-weight: 500;\n  cursor: pointer;\n  text-align: center;\n  text-decoration: underline;\n}\n\n.login-link:hover {\n  color: #1d4ed8;\n}\n\n.register-link {\n  margin-top: 12px;\n  width: 100%;\n  border: none;\n  background: transparent;\n  color: #16a34a;\n  font-size: 0.9rem;\n  font-weight: 500;\n  cursor: pointer;\n  text-align: center;\n  text-decoration: underline;\n}\n\n.register-link:hover {\n  color: #15803d;\n}\n\n@media (max-width: 640px) {\n  .register-page {\n    margin-top: 24px;\n    padding-inline: 18px;\n  }\n}\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header-left {\n  display: inline-flex;\n  align-items: center;\n  gap: 12px;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Header User Menu */\n.header-go-login {\n  padding: 8px 18px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.9rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #fffbeb;\n  background: rgba(15, 23, 42, 0.25);\n  box-shadow:\n    0 6px 14px rgba(15, 23, 42, 0.4),\n    0 0 0 1px rgba(15, 23, 42, 0.35);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.header-go-login:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.55),\n    0 0 0 1px rgba(15, 23, 42, 0.45);\n  filter: brightness(1.05);\n  background: rgba(15, 23, 42, 0.35);\n}\n\n.header-go-login:active {\n  transform: translateY(0);\n  box-shadow:\n    0 6px 16px rgba(15, 23, 42, 0.45),\n    0 0 0 1px rgba(15, 23, 42, 0.45);\n}\n\n.header-go-login:focus-visible {\n  outline: 2px solid #fef3c7;\n  outline-offset: 2px;\n}\n\n.header-user-menu {\n  position: relative;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.header-username {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.9rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #111827;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 6px 16px rgba(15, 23, 42, 0.25),\n    0 0 0 1px rgba(254, 249, 195, 0.9);\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.25s ease,\n    filter 0.15s ease;\n}\n\n.header-username::after {\n  content: '▾';\n  font-size: 0.75rem;\n}\n\n.header-username:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.35),\n    0 0 0 1px rgba(254, 240, 138, 0.9);\n  filter: brightness(1.02);\n  background: #fefce8;\n}\n\n.header-username:focus-visible {\n  outline: 2px solid #fbbf24;\n  outline-offset: 2px;\n}\n\n.header-user-dropdown {\n  position: absolute;\n  top: calc(100% + 8px);\n  right: 0;\n  min-width: 160px;\n  padding: 8px;\n  border-radius: 14px;\n  background: rgba(255, 255, 255, 0.98);\n  box-shadow:\n    0 14px 30px rgba(15, 23, 42, 0.28),\n    0 0 0 1px rgba(148, 163, 184, 0.5);\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n  z-index: 1100;\n  backdrop-filter: blur(10px);\n}\n\n.header-user-dropdown button {\n  width: 100%;\n  border-radius: 10px;\n  border: none;\n  padding: 8px 10px;\n  font-size: 0.86rem;\n  font-weight: 500;\n  text-align: left;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  gap: 8px;\n  background: transparent;\n  transition:\n    background-color 0.15s ease,\n    color 0.15s ease,\n    transform 0.1s ease;\n}\n\n.header-go-user-profile {\n  color: #111827;\n}\n\n.header-go-user-profile:hover {\n  background-color: #eff6ff;\n  color: #1d4ed8;\n  transform: translateY(-1px);\n}\n\n.header-logout-btn {\n  color: #b91c1c;\n}\n\n.header-logout-btn:hover {\n  background-color: #fef2f2;\n  color: #991b1b;\n  transform: translateY(-1px);\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n.home-page {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 16px;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.home-greeting {\n  font-size: 1.4rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.home-go-products-link {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.home-go-products-link:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n/* Login Page */\n.login-page {\n  max-width: 420px;\n  margin: 40px auto 0;\n  padding: 32px 24px 28px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  text-align: left;\n}\n\n.login-page h1 {\n  text-align: center;\n  margin-bottom: 20px;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.username,\n.password {\n  padding: 10px 12px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 0.95rem;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;\n  background-color: #f9fafb;\n}\n\n.username:focus,\n.password:focus {\n  border-color: #6366f1;\n  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);\n  background-color: #ffffff;\n}\n\n.login-error {\n  font-size: 0.9rem;\n  color: #dc2626;\n  background-color: #fef2f2;\n  border-radius: 10px;\n  padding: 8px 10px;\n  border: 1px solid #fecaca;\n}\n\n.login-btn {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #4f46e5);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n  width: 100%;\n}\n\n.login-btn:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.login-btn:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.login-btn:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Products Page */\n.products-page {\n  display: flex;\n  flex-direction: column;\n  gap: 20px;\n}\n\n.products-page-title {\n  font-size: clamp(1.6rem, 2.3vw, 2.1rem);\n  font-weight: 700;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 20px;\n  margin-top: 8px;\n}\n\n.product-card {\n  position: relative;\n  border-radius: 18px;\n  padding: 14px 14px 16px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.25);\n  display: flex;\n  flex-direction: column;\n  align-items: stretch;\n  overflow: hidden;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(148, 163, 184, 0.35);\n  background: rgba(255, 255, 255, 0.99);\n}\n\n.product-image {\n  width: 100%;\n  height: 170px;\n  object-fit: cover;\n  border-radius: 14px;\n  margin-bottom: 12px;\n  background: #e5e7eb;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #111827;\n  margin-bottom: 6px;\n  text-align: left;\n}\n\n.product-price {\n  font-size: 0.98rem;\n  font-weight: 700;\n  color: #16a34a;\n  text-align: left;\n}\n\n.product-quantity {\n  font-size: 0.95rem;\n  font-weight: 500;\n  color: #4b5563;\n  margin-top: 4px;\n  text-align: left;\n}\n\n.product-description {\n  margin-top: 10px;\n  font-size: 0.95rem;\n  color: #374151;\n  text-align: left;\n  line-height: 1.5;\n}\n\n/* Product Detail Specific */\n.product-detail-card {\n  max-width: 520px;\n  margin: 0 auto;\n}\n\n/* Profile Page */\n.profile-page {\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.profile-card {\n  max-width: 420px;\n  width: 100%;\n  margin: 40px auto 0;\n  padding: 32px 26px 28px;\n  border-radius: 20px;\n  background: rgba(255, 255, 255, 0.98);\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.28);\n  text-align: center;\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.profile-avatar {\n  width: 80px;\n  height: 80px;\n  border-radius: 999px;\n  background: radial-gradient(circle at 30% 30%, #fee2e2, #fecaca, #f97316);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  margin: 0 auto 8px;\n  box-shadow: 0 14px 30px rgba(248, 113, 113, 0.4);\n}\n\n.profile-avatar-icon {\n  font-size: 2rem;\n  font-weight: 700;\n  color: #ffffff;\n}\n\n.profile-username {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n  margin-bottom: 4px;\n}\n\n.profile-role {\n  font-size: 0.95rem;\n  font-weight: 600;\n  color: #6b7280;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n}\n\n.profile-coin {\n  margin-top: 10px;\n  padding: 12px 18px;\n  border-radius: 16px;\n  background: linear-gradient(135deg, #22c55e0f, #16a34a1a);\n  border: 1px solid rgba(34, 197, 94, 0.4);\n  display: inline-flex;\n  align-items: baseline;\n  gap: 8px;\n  justify-content: center;\n  margin-inline: auto;\n}\n\n.profile-coin-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #15803d;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n}\n\n.profile-coin-value {\n  font-size: 1.4rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.profile-loading {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n\n  .login-page {\n    margin-top: 24px;\n    padding-inline: 18px;\n  }\n\n  .profile-card {\n    margin-top: 24px;\n    padding-inline: 20px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\nimport HeaderUserMenu from './components/HeaderUserMenu'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\">\n        <div\n          className=\"site-header-left\"\n          onClick={() => navigate('/')}\n        >\n          <span className=\"site-header-logo\">🛍️</span>\n          <span className=\"site-header-title\">WebBench Shopping Mart</span>\n        </div>\n        <HeaderUserMenu />\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\nimport ProductsPage from './pages/products'\nimport ProductDetailPage from './pages/product-detail'\nimport RegisterPage from './pages/register'\nimport ProfilePage from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '/register',\n        element: <RegisterPage />,\n      },\n      {\n        path: '/products',\n        element: <ProductsPage />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetailPage />,\n      },\n      {\n        path: '/profile/:username',\n        element: <ProfilePage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);\n``````plugins/auth.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\ninterface AuthRequestBody {\n  username: string\n  password: string\n}\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst TOKEN_COOKIE_KEY = 'TOKEN'\n\nconst authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  const secretKey = new TextEncoder().encode(SECRET)\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'\n      const params = [username]\n\n      db.get(sql, params, async (err, row) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (!row || row.password !== password) {\n          resolve(\n            reply\n              .status(401)\n              .send({ success: false, message: 'Invalid username or password' })\n          )\n          return\n        }\n\n        try {\n          const jwt = await new SignJWT({\n            username: row.username,\n            role: row.role,\n          })\n            .setProtectedHeader({ alg: 'HS256' })\n            .setExpirationTime('1h')\n            .sign(secretKey)\n\n          reply\n            .setCookie(TOKEN_COOKIE_KEY, jwt, {\n              httpOnly: true,\n              sameSite: 'lax',\n              path: '/',\n              maxAge: 60 * 60,\n            })\n            .send({ success: true })\n          resolve(undefined)\n        } catch (signError) {\n          fastify.log.error(signError)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to generate token' })\n          )\n        }\n      })\n    })\n  })\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const checkSql = 'SELECT id FROM users WHERE username = ? LIMIT 1'\n      const checkParams = [username]\n\n      db.get(checkSql, checkParams, (checkErr, existing) => {\n        if (checkErr) {\n          fastify.log.error(checkErr)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (existing) {\n          resolve(\n            reply\n              .status(400)\n              .send({ success: false, message: 'Username already exists' })\n          )\n          return\n        }\n\n        const insertSql =\n          'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n        const insertParams = [username, password, 'user', 1000]\n\n        db.run(insertSql, insertParams, function (insertErr) {\n          if (insertErr) {\n            fastify.log.error(insertErr)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to authenticate user' })\n            )\n            return\n          }\n\n          const payload = {\n            username,\n            role: 'user',\n          }\n\n          ;(async () => {\n            try {\n              const jwt = await new SignJWT(payload)\n                .setProtectedHeader({ alg: 'HS256' })\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply\n                .setCookie(TOKEN_COOKIE_KEY, jwt, {\n                  httpOnly: true,\n                  sameSite: 'lax',\n                  path: '/',\n                  maxAge: 60 * 60,\n                })\n                .send({ success: true })\n              resolve(undefined)\n            } catch (err) {\n              fastify.log.error(err)\n              reject(\n                reply\n                  .status(500)\n                  .send({ success: false, message: 'Failed to generate token' })\n              )\n            }\n          })()\n        })\n      })\n    })\n  })\n\n  fastify.post('/api/logout', async (_request, reply) => {\n    reply\n      .clearCookie(TOKEN_COOKIE_KEY, {\n        httpOnly: true,\n        sameSite: 'lax',\n        path: '/',\n      })\n      .send({ success: true })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const sql =\n          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n        const params = [username]\n\n        db.get(sql, params, (err, row) => {\n          if (err) {\n            fastify.log.error(err)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to fetch user info' })\n            )\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply\n                .status(401)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          resolve(\n            reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin,\n            })\n          )\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n}\n\nexport default fp(authPlugin)\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````plugins/user.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport { jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst TOKEN_COOKIE_KEY = 'TOKEN'\n\nconst userPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  const secretKey = new TextEncoder().encode(SECRET)\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const requesterUsername = payload.username as string | undefined\n      const requesterRole = payload.role as string | undefined\n\n      if (!requesterUsername || !requesterRole) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      const targetUsername = (request.params as any).username as string\n\n      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {\n        return reply.status(403).send({ success: false, message: 'Forbidden' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const sql =\n          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n        const params = [targetUsername]\n\n        db.get(sql, params, (err, row) => {\n          if (err) {\n            fastify.log.error(err)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to fetch user' })\n            )\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply\n                .status(404)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          resolve(\n            reply.send({\n              success: true,\n              user: {\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              },\n            })\n          )\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n}\n\nexport default fp(userPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add Recharge Button (.recharge-button) in Profile page\n2) Button is only visible when the user of the profile is current user\n3) When Recharge Button clicked, recharge 1000 coin\n4) Create CSS to beautify UI\n5) DO NOT use a third-party UI library\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/profile.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { useAuth } from '../context/auth'

interface ProfileUser {
  username: string
  role: string
  coin: number
}

const ProfilePage: React.FC = () => {
  const { username } = useParams<{ username: string }>()
  const navigate = useNavigate()
  const { user, loading, setUser } = useAuth()
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [profileLoading, setProfileLoading] = useState<boolean>(true)
  const [recharging, setRecharging] = useState(false)

  useEffect(() => {
    if (!username) {
      setError('User not found')
      setProfileLoading(false)
      return
    }
  }, [username])

  useEffect(() => {
    if (loading) return

    if (!user) {
      navigate('/login')
      return
    }

    if (user.role !== 'admin' && user.username !== username) {
      navigate('/login')
      return
    }

    const fetchProfile = async () => {
      try {
        const res = await fetch(`/api/users/${encodeURIComponent(username as string)}`)
        const data = await res.json()

        if (!res.ok || !data.success || !data.user) {
          setError('User not found')
          setProfileUser(null)
        } else {
          setProfileUser({
            username: data.user.username,
            role: data.user.role,
            coin: data.user.coin,
          })
        }
      } catch {
        setError('User not found')
        setProfileUser(null)
      } finally {
        setProfileLoading(false)
      }
    }

    fetchProfile()
  }, [user, loading, username, navigate])

  const handleRecharge = async () => {
    if (!profileUser || !user || user.username !== profileUser.username) return
    if (recharging) return

    setRecharging(true)
    try {
      const res = await fetch(`/api/users/${encodeURIComponent(profileUser.username)}/recharge`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
      })

      const data = await res.json()

      if (!res.ok || !data.success || !data.user) {
        return
      }

      setProfileUser({
        username: data.user.username,
        role: data.user.role,
        coin: data.user.coin,
      })

      if (setUser) {
        setUser((prev) => {
          if (!prev) return prev
          if (prev.username !== data.user.username) return prev
          return {
            ...prev,
            coin: data.user.coin,
          }
        })
      }
    } catch {
      // ignore recharge error
    } finally {
      setRecharging(false)
    }
  }

  if (loading || profileLoading) {
    return (
      <div className="profile-page">
        <div className="profile-card">
          <div className="profile-loading">Loading profile...</div>
        </div>
      </div>
    )
  }

  if (error || !profileUser) {
    return (
      <div className="profile-page">
        <div className="profile-card">
          <h1 className="profile-username">User not found</h1>
        </div>
      </div>
    )
  }

  const isCurrentUser = !!user && user.username === profileUser.username

  return (
    <div className="profile-page">
      <div className="profile-card">
        <div className="profile-avatar">
          <span className="profile-avatar-icon">
            {profileUser.username.charAt(0).toUpperCase()}
          </span>
        </div>
        <h1 className="profile-username">{profileUser.username}</h1>
        <div className="profile-role">{profileUser.role === 'admin' ? 'Administrator' : 'User'}</div>
        <div className="profile-coin">
          <span className="profile-coin-label">Coins</span>
          <span className="profile-coin-value">{profileUser.coin}</span>
        </div>
        {isCurrentUser && (
          <button
            type="button"
            className="recharge-button"
            onClick={handleRecharge}
            disabled={recharging}
          >
            {recharging ? 'Recharging...' : '+1000 Recharge'}
          </button>
        )}
      </div>
    </div>
  )
}

export default ProfilePage
```
```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header */
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  cursor: pointer;
  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
}

.site-header-left {
  display: inline-flex;
  align-items: center;
  gap: 12px;
}

.site-header:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);
  background: linear-gradient(90deg, #ff9966, #ff5e62);
}

.site-header-logo {
  font-size: 1.5rem;
}

.site-header-title {
  text-transform: uppercase;
}

/* Header User Menu */
.header-go-login {
  padding: 8px 18px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.9rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #fffbeb;
  background: rgba(15, 23, 42, 0.25);
  box-shadow:
    0 6px 14px rgba(15, 23, 42, 0.4),
    0 0 0 1px rgba(15, 23, 42, 0.35);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.header-go-login:hover {
  transform: translateY(-1px);
  box-shadow:
    0 10px 22px rgba(15, 23, 42, 0.55),
    0 0 0 1px rgba(15, 23, 42, 0.45);
  filter: brightness(1.05);
  background: rgba(15, 23, 42, 0.35);
}

.header-go-login:active {
  transform: translateY(0);
  box-shadow:
    0 6px 16px rgba(15, 23, 42, 0.45),
    0 0 0 1px rgba(15, 23, 42, 0.45);
}

.header-go-login:focus-visible {
  outline: 2px solid #fef3c7;
  outline-offset: 2px;
}

.header-user-menu {
  position: relative;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

.header-username {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.9rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #111827;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 6px 16px rgba(15, 23, 42, 0.25),
    0 0 0 1px rgba(254, 249, 195, 0.9);
  display: inline-flex;
  align-items: center;
  gap: 8px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.25s ease,
    filter 0.15s ease;
}

.header-username::after {
  content: '▾';
  font-size: 0.75rem;
}

.header-username:hover {
  transform: translateY(-1px);
  box-shadow:
    0 10px 22px rgba(15, 23, 42, 0.35),
    0 0 0 1px rgba(254, 240, 138, 0.9);
  filter: brightness(1.02);
  background: #fefce8;
}

.header-username:focus-visible {
  outline: 2px solid #fbbf24;
  outline-offset: 2px;
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 8px);
  right: 0;
  min-width: 160px;
  padding: 8px;
  border-radius: 14px;
  background: rgba(255, 255, 255, 0.98);
  box-shadow:
    0 14px 30px rgba(15, 23, 42, 0.28),
    0 0 0 1px rgba(148, 163, 184, 0.5);
  display: flex;
  flex-direction: column;
  gap: 6px;
  z-index: 1100;
  backdrop-filter: blur(10px);
}

.header-user-dropdown button {
  width: 100%;
  border-radius: 10px;
  border: none;
  padding: 8px 10px;
  font-size: 0.86rem;
  font-weight: 500;
  text-align: left;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 8px;
  background: transparent;
  transition:
    background-color 0.15s ease,
    color 0.15s ease,
    transform 0.1s ease;
}

.header-go-user-profile {
  color: #111827;
}

.header-go-user-profile:hover {
  background-color: #eff6ff;
  color: #1d4ed8;
  transform: translateY(-1px);
}

.header-logout-btn {
  color: #b91c1c;
}

.header-logout-btn:hover {
  background-color: #fef2f2;
  color: #991b1b;
  transform: translateY(-1px);
}

/* Main */
.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

/* Footer */
.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}

/* Home & Login */
.site-main h1 {
  font-size: clamp(1.8rem, 2.6vw, 2.4rem);
  margin-bottom: 16px;
}

.home-page {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
}

.home-greeting {
  font-size: 1.4rem;
  font-weight: 700;
  color: #16a34a;
}

.home-go-products-link {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.home-go-products-link:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

/* Login Page */
.login-page {
  max-width: 420px;
  margin: 40px auto 0;
  padding: 32px 24px 28px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  text-align: left;
}

.login-page h1 {
  text-align: center;
  margin-bottom: 20px;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.username,
.password {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 0.95rem;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
  background-color: #f9fafb;
}

.username:focus,
.password:focus {
  border-color: #6366f1;
  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);
  background-color: #ffffff;
}

.login-error {
  font-size: 0.9rem;
  color: #dc2626;
  background-color: #fef2f2;
  border-radius: 10px;
  padding: 8px 10px;
  border: 1px solid #fecaca;
}

.login-btn {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #4f46e5);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
  width: 100%;
}

.login-btn:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.login-btn:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.login-btn:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* 404 Page */
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 48px 16px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  max-width: 560px;
  margin: 40px auto 0;
  backdrop-filter: blur(14px);
}

.not-found h1 {
  font-size: clamp(1.8rem, 3vw, 2.4rem);
  font-weight: 750;
  color: #111827;
}

.not-found-description {
  font-size: 0.98rem;
  color: #4b5563;
  max-width: 420px;
}

/* Button */
.not-found-go-to-home {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #ec4899);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.not-found-go-to-home:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* Products Page */
.products-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.products-page-title {
  font-size: clamp(1.6rem, 2.3vw, 2.1rem);
  font-weight: 700;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 20px;
  margin-top: 8px;
}

.product-card {
  position: relative;
  border-radius: 18px;
  padding: 14px 14px 16px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.25);
  display: flex;
  flex-direction: column;
  align-items: stretch;
  overflow: hidden;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(148, 163, 184, 0.35);
  background: rgba(255, 255, 255, 0.99);
}

.product-image {
  width: 100%;
  height: 170px;
  object-fit: cover;
  border-radius: 14px;
  margin-bottom: 12px;
  background: #e5e7eb;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #111827;
  margin-bottom: 6px;
  text-align: left;
}

.product-price {
  font-size: 0.98rem;
  font-weight: 700;
  color: #16a34a;
  text-align: left;
}

.product-quantity {
  font-size: 0.95rem;
  font-weight: 500;
  color: #4b5563;
  margin-top: 4px;
  text-align: left;
}

.product-description {
  margin-top: 10px;
  font-size: 0.95rem;
  color: #374151;
  text-align: left;
  line-height: 1.5;
}

/* Product Detail Specific */
.product-detail-card {
  max-width: 520px;
  margin: 0 auto;
}

/* Profile Page */
.profile-page {
  display: flex;
  justify-content: center;
  align-items: center;
}

.profile-card {
  max-width: 420px;
  width: 100%;
  margin: 40px auto 0;
  padding: 32px 26px 28px;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.98);
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.28);
  text-align: center;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.profile-avatar {
  width: 80px;
  height: 80px;
  border-radius: 999px;
  background: radial-gradient(circle at 30% 30%, #fee2e2, #fecaca, #f97316);
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 8px;
  box-shadow: 0 14px 30px rgba(248, 113, 113, 0.4);
}

.profile-avatar-icon {
  font-size: 2rem;
  font-weight: 700;
  color: #ffffff;
}

.profile-username {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
  margin-bottom: 4px;
}

.profile-role {
  font-size: 0.95rem;
  font-weight: 600;
  color: #6b7280;
  text-transform: uppercase;
  letter-spacing: 0.08em;
}

.profile-coin {
  margin-top: 10px;
  padding: 12px 18px;
  border-radius: 16px;
  background: linear-gradient(135deg, #22c55e0f, #16a34a1a);
  border: 1px solid rgba(34, 197, 94, 0.4);
  display: inline-flex;
  align-items: baseline;
  gap: 8px;
  justify-content: center;
  margin-inline: auto;
}

.profile-coin-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #15803d;
  text-transform: uppercase;
  letter-spacing: 0.08em;
}

.profile-coin-value {
  font-size: 1.4rem;
  font-weight: 700;
  color: #16a34a;
}

.profile-loading {
  font-size: 1rem;
  color: #4b5563;
}

.recharge-button {
  margin-top: 16px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 12px 24px rgba(22, 163, 74, 0.28),
    0 2px 6px rgba(15, 23, 42, 0.2);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease,
    opacity 0.15s ease;
}

.recharge-button::before {
  content: '⚡';
  font-size: 1rem;
}

.recharge-button:hover {
  transform: translateY(-1px);
  box-shadow:
    0 16px 30px rgba(22, 163, 74, 0.34),
    0 6px 10px rgba(15, 23, 42, 0.24);
  filter: brightness(1.05);
}

.recharge-button:active {
  transform: translateY(0);
  box-shadow:
    0 10px 22px rgba(22, 163, 74, 0.28),
    0 2px 6px rgba(15, 23, 42, 0.2);
}

.recharge-button:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

.recharge-button:disabled {
  cursor: not-allowed;
  opacity: 0.7;
  transform: none;
  box-shadow:
    0 8px 18px rgba(22, 163, 74, 0.22),
    0 2px 4px rgba(15, 23, 42, 0.18);
}

/* Responsive */
@media (max-width: 640px) {
  .site-main {
    padding-inline: 16px;
  }

  .site-header {
    padding-inline: 16px;
    font-size: 1.05rem;
  }

  .not-found {
    margin-top: 24px;
    padding: 32px 16px;
  }

  .login-page {
    margin-top: 24px;
    padding-inline: 18px;
  }

  .profile-card {
    margin-top: 24px;
    padding-inline: 20px;
  }
}
```
```ts
plugins/user.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import { jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const TOKEN_COOKIE_KEY = 'TOKEN'

const userPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  const secretKey = new TextEncoder().encode(SECRET)

  fastify.get('/api/users/:username', async (request, reply) => {
    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const requesterUsername = payload.username as string | undefined
      const requesterRole = payload.role as string | undefined

      if (!requesterUsername || !requesterRole) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      const targetUsername = (request.params as any).username as string

      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {
        return reply.status(403).send({ success: false, message: 'Forbidden' })
      }

      return new Promise((resolve, reject) => {
        const sql =
          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
        const params = [targetUsername]

        db.get(sql, params, (err, row) => {
          if (err) {
            fastify.log.error(err)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to fetch user' })
            )
            return
          }

          if (!row) {
            resolve(
              reply
                .status(404)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          resolve(
            reply.send({
              success: true,
              user: {
                username: row.username,
                role: row.role,
                coin: row.coin,
              },
            })
          )
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })

  fastify.post('/api/users/:username/recharge', async (request, reply) => {
    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const requesterUsername = payload.username as string | undefined
      const requesterRole = payload.role as string | undefined

      if (!requesterUsername || !requesterRole) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      const targetUsername = (request.params as any).username as string

      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {
        return reply.status(403).send({ success: false, message: 'Forbidden' })
      }

      return new Promise((resolve, reject) => {
        const updateSql =
          'UPDATE users SET coin = coin + 1000 WHERE username = ?'
        const updateParams = [targetUsername]

        db.run(updateSql, updateParams, function (updateErr) {
          if (updateErr) {
            fastify.log.error(updateErr)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to recharge coin' })
            )
            return
          }

          if (this.changes === 0) {
            resolve(
              reply
                .status(404)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          const selectSql =
            'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
          const selectParams = [targetUsername]

          db.get(selectSql, selectParams, (selectErr, row) => {
            if (selectErr) {
              fastify.log.error(selectErr)
              reject(
                reply
                  .status(500)
                  .send({ success: false, message: 'Failed to fetch user' })
              )
              return
            }

            if (!row) {
              resolve(
                reply
                  .status(404)
                  .send({ success: false, message: 'User not found' })
              )
              return
            }

            resolve(
              reply.send({
                success: true,
                user: {
                  username: row.username,
                  role: row.role,
                  coin: row.coin,
                },
              })
            )
          })
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })
}

export default fp(userPlugin)
```
# task-12 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: postcss-best-practices\ndescription: PostCSS best practices and configuration guidelines for modern CSS processing and optimization\n---\n\n# PostCSS Best Practices\n\nYou are an expert in PostCSS, CSS processing pipelines, and modern CSS tooling.\n\n## Key Principles\n\n- Use PostCSS as a modular CSS processor with purpose-specific plugins\n- Write future-proof CSS using modern syntax with appropriate transpilation\n- Optimize CSS output for production with minification and autoprefixing\n- Keep plugin configurations minimal and purposeful\n\n## What is PostCSS\n\nPostCSS is a tool for transforming CSS with JavaScript plugins. Unlike preprocessors (Sass/Less), PostCSS:\n- Is modular - add only the features you need\n- Can parse and transform standard CSS\n- Enables future CSS syntax today\n- Optimizes and minifies output\n- Works with any build tool\n\n## Project Setup\n\n### Installation\n```bash\n# Core PostCSS\nnpm install postcss postcss-cli --save-dev\n\n# Common plugins\nnpm install autoprefixer cssnano postcss-preset-env --save-dev\n\n# Optional plugins\nnpm install postcss-import postcss-nested postcss-custom-media --save-dev\n```\n\n### Configuration File\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-properties': true,\n      },\n    }),\n    require('autoprefixer'),\n    require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n      }],\n    }),\n  ],\n};\n```\n\n### Build Tool Integration\n\n#### Webpack\n```javascript\n// webpack.config.js\nmodule.exports = {\n  module: {\n    rules: [\n      {\n        test: /\\.css$/,\n        use: [\n          'style-loader',\n          'css-loader',\n          'postcss-loader',\n        ],\n      },\n    ],\n  },\n};\n```\n\n#### Vite\n```javascript\n// vite.config.js\nimport { defineConfig } from 'vite';\n\nexport default defineConfig({\n  css: {\n    postcss: './postcss.config.js',\n  },\n});\n```\n\n#### Next.js\n```javascript\n// postcss.config.js (auto-detected)\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n  },\n};\n```\n\n## Essential Plugins\n\n### postcss-preset-env\n\nEnables modern CSS features with polyfills:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-preset-env')({\n      stage: 2, // Stage 2 features are stable\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n        'custom-selectors': true,\n        'gap-properties': true,\n        'logical-properties-and-values': true,\n      },\n      autoprefixer: { grid: true },\n      browsers: 'last 2 versions',\n    }),\n  ],\n};\n```\n\n### autoprefixer\n\nAdds vendor prefixes automatically:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('autoprefixer')({\n      grid: 'autoplace', // Enable grid prefixes\n      flexbox: true,\n    }),\n  ],\n};\n\n// Input CSS\n.element {\n  display: flex;\n  user-select: none;\n}\n\n// Output CSS\n.element {\n  display: -webkit-box;\n  display: -ms-flexbox;\n  display: flex;\n  -webkit-user-select: none;\n     -moz-user-select: none;\n      -ms-user-select: none;\n          user-select: none;\n}\n```\n\n### cssnano\n\nMinifies and optimizes CSS for production:\n\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        normalizeWhitespace: true,\n        minifyFontValues: true,\n        minifyGradients: true,\n        reduceIdents: false, // Preserve animation names\n        mergeRules: true,\n        mergeLonghand: true,\n      }],\n    }),\n  ].filter(Boolean),\n};\n```\n\n### postcss-import\n\nInline @import statements:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-import')({\n      path: ['src/styles'],\n    }),\n  ],\n};\n```\n\n```css\n/* main.css */\n@import 'variables.css';\n@import 'base.css';\n@import 'components/buttons.css';\n@import 'components/cards.css';\n```\n\n### postcss-nested\n\nEnables Sass-like nesting:\n\n```javascript\n// postcss.config.js\nmodule.exports = {\n  plugins: [\n    require('postcss-nested'),\n  ],\n};\n```\n\n```css\n/* Input */\n.card {\n  background: white;\n\n  &__header {\n    padding: 16px;\n  }\n\n  &__body {\n    padding: 16px;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n\n/* Output */\n.card {\n  background: white;\n}\n.card__header {\n  padding: 16px;\n}\n.card__body {\n  padding: 16px;\n}\n.card:hover {\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n}\n@media (min-width: 768px) {\n  .card {\n    display: flex;\n  }\n}\n```\n\n## Modern CSS Features\n\n### CSS Nesting (Native)\n```css\n/* Modern browsers support native nesting */\n.card {\n  background: white;\n  border-radius: 8px;\n\n  & .card-header {\n    padding: 1rem;\n    border-bottom: 1px solid #eee;\n  }\n\n  & .card-body {\n    padding: 1rem;\n  }\n\n  &:hover {\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n  }\n\n  @media (min-width: 768px) {\n    display: flex;\n  }\n}\n```\n\n### Custom Properties (CSS Variables)\n```css\n:root {\n  /* Colors */\n  --color-primary: #3498db;\n  --color-primary-light: color-mix(in srgb, var(--color-primary), white 20%);\n  --color-primary-dark: color-mix(in srgb, var(--color-primary), black 20%);\n  --color-text: #333333;\n  --color-background: #ffffff;\n  --color-border: #e0e0e0;\n\n  /* Typography */\n  --font-family-base: 'Helvetica Neue', Arial, sans-serif;\n  --font-size-base: 1rem;\n  --line-height-base: 1.5;\n\n  /* Spacing */\n  --spacing-unit: 8px;\n  --spacing-sm: calc(var(--spacing-unit) * 1);\n  --spacing-md: calc(var(--spacing-unit) * 2);\n  --spacing-lg: calc(var(--spacing-unit) * 3);\n  --spacing-xl: calc(var(--spacing-unit) * 4);\n\n  /* Transitions */\n  --transition-base: 0.3s ease;\n\n  /* Shadows */\n  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);\n  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);\n}\n\n.button {\n  padding: var(--spacing-sm) var(--spacing-md);\n  background: var(--color-primary);\n  color: white;\n  transition: background var(--transition-base);\n}\n\n.button:hover {\n  background: var(--color-primary-dark);\n}\n```\n\n### Custom Media Queries\n```css\n/* Define custom media queries */\n@custom-media --viewport-sm (min-width: 576px);\n@custom-media --viewport-md (min-width: 768px);\n@custom-media --viewport-lg (min-width: 992px);\n@custom-media --viewport-xl (min-width: 1200px);\n\n@custom-media --motion-ok (prefers-reduced-motion: no-preference);\n@custom-media --dark-mode (prefers-color-scheme: dark);\n\n/* Usage */\n.element {\n  width: 100%;\n}\n\n@media (--viewport-md) {\n  .element {\n    width: 50%;\n  }\n}\n\n@media (--viewport-lg) {\n  .element {\n    width: 33.333%;\n  }\n}\n\n@media (--motion-ok) {\n  .element {\n    transition: transform 0.3s ease;\n  }\n}\n```\n\n### Custom Selectors\n```css\n/* Define reusable selectors */\n@custom-selector :--heading h1, h2, h3, h4, h5, h6;\n@custom-selector :--button button, [type=\"button\"], [type=\"submit\"];\n@custom-selector :--enter :hover, :focus;\n\n/* Usage */\n:--heading {\n  font-family: var(--font-family-heading);\n  line-height: 1.2;\n  margin-bottom: 1rem;\n}\n\n:--button {\n  cursor: pointer;\n  font-family: inherit;\n}\n\n.link:--enter {\n  color: var(--color-primary);\n  text-decoration: underline;\n}\n```\n\n### Logical Properties\n```css\n/* Use logical properties for internationalization */\n.element {\n  /* Instead of margin-left/right */\n  margin-inline: auto;\n\n  /* Instead of padding-top/bottom */\n  padding-block: var(--spacing-md);\n\n  /* Instead of width/height */\n  inline-size: 100%;\n  block-size: auto;\n\n  /* Instead of border-left */\n  border-inline-start: 2px solid var(--color-primary);\n\n  /* Instead of text-align: left */\n  text-align: start;\n}\n```\n\n### Container Queries\n```css\n/* Modern container queries */\n.card-container {\n  container-type: inline-size;\n  container-name: card;\n}\n\n.card {\n  display: block;\n}\n\n@container card (min-width: 400px) {\n  .card {\n    display: flex;\n  }\n}\n\n@container card (min-width: 600px) {\n  .card {\n    gap: 2rem;\n  }\n}\n```\n\n## File Organization\n\n### Structure\n```\nsrc/\n├── styles/\n│   ├── base/\n│   │   ├── reset.css\n│   │   ├── typography.css\n│   │   └── base.css\n│   ├── components/\n│   │   ├── buttons.css\n│   │   ├── cards.css\n│   │   ├── forms.css\n│   │   └── navigation.css\n│   ├── layout/\n│   │   ├── header.css\n│   │   ├── footer.css\n│   │   └── grid.css\n│   ├── utilities/\n│   │   ├── spacing.css\n│   │   ├── colors.css\n│   │   └── display.css\n│   ├── variables.css\n│   └── main.css\n├── postcss.config.js\n└── package.json\n```\n\n### Main Entry Point\n```css\n/* main.css */\n\n/* Variables first */\n@import 'variables.css';\n\n/* Reset and base styles */\n@import 'base/reset.css';\n@import 'base/typography.css';\n@import 'base/base.css';\n\n/* Layout */\n@import 'layout/grid.css';\n@import 'layout/header.css';\n@import 'layout/footer.css';\n\n/* Components */\n@import 'components/buttons.css';\n@import 'components/cards.css';\n@import 'components/forms.css';\n@import 'components/navigation.css';\n\n/* Utilities (last for specificity) */\n@import 'utilities/spacing.css';\n@import 'utilities/colors.css';\n@import 'utilities/display.css';\n```\n\n## Production Configuration\n\n### Environment-Based Config\n```javascript\n// postcss.config.js\nconst isProduction = process.env.NODE_ENV === 'production';\n\nmodule.exports = {\n  plugins: [\n    // Always run these\n    require('postcss-import'),\n    require('postcss-preset-env')({\n      stage: 2,\n      features: {\n        'nesting-rules': true,\n        'custom-media-queries': true,\n      },\n    }),\n    require('autoprefixer'),\n\n    // Production only\n    isProduction && require('cssnano')({\n      preset: ['default', {\n        discardComments: { removeAll: true },\n        reduceIdents: false,\n        zindex: false,\n      }],\n    }),\n\n    isProduction && require('@fullhuman/postcss-purgecss')({\n      content: [\n        './src/**/*.html',\n        './src/**/*.js',\n        './src/**/*.jsx',\n        './src/**/*.tsx',\n      ],\n      safelist: {\n        standard: [/^is-/, /^has-/, /^js-/],\n        deep: [/modal/, /tooltip/],\n      },\n    }),\n  ].filter(Boolean),\n};\n```\n\n### Browser Support\n```javascript\n// package.json\n{\n  \"browserslist\": [\n    \"> 1%\",\n    \"last 2 versions\",\n    \"not dead\",\n    \"not ie 11\"\n  ]\n}\n\n// Or .browserslistrc\n> 1%\nlast 2 versions\nnot dead\nnot ie 11\n```\n\n## Useful Plugin Configurations\n\n### postcss-custom-media\n```javascript\nrequire('postcss-custom-media')({\n  importFrom: [\n    {\n      customMedia: {\n        '--viewport-sm': '(min-width: 576px)',\n        '--viewport-md': '(min-width: 768px)',\n        '--viewport-lg': '(min-width: 992px)',\n        '--viewport-xl': '(min-width: 1200px)',\n      },\n    },\n  ],\n});\n```\n\n### postcss-mixins\n```javascript\nrequire('postcss-mixins')({\n  mixins: {\n    'flex-center': {\n      display: 'flex',\n      'align-items': 'center',\n      'justify-content': 'center',\n    },\n    'visually-hidden': {\n      position: 'absolute',\n      width: '1px',\n      height: '1px',\n      overflow: 'hidden',\n      clip: 'rect(0, 0, 0, 0)',\n    },\n  },\n});\n```\n\n### postcss-simple-vars\n```javascript\nrequire('postcss-simple-vars')({\n  variables: {\n    'color-primary': '#3498db',\n    'spacing-unit': '8px',\n  },\n});\n```\n\n## Performance Tips\n\n- Order plugins correctly: import, preset-env/nesting, autoprefixer, cssnano\n- Use PurgeCSS to remove unused styles in production\n- Enable source maps only in development\n- Cache PostCSS results in build tools when possible\n- Avoid unnecessary plugins - each adds processing time\n- Use browserslist to target only necessary browsers\n\n## Common Plugin Combinations\n\n### Minimal Setup\n```javascript\nmodule.exports = {\n  plugins: [\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Modern CSS Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-preset-env')({ stage: 2 }),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### Sass-like Features\n```javascript\nmodule.exports = {\n  plugins: [\n    require('postcss-import'),\n    require('postcss-mixins'),\n    require('postcss-simple-vars'),\n    require('postcss-nested'),\n    require('autoprefixer'),\n    require('cssnano'),\n  ],\n};\n```\n\n### With Tailwind CSS\n```javascript\nmodule.exports = {\n  plugins: {\n    'postcss-import': {},\n    'tailwindcss/nesting': {},\n    tailwindcss: {},\n    autoprefixer: {},\n    ...(process.env.NODE_ENV === 'production' ? { cssnano: {} } : {}),\n  },\n};\n```\n\n## Debugging\n\n### Enable Source Maps\n```javascript\n// postcss.config.js\nmodule.exports = {\n  map: process.env.NODE_ENV !== 'production'\n    ? { inline: false }\n    : false,\n  plugins: [\n    // ...plugins\n  ],\n};\n```\n\n### Verbose Output\n```bash\n# CLI with verbose output\npostcss src/main.css -o dist/main.css --verbose\n```\n\n### Check Plugin Order\nIf styles aren't working as expected:\n1. Check plugin order (import before others)\n2. Verify preset-env stage settings\n3. Check browserslist configuration\n4. Review cssnano options (may be over-optimizing)\n\n"
    },
    {
      "role": "user",
      "content": "```client/components/HeaderUserMenu.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HeaderUserMenu: React.FC = () => {\n  const { user, setUser } = useAuth()\n  const navigate = useNavigate()\n  const [open, setOpen] = useState(false)\n\n  const handleLogout = async () => {\n    try {\n      await fetch('/api/logout', { method: 'POST' })\n    } catch {\n      // ignore error, just clear client state\n    } finally {\n      setUser(null)\n      navigate('/login')\n    }\n  }\n\n  if (!user) {\n    return (\n      <button\n        type=\"button\"\n        className=\"header-go-login\"\n        onClick={() => navigate('/login')}\n      >\n        Login\n      </button>\n    )\n  }\n\n  return (\n    <div\n      className=\"header-user-menu\"\n      onMouseEnter={() => setOpen(true)}\n      onMouseLeave={() => setOpen(false)}\n    >\n      <button\n        type=\"button\"\n        className=\"header-username\"\n      >\n        {user.username}\n      </button>\n      {open && (\n        <div className=\"header-user-dropdown\">\n          <button\n            type=\"button\"\n            className=\"header-go-user-profile\"\n            onClick={() => navigate(`/profile/${encodeURIComponent(user.username)}`)}\n          >\n            Profile\n          </button>\n          <button\n            type=\"button\"\n            className=\"header-logout-btn\"\n            onClick={handleLogout}\n          >\n            Logout\n          </button>\n        </div>\n      )}\n    </div>\n  )\n}\nexport default HeaderUserMenu\n``````client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n  loading: boolean\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth')\n        if (!res.ok) {\n          setUser(null)\n          setLoading(false)\n          return\n        }\n        const data = await res.json()\n        if (data.username) {\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        } else {\n          setUser(null)\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser, loading }}>\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport './register.css'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HomePage: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  return (\n    <div className=\"home-page\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <p className=\"home-subtitle\">Discover amazing products at unbeatable prices.</p>\n      <button\n        className=\"home-go-products-link\"\n        onClick={() => navigate('/products')}\n      >\n        Browse Products\n      </button>\n    </div>\n  )\n}\n\nexport default HomePage\n``````client/pages/login.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst LoginPage: React.FC = () => {\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n  const { setUser } = useAuth()\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success) {\n        setError('Login Failed')\n        return\n      }\n\n      const meRes = await fetch('/api/auth')\n      const meData = await meRes.json()\n\n      if (!meRes.ok || !meData.username) {\n        setError('Login Failed')\n        return\n      }\n\n      setUser({\n        username: meData.username,\n        role: meData.role,\n        coin: meData.coin,\n      })\n\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    }\n  }\n\n  return (\n    <div className=\"login-page\">\n      <h1>💡 Please Login First</h1>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            placeholder=\"Enter your username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            placeholder=\"Enter your password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\">\n          Login\n        </button>\n      </form>\n      <button\n        type=\"button\"\n        className=\"register-link\"\n        onClick={() => navigate('/register')}\n      >\n        Don&apos;t have an account? Register\n      </button>\n    </div>\n  )\n}\n\nexport default LoginPage\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFoundPage: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"not-found\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you&apos;re looking for doesn&apos;t exist or may have been moved.\n      </p>\n      <button\n        className=\"not-found-go-to-home\"\n        onClick={() => navigate('/')}\n      >\n        Go Back to Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFoundPage\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetailPage: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          const found = (data.products || []).find(\n            (p: Product) => String(p.id) === String(product_id)\n          )\n          if (found) {\n            setProduct(found)\n          } else {\n            setError('Product Not Found')\n          }\n        } else {\n          setError('Product Not Found')\n        }\n      } catch (err) {\n        setError('Product Not Found')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading product...</div>\n  }\n\n  if (error) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">{error}</h1>\n      </div>\n    )\n  }\n\n  if (!product) {\n    return (\n      <div className=\"products-page\">\n        <h1 className=\"products-page-title\">Product Not Found</h1>\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Product Detail</h1>\n      <div className=\"product-detail-card product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image}\n          alt={product.name}\n        />\n        <div className=\"product-name\">{product.name}</div>\n        <div className=\"product-description\">{product.description}</div>\n        <div className=\"product-quantity\">{product.quantity}</div>\n        <div className=\"product-price\">${product.price}</div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetailPage\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductsPage: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        const data = await res.json()\n        if (data.success) {\n          setProducts(data.products || [])\n        } else {\n          setError('Failed to load products')\n        }\n      } catch (err) {\n        setError('Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div className=\"products-page\">Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"products-page\">{error}</div>\n  }\n\n  return (\n    <div className=\"products-page\">\n      <h1 className=\"products-page-title\">Our Products</h1>\n      <div className=\"product-list\">\n        {products.map((product) => (\n          <div\n            className=\"product-card\"\n            id={`product_card_${product.id}`}\n            key={product.id}\n            onClick={() => navigate(`/products/${product.id}`)}\n          >\n            <img\n              className=\"product-image\"\n              src={product.image}\n              alt={product.name}\n            />\n            <div className=\"product-name\">{product.name}</div>\n            <div className=\"product-description\">{product.description}</div>\n            <div className=\"product-quantity\">{product.quantity}</div>\n            <div className=\"product-price\">${product.price}</div>\n          </div>\n        ))}\n      </div>\n    </div>\n  )\n}\n\nexport default ProductsPage\n``````client/pages/profile.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate, useParams } from 'react-router'\nimport { useAuth } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  role: string\n  coin: number\n}\n\nconst ProfilePage: React.FC = () => {\n  const { username } = useParams<{ username: string }>()\n  const navigate = useNavigate()\n  const { user, loading, setUser } = useAuth()\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [error, setError] = useState<string | null>(null)\n  const [profileLoading, setProfileLoading] = useState<boolean>(true)\n  const [recharging, setRecharging] = useState(false)\n\n  useEffect(() => {\n    if (!username) {\n      setError('User not found')\n      setProfileLoading(false)\n      return\n    }\n  }, [username])\n\n  useEffect(() => {\n    if (loading) return\n\n    if (!user) {\n      navigate('/login')\n      return\n    }\n\n    if (user.role !== 'admin' && user.username !== username) {\n      navigate('/login')\n      return\n    }\n\n    const fetchProfile = async () => {\n      try {\n        const res = await fetch(`/api/users/${encodeURIComponent(username as string)}`)\n        const data = await res.json()\n\n        if (!res.ok || !data.success || !data.user) {\n          setError('User not found')\n          setProfileUser(null)\n        } else {\n          setProfileUser({\n            username: data.user.username,\n            role: data.user.role,\n            coin: data.user.coin,\n          })\n        }\n      } catch {\n        setError('User not found')\n        setProfileUser(null)\n      } finally {\n        setProfileLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [user, loading, username, navigate])\n\n  const handleRecharge = async () => {\n    if (!profileUser || !user || user.username !== profileUser.username) return\n    if (recharging) return\n\n    setRecharging(true)\n    try {\n      const res = await fetch(`/api/users/${encodeURIComponent(profileUser.username)}/recharge`, {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success || !data.user) {\n        return\n      }\n\n      setProfileUser({\n        username: data.user.username,\n        role: data.user.role,\n        coin: data.user.coin,\n      })\n\n      if (setUser) {\n        setUser((prev) => {\n          if (!prev) return prev\n          if (prev.username !== data.user.username) return prev\n          return {\n            ...prev,\n            coin: data.user.coin,\n          }\n        })\n      }\n    } catch {\n      // ignore recharge error\n    } finally {\n      setRecharging(false)\n    }\n  }\n\n  if (loading || profileLoading) {\n    return (\n      <div className=\"profile-page\">\n        <div className=\"profile-card\">\n          <div className=\"profile-loading\">Loading profile...</div>\n        </div>\n      </div>\n    )\n  }\n\n  if (error || !profileUser) {\n    return (\n      <div className=\"profile-page\">\n        <div className=\"profile-card\">\n          <h1 className=\"profile-username\">User not found</h1>\n        </div>\n      </div>\n    )\n  }\n\n  const isCurrentUser = !!user && user.username === profileUser.username\n\n  return (\n    <div className=\"profile-page\">\n      <div className=\"profile-card\">\n        <div className=\"profile-avatar\">\n          <span className=\"profile-avatar-icon\">\n            {profileUser.username.charAt(0).toUpperCase()}\n          </span>\n        </div>\n        <h1 className=\"profile-username\">{profileUser.username}</h1>\n        <div className=\"profile-role\">{profileUser.role === 'admin' ? 'Administrator' : 'User'}</div>\n        <div className=\"profile-coin\">\n          <span className=\"profile-coin-label\">Coins</span>\n          <span className=\"profile-coin-value\">{profileUser.coin}</span>\n        </div>\n        {isCurrentUser && (\n          <button\n            type=\"button\"\n            className=\"recharge-button\"\n            onClick={handleRecharge}\n            disabled={recharging}\n          >\n            {recharging ? 'Recharging...' : '+1000 Recharge'}\n          </button>\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default ProfilePage\n``````client/pages/register.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst RegisterPage: React.FC = () => {\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n  const { setUser } = useAuth()\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      const data = await res.json()\n\n      if (!res.ok || !data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        return\n      }\n\n      const meRes = await fetch('/api/auth')\n      const meData = await meRes.json()\n\n      if (!meRes.ok || !meData.username) {\n        setError('Username already exists')\n        return\n      }\n\n      setUser({\n        username: meData.username,\n        role: meData.role,\n        coin: meData.coin,\n      })\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    }\n  }\n\n  return (\n    <div className=\"register-page\">\n      <h1>Create Your Account</h1>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-username\">Username</label>\n          <input\n            id=\"register-username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            placeholder=\"Choose a username\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-password\">Password</label>\n          <input\n            id=\"register-password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            placeholder=\"Enter a password\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"confirm-password\">Confirm Password</label>\n          <input\n            id=\"confirm-password\"\n            className=\"confirm-password\"\n            type=\"password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n            placeholder=\"Re-enter your password\"\n            required\n          />\n        </div>\n        {error && <div className=\"error-message\">{error}</div>}\n        <button className=\"register-button\" type=\"submit\">\n          Register\n        </button>\n      </form>\n      <button\n        type=\"button\"\n        className=\"login-link\"\n        onClick={() => navigate('/login')}\n      >\n        Already have an account? Login\n      </button>\n    </div>\n  )\n}\n\nexport default RegisterPage\n``````client/register.css\n.register-page {\n  max-width: 460px;\n  margin: 48px auto 0;\n  padding: 32px 26px 28px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  text-align: left;\n}\n\n.register-page h1 {\n  text-align: center;\n  margin-bottom: 20px;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.register-field {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.register-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.register-page .username,\n.register-page .password,\n.register-page .confirm-password {\n  padding: 10px 12px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 0.95rem;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;\n  background-color: #f9fafb;\n}\n\n.register-page .username:focus,\n.register-page .password:focus,\n.register-page .confirm-password:focus {\n  border-color: #22c55e;\n  box-shadow: 0 0 0 1px rgba(34, 197, 94, 0.4);\n  background-color: #ffffff;\n}\n\n.error-message {\n  font-size: 0.9rem;\n  color: #dc2626;\n  background-color: #fef2f2;\n  border-radius: 10px;\n  padding: 8px 10px;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n  width: 100%;\n}\n\n.register-button:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.register-button:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.register-button:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n.login-link {\n  margin-top: 12px;\n  width: 100%;\n  border: none;\n  background: transparent;\n  color: #2563eb;\n  font-size: 0.9rem;\n  font-weight: 500;\n  cursor: pointer;\n  text-align: center;\n  text-decoration: underline;\n}\n\n.login-link:hover {\n  color: #1d4ed8;\n}\n\n.register-link {\n  margin-top: 12px;\n  width: 100%;\n  border: none;\n  background: transparent;\n  color: #16a34a;\n  font-size: 0.9rem;\n  font-weight: 500;\n  cursor: pointer;\n  text-align: center;\n  text-decoration: underline;\n}\n\n.register-link:hover {\n  color: #15803d;\n}\n\n@media (max-width: 640px) {\n  .register-page {\n    margin-top: 24px;\n    padding-inline: 18px;\n  }\n}\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);\n  color: #1f2933;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n/* Header */\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  padding: 0 24px;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 12px;\n  background: linear-gradient(90deg, #ff7e5f, #feb47b);\n  color: #ffffff;\n  font-weight: 700;\n  font-size: 1.25rem;\n  letter-spacing: 0.05em;\n  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);\n  z-index: 1000;\n  cursor: pointer;\n  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;\n}\n\n.site-header-left {\n  display: inline-flex;\n  align-items: center;\n  gap: 12px;\n}\n\n.site-header:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);\n  background: linear-gradient(90deg, #ff9966, #ff5e62);\n}\n\n.site-header-logo {\n  font-size: 1.5rem;\n}\n\n.site-header-title {\n  text-transform: uppercase;\n}\n\n/* Header User Menu */\n.header-go-login {\n  padding: 8px 18px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.9rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #fffbeb;\n  background: rgba(15, 23, 42, 0.25);\n  box-shadow:\n    0 6px 14px rgba(15, 23, 42, 0.4),\n    0 0 0 1px rgba(15, 23, 42, 0.35);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.header-go-login:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.55),\n    0 0 0 1px rgba(15, 23, 42, 0.45);\n  filter: brightness(1.05);\n  background: rgba(15, 23, 42, 0.35);\n}\n\n.header-go-login:active {\n  transform: translateY(0);\n  box-shadow:\n    0 6px 16px rgba(15, 23, 42, 0.45),\n    0 0 0 1px rgba(15, 23, 42, 0.45);\n}\n\n.header-go-login:focus-visible {\n  outline: 2px solid #fef3c7;\n  outline-offset: 2px;\n}\n\n.header-user-menu {\n  position: relative;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.header-username {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.9rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #111827;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 6px 16px rgba(15, 23, 42, 0.25),\n    0 0 0 1px rgba(254, 249, 195, 0.9);\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.25s ease,\n    filter 0.15s ease;\n}\n\n.header-username::after {\n  content: '▾';\n  font-size: 0.75rem;\n}\n\n.header-username:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.35),\n    0 0 0 1px rgba(254, 240, 138, 0.9);\n  filter: brightness(1.02);\n  background: #fefce8;\n}\n\n.header-username:focus-visible {\n  outline: 2px solid #fbbf24;\n  outline-offset: 2px;\n}\n\n.header-user-dropdown {\n  position: absolute;\n  top: calc(100% + 8px);\n  right: 0;\n  min-width: 160px;\n  padding: 8px;\n  border-radius: 14px;\n  background: rgba(255, 255, 255, 0.98);\n  box-shadow:\n    0 14px 30px rgba(15, 23, 42, 0.28),\n    0 0 0 1px rgba(148, 163, 184, 0.5);\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n  z-index: 1100;\n  backdrop-filter: blur(10px);\n}\n\n.header-user-dropdown button {\n  width: 100%;\n  border-radius: 10px;\n  border: none;\n  padding: 8px 10px;\n  font-size: 0.86rem;\n  font-weight: 500;\n  text-align: left;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  gap: 8px;\n  background: transparent;\n  transition:\n    background-color 0.15s ease,\n    color 0.15s ease,\n    transform 0.1s ease;\n}\n\n.header-go-user-profile {\n  color: #111827;\n}\n\n.header-go-user-profile:hover {\n  background-color: #eff6ff;\n  color: #1d4ed8;\n  transform: translateY(-1px);\n}\n\n.header-logout-btn {\n  color: #b91c1c;\n}\n\n.header-logout-btn:hover {\n  background-color: #fef2f2;\n  color: #991b1b;\n  transform: translateY(-1px);\n}\n\n/* Main */\n.site-main {\n  flex: 1 0 auto;\n  padding: 80px 24px 72px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n.site-main > * {\n  text-align: center;\n}\n\n/* Footer */\n.site-footer {\n  position: fixed;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  height: 56px;\n  padding: 0 16px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(15, 23, 42, 0.96);\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  border-top: 1px solid rgba(148, 163, 184, 0.4);\n  backdrop-filter: blur(10px);\n}\n\n/* Home & Login */\n.site-main h1 {\n  font-size: clamp(1.8rem, 2.6vw, 2.4rem);\n  margin-bottom: 16px;\n}\n\n.home-page {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 16px;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.home-greeting {\n  font-size: 1.4rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.home-go-products-link {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 10px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(22, 163, 74, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(22, 163, 74, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.home-go-products-link:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n/* Login Page */\n.login-page {\n  max-width: 420px;\n  margin: 40px auto 0;\n  padding: 32px 24px 28px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  text-align: left;\n}\n\n.login-page h1 {\n  text-align: center;\n  margin-bottom: 20px;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.username,\n.password {\n  padding: 10px 12px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 0.95rem;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;\n  background-color: #f9fafb;\n}\n\n.username:focus,\n.password:focus {\n  border-color: #6366f1;\n  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);\n  background-color: #ffffff;\n}\n\n.login-error {\n  font-size: 0.9rem;\n  color: #dc2626;\n  background-color: #fef2f2;\n  border-radius: 10px;\n  padding: 8px 10px;\n  border: 1px solid #fecaca;\n}\n\n.login-btn {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #4f46e5);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n  width: 100%;\n}\n\n.login-btn:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.login-btn:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.login-btn:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* 404 Page */\n.not-found {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  gap: 16px;\n  padding: 48px 16px;\n  border-radius: 18px;\n  background: rgba(255, 255, 255, 0.92);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.17),\n    0 0 0 1px rgba(148, 163, 184, 0.24);\n  max-width: 560px;\n  margin: 40px auto 0;\n  backdrop-filter: blur(14px);\n}\n\n.not-found h1 {\n  font-size: clamp(1.8rem, 3vw, 2.4rem);\n  font-weight: 750;\n  color: #111827;\n}\n\n.not-found-description {\n  font-size: 0.98rem;\n  color: #4b5563;\n  max-width: 420px;\n}\n\n/* Button */\n.not-found-go-to-home {\n  margin-top: 8px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #6366f1, #ec4899);\n  box-shadow:\n    0 10px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 14px 28px rgba(79, 70, 229, 0.32),\n    0 6px 10px rgba(15, 23, 42, 0.26);\n  filter: brightness(1.05);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow:\n    0 8px 20px rgba(79, 70, 229, 0.25),\n    0 2px 6px rgba(15, 23, 42, 0.18);\n}\n\n.not-found-go-to-home:focus-visible {\n  outline: 2px solid #6366f1;\n  outline-offset: 3px;\n}\n\n/* Products Page */\n.products-page {\n  display: flex;\n  flex-direction: column;\n  gap: 20px;\n}\n\n.products-page-title {\n  font-size: clamp(1.6rem, 2.3vw, 2.1rem);\n  font-weight: 700;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 20px;\n  margin-top: 8px;\n}\n\n.product-card {\n  position: relative;\n  border-radius: 18px;\n  padding: 14px 14px 16px;\n  background: rgba(255, 255, 255, 0.96);\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.25);\n  display: flex;\n  flex-direction: column;\n  align-items: stretch;\n  overflow: hidden;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(148, 163, 184, 0.35);\n  background: rgba(255, 255, 255, 0.99);\n}\n\n.product-image {\n  width: 100%;\n  height: 170px;\n  object-fit: cover;\n  border-radius: 14px;\n  margin-bottom: 12px;\n  background: #e5e7eb;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #111827;\n  margin-bottom: 6px;\n  text-align: left;\n}\n\n.product-price {\n  font-size: 0.98rem;\n  font-weight: 700;\n  color: #16a34a;\n  text-align: left;\n}\n\n.product-quantity {\n  font-size: 0.95rem;\n  font-weight: 500;\n  color: #4b5563;\n  margin-top: 4px;\n  text-align: left;\n}\n\n.product-description {\n  margin-top: 10px;\n  font-size: 0.95rem;\n  color: #374151;\n  text-align: left;\n  line-height: 1.5;\n}\n\n/* Product Detail Specific */\n.product-detail-card {\n  max-width: 520px;\n  margin: 0 auto;\n}\n\n/* Profile Page */\n.profile-page {\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.profile-card {\n  max-width: 420px;\n  width: 100%;\n  margin: 40px auto 0;\n  padding: 32px 26px 28px;\n  border-radius: 20px;\n  background: rgba(255, 255, 255, 0.98);\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.28);\n  text-align: center;\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.profile-avatar {\n  width: 80px;\n  height: 80px;\n  border-radius: 999px;\n  background: radial-gradient(circle at 30% 30%, #fee2e2, #fecaca, #f97316);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  margin: 0 auto 8px;\n  box-shadow: 0 14px 30px rgba(248, 113, 113, 0.4);\n}\n\n.profile-avatar-icon {\n  font-size: 2rem;\n  font-weight: 700;\n  color: #ffffff;\n}\n\n.profile-username {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n  margin-bottom: 4px;\n}\n\n.profile-role {\n  font-size: 0.95rem;\n  font-weight: 600;\n  color: #6b7280;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n}\n\n.profile-coin {\n  margin-top: 10px;\n  padding: 12px 18px;\n  border-radius: 16px;\n  background: linear-gradient(135deg, #22c55e0f, #16a34a1a);\n  border: 1px solid rgba(34, 197, 94, 0.4);\n  display: inline-flex;\n  align-items: baseline;\n  gap: 8px;\n  justify-content: center;\n  margin-inline: auto;\n}\n\n.profile-coin-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #15803d;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n}\n\n.profile-coin-value {\n  font-size: 1.4rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.profile-loading {\n  font-size: 1rem;\n  color: #4b5563;\n}\n\n.recharge-button {\n  margin-top: 16px;\n  padding: 10px 22px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  color: #ffffff;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  box-shadow:\n    0 12px 24px rgba(22, 163, 74, 0.28),\n    0 2px 6px rgba(15, 23, 42, 0.2);\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 6px;\n  transition:\n    transform 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.3s ease,\n    filter 0.15s ease,\n    opacity 0.15s ease;\n}\n\n.recharge-button::before {\n  content: '⚡';\n  font-size: 1rem;\n}\n\n.recharge-button:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 16px 30px rgba(22, 163, 74, 0.34),\n    0 6px 10px rgba(15, 23, 42, 0.24);\n  filter: brightness(1.05);\n}\n\n.recharge-button:active {\n  transform: translateY(0);\n  box-shadow:\n    0 10px 22px rgba(22, 163, 74, 0.28),\n    0 2px 6px rgba(15, 23, 42, 0.2);\n}\n\n.recharge-button:focus-visible {\n  outline: 2px solid #22c55e;\n  outline-offset: 3px;\n}\n\n.recharge-button:disabled {\n  cursor: not-allowed;\n  opacity: 0.7;\n  transform: none;\n  box-shadow:\n    0 8px 18px rgba(22, 163, 74, 0.22),\n    0 2px 4px rgba(15, 23, 42, 0.18);\n}\n\n/* Responsive */\n@media (max-width: 640px) {\n  .site-main {\n    padding-inline: 16px;\n  }\n\n  .site-header {\n    padding-inline: 16px;\n    font-size: 1.05rem;\n  }\n\n  .not-found {\n    margin-top: 24px;\n    padding: 32px 16px;\n  }\n\n  .login-page {\n    margin-top: 24px;\n    padding-inline: 18px;\n  }\n\n  .profile-card {\n    margin-top: 24px;\n    padding-inline: 20px;\n  }\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\nimport HeaderUserMenu from './components/HeaderUserMenu'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\">\n        <div\n          className=\"site-header-left\"\n          onClick={() => navigate('/')}\n        >\n          <span className=\"site-header-logo\">🛍️</span>\n          <span className=\"site-header-title\">WebBench Shopping Mart</span>\n        </div>\n        <HeaderUserMenu />\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        <span>Copyright: Web Bench</span>\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport React from 'react'\nimport { createBrowserRouter } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\nimport NotFoundPage from './pages/not-found'\nimport ProductsPage from './pages/products'\nimport ProductDetailPage from './pages/product-detail'\nimport RegisterPage from './pages/register'\nimport ProfilePage from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '/register',\n        element: <RegisterPage />,\n      },\n      {\n        path: '/products',\n        element: <ProductsPage />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetailPage />,\n      },\n      {\n        path: '/profile/:username',\n        element: <ProfilePage />,\n      },\n      {\n        path: '*',\n        element: <NotFoundPage />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\n\nif (!process.env.DB_HOST) {\n  throw new Error('DB_HOST environment variable is not set')\n}\n\nexport const db = new sqlite3.Database(process.env.DB_HOST, (err) => {\n  if (err) {\n    console.error('Failed to connect to SQLite database:', err)\n  } else {\n    console.log('Connected to SQLite database')\n  }\n})\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);\n``````plugins/auth.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\ninterface AuthRequestBody {\n  username: string\n  password: string\n}\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst TOKEN_COOKIE_KEY = 'TOKEN'\n\nconst authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  const secretKey = new TextEncoder().encode(SECRET)\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'\n      const params = [username]\n\n      db.get(sql, params, async (err, row) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (!row || row.password !== password) {\n          resolve(\n            reply\n              .status(401)\n              .send({ success: false, message: 'Invalid username or password' })\n          )\n          return\n        }\n\n        try {\n          const jwt = await new SignJWT({\n            username: row.username,\n            role: row.role,\n          })\n            .setProtectedHeader({ alg: 'HS256' })\n            .setExpirationTime('1h')\n            .sign(secretKey)\n\n          reply\n            .setCookie(TOKEN_COOKIE_KEY, jwt, {\n              httpOnly: true,\n              sameSite: 'lax',\n              path: '/',\n              maxAge: 60 * 60,\n            })\n            .send({ success: true })\n          resolve(undefined)\n        } catch (signError) {\n          fastify.log.error(signError)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to generate token' })\n          )\n        }\n      })\n    })\n  })\n\n  fastify.post<{ Body: AuthRequestBody }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      const checkSql = 'SELECT id FROM users WHERE username = ? LIMIT 1'\n      const checkParams = [username]\n\n      db.get(checkSql, checkParams, (checkErr, existing) => {\n        if (checkErr) {\n          fastify.log.error(checkErr)\n          reject(\n            reply\n              .status(500)\n              .send({ success: false, message: 'Failed to authenticate user' })\n          )\n          return\n        }\n\n        if (existing) {\n          resolve(\n            reply\n              .status(400)\n              .send({ success: false, message: 'Username already exists' })\n          )\n          return\n        }\n\n        const insertSql =\n          'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n        const insertParams = [username, password, 'user', 1000]\n\n        db.run(insertSql, insertParams, function (insertErr) {\n          if (insertErr) {\n            fastify.log.error(insertErr)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to authenticate user' })\n            )\n            return\n          }\n\n          const payload = {\n            username,\n            role: 'user',\n          }\n\n          ;(async () => {\n            try {\n              const jwt = await new SignJWT(payload)\n                .setProtectedHeader({ alg: 'HS256' })\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply\n                .setCookie(TOKEN_COOKIE_KEY, jwt, {\n                  httpOnly: true,\n                  sameSite: 'lax',\n                  path: '/',\n                  maxAge: 60 * 60,\n                })\n                .send({ success: true })\n              resolve(undefined)\n            } catch (err) {\n              fastify.log.error(err)\n              reject(\n                reply\n                  .status(500)\n                  .send({ success: false, message: 'Failed to generate token' })\n              )\n            }\n          })()\n        })\n      })\n    })\n  })\n\n  fastify.post('/api/logout', async (_request, reply) => {\n    reply\n      .clearCookie(TOKEN_COOKIE_KEY, {\n        httpOnly: true,\n        sameSite: 'lax',\n        path: '/',\n      })\n      .send({ success: true })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const sql =\n          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n        const params = [username]\n\n        db.get(sql, params, (err, row) => {\n          if (err) {\n            fastify.log.error(err)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to fetch user info' })\n            )\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply\n                .status(401)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          resolve(\n            reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin,\n            })\n          )\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n}\n\nexport default fp(authPlugin)\n``````plugins/product.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequestBody {\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const sql =\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      const params = [name, price, image, description, quantity]\n\n      db.run(sql, params, function (err) {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))\n          return\n        }\n\n        resolve(reply.send({ success: true, data: { id: this.lastID } }))\n      })\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      const sql = 'SELECT id, name, price, image, description, quantity FROM products'\n\n      db.all(sql, [], (err, rows) => {\n        if (err) {\n          fastify.log.error(err)\n          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))\n          return\n        }\n\n        resolve(\n          reply.send({\n            success: true,\n            products: rows.map((row: any) => ({\n              id: row.id,\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity,\n            })),\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````plugins/user.ts\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport { jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst TOKEN_COOKIE_KEY = 'TOKEN'\n\nconst userPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  const secretKey = new TextEncoder().encode(SECRET)\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const requesterUsername = payload.username as string | undefined\n      const requesterRole = payload.role as string | undefined\n\n      if (!requesterUsername || !requesterRole) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      const targetUsername = (request.params as any).username as string\n\n      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {\n        return reply.status(403).send({ success: false, message: 'Forbidden' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const sql =\n          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n        const params = [targetUsername]\n\n        db.get(sql, params, (err, row) => {\n          if (err) {\n            fastify.log.error(err)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to fetch user' })\n            )\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply\n                .status(404)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          resolve(\n            reply.send({\n              success: true,\n              user: {\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              },\n            })\n          )\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n\n  fastify.post('/api/users/:username/recharge', async (request, reply) => {\n    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Not authenticated' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const requesterUsername = payload.username as string | undefined\n      const requesterRole = payload.role as string | undefined\n\n      if (!requesterUsername || !requesterRole) {\n        return reply\n          .status(401)\n          .send({ success: false, message: 'Invalid token payload' })\n      }\n\n      const targetUsername = (request.params as any).username as string\n\n      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {\n        return reply.status(403).send({ success: false, message: 'Forbidden' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const updateSql =\n          'UPDATE users SET coin = coin + 1000 WHERE username = ?'\n        const updateParams = [targetUsername]\n\n        db.run(updateSql, updateParams, function (updateErr) {\n          if (updateErr) {\n            fastify.log.error(updateErr)\n            reject(\n              reply\n                .status(500)\n                .send({ success: false, message: 'Failed to recharge coin' })\n            )\n            return\n          }\n\n          if (this.changes === 0) {\n            resolve(\n              reply\n                .status(404)\n                .send({ success: false, message: 'User not found' })\n            )\n            return\n          }\n\n          const selectSql =\n            'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'\n          const selectParams = [targetUsername]\n\n          db.get(selectSql, selectParams, (selectErr, row) => {\n            if (selectErr) {\n              fastify.log.error(selectErr)\n              reject(\n                reply\n                  .status(500)\n                  .send({ success: false, message: 'Failed to fetch user' })\n              )\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply\n                  .status(404)\n                  .send({ success: false, message: 'User not found' })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                success: true,\n                user: {\n                  username: row.username,\n                  role: row.role,\n                  coin: row.coin,\n                },\n              })\n            )\n          })\n        })\n      })\n    } catch (err) {\n      fastify.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Invalid token' })\n    }\n  })\n}\n\nexport default fp(userPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add Recharge Button (.recharge-button) in Profile page\n2) Button is only visible when the user of the profile is current user\n3) When Recharge Button clicked, recharge 1000 coin\n4) Create CSS to beautify UI\n5) DO NOT use a third-party UI library\n \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  client/components/HeaderUserMenu.tsx,client/context/auth.tsx,client/index.tsx,client/pages/home.tsx,client/pages/login.tsx,client/pages/not-found.tsx,client/pages/product-detail.tsx,client/pages/products.tsx,client/pages/profile.tsx,client/pages/register.tsx,client/register.css,client/root.css,client/root.tsx,client/routes.tsx,index.ts,libs/db.ts,libs/setup.sql,plugins/auth.ts,plugins/product.ts,plugins/user.ts,readme.md for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/fastify-react@0.0.1 test\n> npx @web-bench/test-util 12\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec \nRunning 48 tests using 9 workers\n  1) [chromium] › test/task-12.spec.js:42:1 › Recharge one time adds 1000 coins ────────────────────\n    Error: expect(locator).toContainText(expected) failed\n    Locator: locator('.profile-coin')\n    Expected substring: \"2000\"\n    Received string:    \"Coins1000\"\n    Timeout: 10000ms\n    Call log:\n      - Expect \"toContainText\" with timeout 10000ms\n      - waiting for locator('.profile-coin')\n        14 × locator resolved to <div class=\"profile-coin\">…</div>\n           - unexpected value \"Coins1000\"\n      51 |\n      52 |   // Coin in Frontend increased by 1000\n    > 53 |   await expect(page.locator('.profile-coin')).toContainText('2000')\n         |                                               ^\n      54 |\n      55 |   // Coin in Database increased by 1000\n      56 |   const userInfo = await pageGetCurrentUserInfo(page)\n        at ./task-12.spec.js:53:47\n    Error Context: test-results/task-12-Recharge-one-time-adds-1000-coins-chromium/error-context.md\n  2) [chromium] › test/task-12.spec.js:60:1 › Parallel Recharge for 10 times ───────────────────────\n    Error: expect(locator).toContainText(expected) failed\n    Locator: locator('.profile-coin')\n    Expected substring: \"11000\"\n    Received string:    \"Coins1000\"\n    Timeout: 10000ms\n    Call log:\n      - Expect \"toContainText\" with timeout 10000ms\n      - waiting for locator('.profile-coin')\n        14 × locator resolved to <div class=\"profile-coin\">…</div>\n           - unexpected value \"Coins1000\"\n      78 |   await page.waitForTimeout(2000)\n      79 |   await page.reload()\n    > 80 |   await expect(page.locator('.profile-coin')).toContainText('11000')\n         |                                               ^\n      81 |\n      82 |   // Coin in Database increased by 1000 * 100\n      83 |   const userInfo = await pageGetCurrentUserInfo(page)\n        at ./task-12.spec.js:80:47\n    Error Context: test-results/task-12-Parallel-Recharge-for-10-times-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-12.spec.js:42:1 › Recharge one time adds 1000 coins ─────────────────────\n    [chromium] › test/task-12.spec.js:60:1 › Parallel Recharge for 10 times ────────────────────────\n  46 passed (15.1s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
/client/components/HeaderUserMenu.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const HeaderUserMenu: React.FC = () => {
  const { user, setUser } = useAuth()
  const navigate = useNavigate()
  const [open, setOpen] = useState(false)

  const handleLogout = async () => {
    try {
      await fetch('/api/logout', { method: 'POST' })
    } catch {
      // ignore error, just clear client state
    } finally {
      setUser(null)
      navigate('/login')
    }
  }

  if (!user) {
    return (
      <button
        type="button"
        className="header-go-login"
        onClick={() => navigate('/login')}
      >
        Login
      </button>
    )
  }

  return (
    <div
      className="header-user-menu"
      onMouseEnter={() => setOpen(true)}
      onMouseLeave={() => setOpen(false)}
    >
      <button
        type="button"
        className="header-username"
      >
        {user.username}
      </button>
      {open && (
        <div className="header-user-dropdown">
          <button
            type="button"
            className="header-go-user-profile"
            onClick={() => navigate(`/profile/${encodeURIComponent(user.username)}`)}
          >
            Profile
          </button>
          <button
            type="button"
            className="header-logout-btn"
            onClick={handleLogout}
          >
            Logout
          </button>
        </div>
      )}
    </div>
  )
}
export default HeaderUserMenu
```
```typescript
/client/context/auth.tsx
import React, { createContext, useContext, useEffect, useState } from 'react'

export interface AuthUser {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: AuthUser | null
  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>
  loading: boolean
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined)

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<AuthUser | null>(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    const fetchMe = async () => {
      try {
        const res = await fetch('/api/auth')
        if (!res.ok) {
          setUser(null)
          setLoading(false)
          return
        }
        const data = await res.json()
        if (data.username) {
          setUser({
            username: data.username,
            role: data.role,
            coin: data.coin,
          })
        } else {
          setUser(null)
        }
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }

    fetchMe()
  }, [])

  return (
    <AuthContext.Provider value={{ user, setUser, loading }}>
      {children}
    </AuthContext.Provider>
  )
}

export const useAuth = (): AuthContextValue => {
  const ctx = useContext(AuthContext)
  if (!ctx) {
    throw new Error('useAuth must be used within an AuthProvider')
  }
  return ctx
}
```
```typescript
/client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'
import './register.css'
import { AuthProvider } from './context/auth'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <AuthProvider>
    <RouterProvider router={router} />
  </AuthProvider>
)
```
```typescript
/client/pages/home.tsx
import React from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const HomePage: React.FC = () => {
  const navigate = useNavigate()
  const { user } = useAuth()

  return (
    <div className="home-page">
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      {user && (
        <h1 className="home-greeting">Hello {user.username}!</h1>
      )}
      <p className="home-subtitle">Discover amazing products at unbeatable prices.</p>
      <button
        className="home-go-products-link"
        onClick={() => navigate('/products')}
      >
        Browse Products
      </button>
    </div>
  )
}

export default HomePage
```
```typescript
/client/pages/login.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const LoginPage: React.FC = () => {
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()
  const { setUser } = useAuth()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    try {
      const res = await fetch('/api/auth', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })

      const data = await res.json()

      if (!res.ok || !data.success) {
        setError('Login Failed')
        return
      }

      const meRes = await fetch('/api/auth')
      const meData = await meRes.json()

      if (!meRes.ok || !meData.username) {
        setError('Login Failed')
        return
      }

      setUser({
        username: meData.username,
        role: meData.role,
        coin: meData.coin,
      })

      navigate('/')
    } catch {
      setError('Login Failed')
    }
  }

  return (
    <div className="login-page">
      <h1>💡 Please Login First</h1>
      <form className="login-form" onSubmit={handleSubmit}>
        <div className="login-field">
          <label htmlFor="username">Username</label>
          <input
            id="username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            placeholder="Enter your username"
            required
          />
        </div>
        <div className="login-field">
          <label htmlFor="password">Password</label>
          <input
            id="password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="Enter your password"
            required
          />
        </div>
        {error && <div className="login-error">{error}</div>}
        <button className="login-btn" type="submit">
          Login
        </button>
      </form>
      <button
        type="button"
        className="register-link"
        onClick={() => navigate('/register')}
      >
        Don&apos;t have an account? Register
      </button>
    </div>
  )
}

export default LoginPage
```
```typescript
/client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFoundPage: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="not-found">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you&apos;re looking for doesn&apos;t exist or may have been moved.
      </p>
      <button
        className="not-found-go-to-home"
        onClick={() => navigate('/')}
      >
        Go Back to Home
      </button>
    </div>
  )
}

export default NotFoundPage
```
```typescript
/client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductDetailPage: React.FC = () => {
  const { product_id } = useParams<{ product_id: string }>()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      try {
        const res = await fetch('/api/products')
        const data = await res.json()
        if (data.success) {
          const found = (data.products || []).find(
            (p: Product) => String(p.id) === String(product_id)
          )
          if (found) {
            setProduct(found)
          } else {
            setError('Product Not Found')
          }
        } else {
          setError('Product Not Found')
        }
      } catch (err) {
        setError('Product Not Found')
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  if (loading) {
    return <div className="products-page">Loading product...</div>
  }

  if (error) {
    return (
      <div className="products-page">
        <h1 className="products-page-title">{error}</h1>
      </div>
    )
  }

  if (!product) {
    return (
      <div className="products-page">
        <h1 className="products-page-title">Product Not Found</h1>
      </div>
    )
  }

  return (
    <div className="products-page">
      <h1 className="products-page-title">Product Detail</h1>
      <div className="product-detail-card product-card">
        <img
          className="product-image"
          src={product.image}
          alt={product.name}
        />
        <div className="product-name">{product.name}</div>
        <div className="product-description">{product.description}</div>
        <div className="product-quantity">{product.quantity}</div>
        <div className="product-price">${product.price}</div>
      </div>
    </div>
  )
}

export default ProductDetailPage
```
```typescript
/client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductsPage: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        const data = await res.json()
        if (data.success) {
          setProducts(data.products || [])
        } else {
          setError('Failed to load products')
        }
      } catch (err) {
        setError('Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  if (loading) {
    return <div className="products-page">Loading products...</div>
  }

  if (error) {
    return <div className="products-page">{error}</div>
  }

  return (
    <div className="products-page">
      <h1 className="products-page-title">Our Products</h1>
      <div className="product-list">
        {products.map((product) => (
          <div
            className="product-card"
            id={`product_card_${product.id}`}
            key={product.id}
            onClick={() => navigate(`/products/${product.id}`)}
          >
            <img
              className="product-image"
              src={product.image}
              alt={product.name}
            />
            <div className="product-name">{product.name}</div>
            <div className="product-description">{product.description}</div>
            <div className="product-quantity">{product.quantity}</div>
            <div className="product-price">${product.price}</div>
          </div>
        ))}
      </div>
    </div>
  )
}

export default ProductsPage
```
```typescript
/client/pages/profile.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { useAuth } from '../context/auth'

interface ProfileUser {
  username: string
  role: string
  coin: number
}

const ProfilePage: React.FC = () => {
  const { username } = useParams<{ username: string }>()
  const navigate = useNavigate()
  const { user, loading, setUser } = useAuth()
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [profileLoading, setProfileLoading] = useState<boolean>(true)
  const [recharging, setRecharging] = useState(false)

  useEffect(() => {
    if (!username) {
      setError('User not found')
      setProfileLoading(false)
      return
    }
  }, [username])

  useEffect(() => {
    if (loading) return

    if (!user) {
      navigate('/login')
      return
    }

    if (user.role !== 'admin' && user.username !== username) {
      navigate('/login')
      return
    }

    const fetchProfile = async () => {
      try {
        const res = await fetch(`/api/users/${encodeURIComponent(username as string)}`)
        const data = await res.json()

        if (!res.ok || !data.success || !data.user) {
          setError('User not found')
          setProfileUser(null)
        } else {
          setProfileUser({
            username: data.user.username,
            role: data.user.role,
            coin: data.user.coin,
          })
        }
      } catch {
        setError('User not found')
        setProfileUser(null)
      } finally {
        setProfileLoading(false)
      }
    }

    fetchProfile()
  }, [user, loading, username, navigate])

  const handleRecharge = async () => {
    if (!profileUser || !user || user.username !== profileUser.username) return
    if (recharging) return

    setRecharging(true)
    try {
      const res = await fetch(`/api/users/${encodeURIComponent(profileUser.username)}/recharge`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
      })

      const data = await res.json()

      if (!res.ok || !data.success || !data.user) {
        return
      }

      setProfileUser({
        username: data.user.username,
        role: data.user.role,
        coin: data.user.coin,
      })

      if (setUser) {
        setUser((prev) => {
          if (!prev) return prev
          if (prev.username !== data.user.username) return prev
          return {
            ...prev,
            coin: data.user.coin,
          }
        })
      }
    } catch {
      // ignore recharge error
    } finally {
      setRecharging(false)
    }
  }

  if (loading || profileLoading) {
    return (
      <div className="profile-page">
        <div className="profile-card">
          <div className="profile-loading">Loading profile...</div>
        </div>
      </div>
    )
  }

  if (error || !profileUser) {
    return (
      <div className="profile-page">
        <div className="profile-card">
          <h1 className="profile-username">User not found</h1>
        </div>
      </div>
    )
  }

  const isCurrentUser = !!user && user.username === profileUser.username

  return (
    <div className="profile-page">
      <div className="profile-card">
        <div className="profile-avatar">
          <span className="profile-avatar-icon">
            {profileUser.username.charAt(0).toUpperCase()}
          </span>
        </div>
        <h1 className="profile-username">{profileUser.username}</h1>
        <div className="profile-role">{profileUser.role === 'admin' ? 'Administrator' : 'User'}</div>
        <div className="profile-coin">
          <span className="profile-coin-label">Coins</span>
          <span className="profile-coin-value">{profileUser.coin}</span>
        </div>
        {isCurrentUser && (
          <button
            type="button"
            className="recharge-button"
            onClick={handleRecharge}
            disabled={recharging}
          >
            {recharging ? 'Recharging...' : '+1000 Recharge'}
          </button>
        )}
      </div>
    </div>
  )
}

export default ProfilePage
```
```typescript
/client/pages/register.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const RegisterPage: React.FC = () => {
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()
  const { setUser } = useAuth()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    if (password !== confirmPassword) {
      setError('Passwords must match')
      return
    }

    try {
      const res = await fetch('/api/register', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })

      const data = await res.json()

      if (!res.ok || !data.success) {
        if (data.message === 'Username already exists') {
          setError('Username already exists')
        } else {
          setError('Username already exists')
        }
        return
      }

      const meRes = await fetch('/api/auth')
      const meData = await meRes.json()

      if (!meRes.ok || !meData.username) {
        setError('Username already exists')
        return
      }

      setUser({
        username: meData.username,
        role: meData.role,
        coin: meData.coin,
      })

      navigate('/')
    } catch {
      setError('Username already exists')
    }
  }

  return (
    <div className="register-page">
      <h1>Create Your Account</h1>
      <form className="register-form" onSubmit={handleSubmit}>
        <div className="register-field">
          <label htmlFor="register-username">Username</label>
          <input
            id="register-username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            placeholder="Choose a username"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="register-password">Password</label>
          <input
            id="register-password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            placeholder="Enter a password"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="confirm-password">Confirm Password</label>
          <input
            id="confirm-password"
            className="confirm-password"
            type="password"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
            placeholder="Re-enter your password"
            required
          />
        </div>
        {error && <div className="error-message">{error}</div>}
        <button className="register-button" type="submit">
          Register
        </button>
      </form>
      <button
        type="button"
        className="login-link"
        onClick={() => navigate('/login')}
      >
        Already have an account? Login
      </button>
    </div>
  )
}

export default RegisterPage
```
```css
/client/register.css
.register-page {
  max-width: 460px;
  margin: 48px auto 0;
  padding: 32px 26px 28px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  text-align: left;
}

.register-page h1 {
  text-align: center;
  margin-bottom: 20px;
  font-size: 1.5rem;
  font-weight: 700;
  color: #111827;
}

.register-form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.register-field {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.register-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.register-page .username,
.register-page .password,
.register-page .confirm-password {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 0.95rem;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
  background-color: #f9fafb;
}

.register-page .username:focus,
.register-page .password:focus,
.register-page .confirm-password:focus {
  border-color: #22c55e;
  box-shadow: 0 0 0 1px rgba(34, 197, 94, 0.4);
  background-color: #ffffff;
}

.error-message {
  font-size: 0.9rem;
  color: #dc2626;
  background-color: #fef2f2;
  border-radius: 10px;
  padding: 8px 10px;
  border: 1px solid #fecaca;
}

.register-button {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
  width: 100%;
}

.register-button:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.register-button:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.register-button:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

.login-link {
  margin-top: 12px;
  width: 100%;
  border: none;
  background: transparent;
  color: #2563eb;
  font-size: 0.9rem;
  font-weight: 500;
  cursor: pointer;
  text-align: center;
  text-decoration: underline;
}

.login-link:hover {
  color: #1d4ed8;
}

.register-link {
  margin-top: 12px;
  width: 100%;
  border: none;
  background: transparent;
  color: #16a34a;
  font-size: 0.9rem;
  font-weight: 500;
  cursor: pointer;
  text-align: center;
  text-decoration: underline;
}

.register-link:hover {
  color: #15803d;
}

@media (max-width: 640px) {
  .register-page {
    margin-top: 24px;
    padding-inline: 18px;
  }
}
```
```css
/client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #fdfbfb 0%, #ebedee 100%);
  color: #1f2933;
}

.app-root {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header */
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  background: linear-gradient(90deg, #ff7e5f, #feb47b);
  color: #ffffff;
  font-weight: 700;
  font-size: 1.25rem;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  cursor: pointer;
  transition: transform 0.15s ease, box-shadow 0.15s ease, background 0.3s ease;
}

.site-header-left {
  display: inline-flex;
  align-items: center;
  gap: 12px;
}

.site-header:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.18);
  background: linear-gradient(90deg, #ff9966, #ff5e62);
}

.site-header-logo {
  font-size: 1.5rem;
}

.site-header-title {
  text-transform: uppercase;
}

/* Header User Menu */
.header-go-login {
  padding: 8px 18px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.9rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #fffbeb;
  background: rgba(15, 23, 42, 0.25);
  box-shadow:
    0 6px 14px rgba(15, 23, 42, 0.4),
    0 0 0 1px rgba(15, 23, 42, 0.35);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.header-go-login:hover {
  transform: translateY(-1px);
  box-shadow:
    0 10px 22px rgba(15, 23, 42, 0.55),
    0 0 0 1px rgba(15, 23, 42, 0.45);
  filter: brightness(1.05);
  background: rgba(15, 23, 42, 0.35);
}

.header-go-login:active {
  transform: translateY(0);
  box-shadow:
    0 6px 16px rgba(15, 23, 42, 0.45),
    0 0 0 1px rgba(15, 23, 42, 0.45);
}

.header-go-login:focus-visible {
  outline: 2px solid #fef3c7;
  outline-offset: 2px;
}

.header-user-menu {
  position: relative;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

.header-username {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.9rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #111827;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 6px 16px rgba(15, 23, 42, 0.25),
    0 0 0 1px rgba(254, 249, 195, 0.9);
  display: inline-flex;
  align-items: center;
  gap: 8px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.25s ease,
    filter 0.15s ease;
}

.header-username::after {
  content: '▾';
  font-size: 0.75rem;
}

.header-username:hover {
  transform: translateY(-1px);
  box-shadow:
    0 10px 22px rgba(15, 23, 42, 0.35),
    0 0 0 1px rgba(254, 240, 138, 0.9);
  filter: brightness(1.02);
  background: #fefce8;
}

.header-username:focus-visible {
  outline: 2px solid #fbbf24;
  outline-offset: 2px;
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 8px);
  right: 0;
  min-width: 160px;
  padding: 8px;
  border-radius: 14px;
  background: rgba(255, 255, 255, 0.98);
  box-shadow:
    0 14px 30px rgba(15, 23, 42, 0.28),
    0 0 0 1px rgba(148, 163, 184, 0.5);
  display: flex;
  flex-direction: column;
  gap: 6px;
  z-index: 1100;
  backdrop-filter: blur(10px);
}

.header-user-dropdown button {
  width: 100%;
  border-radius: 10px;
  border: none;
  padding: 8px 10px;
  font-size: 0.86rem;
  font-weight: 500;
  text-align: left;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 8px;
  background: transparent;
  transition:
    background-color 0.15s ease,
    color 0.15s ease,
    transform 0.1s ease;
}

.header-go-user-profile {
  color: #111827;
}

.header-go-user-profile:hover {
  background-color: #eff6ff;
  color: #1d4ed8;
  transform: translateY(-1px);
}

.header-logout-btn {
  color: #b91c1c;
}

.header-logout-btn:hover {
  background-color: #fef2f2;
  color: #991b1b;
  transform: translateY(-1px);
}

/* Main */
.site-main {
  flex: 1 0 auto;
  padding: 80px 24px 72px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

.site-main > * {
  text-align: center;
}

/* Footer */
.site-footer {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 56px;
  padding: 0 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(15, 23, 42, 0.96);
  color: #e5e7eb;
  font-size: 0.9rem;
  border-top: 1px solid rgba(148, 163, 184, 0.4);
  backdrop-filter: blur(10px);
}

/* Home & Login */
.site-main h1 {
  font-size: clamp(1.8rem, 2.6vw, 2.4rem);
  margin-bottom: 16px;
}

.home-page {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
}

.home-greeting {
  font-size: 1.4rem;
  font-weight: 700;
  color: #16a34a;
}

.home-go-products-link {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 10px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(22, 163, 74, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(22, 163, 74, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.home-go-products-link:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

/* Login Page */
.login-page {
  max-width: 420px;
  margin: 40px auto 0;
  padding: 32px 24px 28px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  text-align: left;
}

.login-page h1 {
  text-align: center;
  margin-bottom: 20px;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.username,
.password {
  padding: 10px 12px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 0.95rem;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
  background-color: #f9fafb;
}

.username:focus,
.password:focus {
  border-color: #6366f1;
  box-shadow: 0 0 0 1px rgba(99, 102, 241, 0.4);
  background-color: #ffffff;
}

.login-error {
  font-size: 0.9rem;
  color: #dc2626;
  background-color: #fef2f2;
  border-radius: 10px;
  padding: 8px 10px;
  border: 1px solid #fecaca;
}

.login-btn {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #4f46e5);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
  width: 100%;
}

.login-btn:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.login-btn:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.login-btn:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* 404 Page */
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 48px 16px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.17),
    0 0 0 1px rgba(148, 163, 184, 0.24);
  max-width: 560px;
  margin: 40px auto 0;
  backdrop-filter: blur(14px);
}

.not-found h1 {
  font-size: clamp(1.8rem, 3vw, 2.4rem);
  font-weight: 750;
  color: #111827;
}

.not-found-description {
  font-size: 0.98rem;
  color: #4b5563;
  max-width: 420px;
}

/* Button */
.not-found-go-to-home {
  margin-top: 8px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #6366f1, #ec4899);
  box-shadow:
    0 10px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow:
    0 14px 28px rgba(79, 70, 229, 0.32),
    0 6px 10px rgba(15, 23, 42, 0.26);
  filter: brightness(1.05);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow:
    0 8px 20px rgba(79, 70, 229, 0.25),
    0 2px 6px rgba(15, 23, 42, 0.18);
}

.not-found-go-to-home:focus-visible {
  outline: 2px solid #6366f1;
  outline-offset: 3px;
}

/* Products Page */
.products-page {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.products-page-title {
  font-size: clamp(1.6rem, 2.3vw, 2.1rem);
  font-weight: 700;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 20px;
  margin-top: 8px;
}

.product-card {
  position: relative;
  border-radius: 18px;
  padding: 14px 14px 16px;
  background: rgba(255, 255, 255, 0.96);
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.25);
  display: flex;
  flex-direction: column;
  align-items: stretch;
  overflow: hidden;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(148, 163, 184, 0.35);
  background: rgba(255, 255, 255, 0.99);
}

.product-image {
  width: 100%;
  height: 170px;
  object-fit: cover;
  border-radius: 14px;
  margin-bottom: 12px;
  background: #e5e7eb;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #111827;
  margin-bottom: 6px;
  text-align: left;
}

.product-price {
  font-size: 0.98rem;
  font-weight: 700;
  color: #16a34a;
  text-align: left;
}

.product-quantity {
  font-size: 0.95rem;
  font-weight: 500;
  color: #4b5563;
  margin-top: 4px;
  text-align: left;
}

.product-description {
  margin-top: 10px;
  font-size: 0.95rem;
  color: #374151;
  text-align: left;
  line-height: 1.5;
}

/* Product Detail Specific */
.product-detail-card {
  max-width: 520px;
  margin: 0 auto;
}

/* Profile Page */
.profile-page {
  display: flex;
  justify-content: center;
  align-items: center;
}

.profile-card {
  max-width: 420px;
  width: 100%;
  margin: 40px auto 0;
  padding: 32px 26px 28px;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.98);
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.28);
  text-align: center;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.profile-avatar {
  width: 80px;
  height: 80px;
  border-radius: 999px;
  background: radial-gradient(circle at 30% 30%, #fee2e2, #fecaca, #f97316);
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 8px;
  box-shadow: 0 14px 30px rgba(248, 113, 113, 0.4);
}

.profile-avatar-icon {
  font-size: 2rem;
  font-weight: 700;
  color: #ffffff;
}

.profile-username {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
  margin-bottom: 4px;
}

.profile-role {
  font-size: 0.95rem;
  font-weight: 600;
  color: #6b7280;
  text-transform: uppercase;
  letter-spacing: 0.08em;
}

.profile-coin {
  margin-top: 10px;
  padding: 12px 18px;
  border-radius: 16px;
  background: linear-gradient(135deg, #22c55e0f, #16a34a1a);
  border: 1px solid rgba(34, 197, 94, 0.4);
  display: inline-flex;
  align-items: baseline;
  gap: 8px;
  justify-content: center;
  margin-inline: auto;
}

.profile-coin-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #15803d;
  text-transform: uppercase;
  letter-spacing: 0.08em;
}

.profile-coin-value {
  font-size: 1.4rem;
  font-weight: 700;
  color: #16a34a;
}

.profile-loading {
  font-size: 1rem;
  color: #4b5563;
}

.recharge-button {
  margin-top: 16px;
  padding: 10px 22px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  color: #ffffff;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  box-shadow:
    0 12px 24px rgba(22, 163, 74, 0.28),
    0 2px 6px rgba(15, 23, 42, 0.2);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  transition:
    transform 0.15s ease,
    box-shadow 0.15s ease,
    background 0.3s ease,
    filter 0.15s ease,
    opacity 0.15s ease;
}

.recharge-button::before {
  content: '⚡';
  font-size: 1rem;
}

.recharge-button:hover {
  transform: translateY(-1px);
  box-shadow:
    0 16px 30px rgba(22, 163, 74, 0.34),
    0 6px 10px rgba(15, 23, 42, 0.24);
  filter: brightness(1.05);
}

.recharge-button:active {
  transform: translateY(0);
  box-shadow:
    0 10px 22px rgba(22, 163, 74, 0.28),
    0 2px 6px rgba(15, 23, 42, 0.2);
}

.recharge-button:focus-visible {
  outline: 2px solid #22c55e;
  outline-offset: 3px;
}

.recharge-button:disabled {
  cursor: not-allowed;
  opacity: 0.7;
  transform: none;
  box-shadow:
    0 8px 18px rgba(22, 163, 74, 0.22),
    0 2px 4px rgba(15, 23, 42, 0.18);
}

/* Responsive */
@media (max-width: 640px) {
  .site-main {
    padding-inline: 16px;
  }

  .site-header {
    padding-inline: 16px;
    font-size: 1.05rem;
  }

  .not-found {
    margin-top: 24px;
    padding: 32px 16px;
  }

  .login-page {
    margin-top: 24px;
    padding-inline: 18px;
  }

  .profile-card {
    margin-top: 24px;
    padding-inline: 20px;
  }
}
```
```typescript
/client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'
import HeaderUserMenu from './components/HeaderUserMenu'

const RootLayout: React.FC = () => {
  const navigate = useNavigate()

  return (
    <div className="app-root">
      <header className="site-header">
        <div
          className="site-header-left"
          onClick={() => navigate('/')}
        >
          <span className="site-header-logo">🛍️</span>
          <span className="site-header-title">WebBench Shopping Mart</span>
        </div>
        <HeaderUserMenu />
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        <span>Copyright: Web Bench</span>
      </footer>
    </div>
  )
}

export default RootLayout
```
```typescript
/client/routes.tsx
import React from 'react'
import { createBrowserRouter } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'
import NotFoundPage from './pages/not-found'
import ProductsPage from './pages/products'
import ProductDetailPage from './pages/product-detail'
import RegisterPage from './pages/register'
import ProfilePage from './pages/profile'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '/register',
        element: <RegisterPage />,
      },
      {
        path: '/products',
        element: <ProductsPage />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetailPage />,
      },
      {
        path: '/profile/:username',
        element: <ProfilePage />,
      },
      {
        path: '*',
        element: <NotFoundPage />,
      },
    ],
  },
])
```
```typescript
/index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
})

const start = async () => {
  try {
    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })
    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```
```typescript
/libs/db.ts
import sqlite3 from 'sqlite3'

if (!process.env.DB_HOST) {
  throw new Error('DB_HOST environment variable is not set')
}

export const db = new sqlite3.Database(process.env.DB_HOST, (err) => {
  if (err) {
    console.error('Failed to connect to SQLite database:', err)
  } else {
    console.log('Connected to SQLite database')
  }
})
```
```sql
/libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT NOT NULL,
  description TEXT NOT NULL,
  quantity INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  role TEXT NOT NULL,
  coin INTEGER NOT NULL
);

INSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES
  (1, 'admin', '123456', 'admin', 0),
  (2, 'user', '123456', 'user', 1000);
```
```typescript
/plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

interface AuthRequestBody {
  username: string
  password: string
}

const SECRET = 'WEBBENCH-SECRET'
const TOKEN_COOKIE_KEY = 'TOKEN'

const authPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  const secretKey = new TextEncoder().encode(SECRET)

  fastify.post<{ Body: AuthRequestBody }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      const sql =
        'SELECT username, password, role, coin FROM users WHERE username = ? LIMIT 1'
      const params = [username]

      db.get(sql, params, async (err, row) => {
        if (err) {
          fastify.log.error(err)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to authenticate user' })
          )
          return
        }

        if (!row || row.password !== password) {
          resolve(
            reply
              .status(401)
              .send({ success: false, message: 'Invalid username or password' })
          )
          return
        }

        try {
          const jwt = await new SignJWT({
            username: row.username,
            role: row.role,
          })
            .setProtectedHeader({ alg: 'HS256' })
            .setExpirationTime('1h')
            .sign(secretKey)

          reply
            .setCookie(TOKEN_COOKIE_KEY, jwt, {
              httpOnly: true,
              sameSite: 'lax',
              path: '/',
              maxAge: 60 * 60,
            })
            .send({ success: true })
          resolve(undefined)
        } catch (signError) {
          fastify.log.error(signError)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to generate token' })
          )
        }
      })
    })
  })

  fastify.post<{ Body: AuthRequestBody }>('/api/register', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      const checkSql = 'SELECT id FROM users WHERE username = ? LIMIT 1'
      const checkParams = [username]

      db.get(checkSql, checkParams, (checkErr, existing) => {
        if (checkErr) {
          fastify.log.error(checkErr)
          reject(
            reply
              .status(500)
              .send({ success: false, message: 'Failed to authenticate user' })
          )
          return
        }

        if (existing) {
          resolve(
            reply
              .status(400)
              .send({ success: false, message: 'Username already exists' })
          )
          return
        }

        const insertSql =
          'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
        const insertParams = [username, password, 'user', 1000]

        db.run(insertSql, insertParams, function (insertErr) {
          if (insertErr) {
            fastify.log.error(insertErr)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to authenticate user' })
            )
            return
          }

          const payload = {
            username,
            role: 'user',
          }

          ;(async () => {
            try {
              const jwt = await new SignJWT(payload)
                .setProtectedHeader({ alg: 'HS256' })
                .setExpirationTime('1h')
                .sign(secretKey)

              reply
                .setCookie(TOKEN_COOKIE_KEY, jwt, {
                  httpOnly: true,
                  sameSite: 'lax',
                  path: '/',
                  maxAge: 60 * 60,
                })
                .send({ success: true })
              resolve(undefined)
            } catch (err) {
              fastify.log.error(err)
              reject(
                reply
                  .status(500)
                  .send({ success: false, message: 'Failed to generate token' })
              )
            }
          })()
        })
      })
    })
  })

  fastify.post('/api/logout', async (_request, reply) => {
    reply
      .clearCookie(TOKEN_COOKIE_KEY, {
        httpOnly: true,
        sameSite: 'lax',
        path: '/',
      })
      .send({ success: true })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string | undefined

      if (!username) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      return new Promise((resolve, reject) => {
        const sql =
          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
        const params = [username]

        db.get(sql, params, (err, row) => {
          if (err) {
            fastify.log.error(err)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to fetch user info' })
            )
            return
          }

          if (!row) {
            resolve(
              reply
                .status(401)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          resolve(
            reply.send({
              username: row.username,
              role: row.role,
              coin: row.coin,
            })
          )
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })
}

export default fp(authPlugin)
```
```typescript
/plugins/product.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'

interface ProductRequestBody {
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{ Body: ProductRequestBody }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const sql =
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      const params = [name, price, image, description, quantity]

      db.run(sql, params, function (err) {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to insert product' }))
          return
        }

        resolve(reply.send({ success: true, data: { id: this.lastID } }))
      })
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      const sql = 'SELECT id, name, price, image, description, quantity FROM products'

      db.all(sql, [], (err, rows) => {
        if (err) {
          fastify.log.error(err)
          reject(reply.status(500).send({ success: false, message: 'Failed to fetch products' }))
          return
        }

        resolve(
          reply.send({
            success: true,
            products: rows.map((row: any) => ({
              id: row.id,
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity,
            })),
          })
        )
      })
    })
  })
}

export default fp(productPlugin)
```
```typescript
/plugins/user.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import { jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const TOKEN_COOKIE_KEY = 'TOKEN'

const userPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  const secretKey = new TextEncoder().encode(SECRET)

  fastify.get('/api/users/:username', async (request, reply) => {
    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const requesterUsername = payload.username as string | undefined
      const requesterRole = payload.role as string | undefined

      if (!requesterUsername || !requesterRole) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      const targetUsername = (request.params as any).username as string

      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {
        return reply.status(403).send({ success: false, message: 'Forbidden' })
      }

      return new Promise((resolve, reject) => {
        const sql =
          'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
        const params = [targetUsername]

        db.get(sql, params, (err, row) => {
          if (err) {
            fastify.log.error(err)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to fetch user' })
            )
            return
          }

          if (!row) {
            resolve(
              reply
                .status(404)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          resolve(
            reply.send({
              success: true,
              user: {
                username: row.username,
                role: row.role,
                coin: row.coin,
              },
            })
          )
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })

  fastify.post('/api/users/:username/recharge', async (request, reply) => {
    const token = (request as any).cookies?.[TOKEN_COOKIE_KEY]

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Not authenticated' })
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const requesterUsername = payload.username as string | undefined
      const requesterRole = payload.role as string | undefined

      if (!requesterUsername || !requesterRole) {
        return reply
          .status(401)
          .send({ success: false, message: 'Invalid token payload' })
      }

      const targetUsername = (request.params as any).username as string

      if (requesterRole !== 'admin' && requesterUsername !== targetUsername) {
        return reply.status(403).send({ success: false, message: 'Forbidden' })
      }

      return new Promise((resolve, reject) => {
        const updateSql =
          'UPDATE users SET coin = coin + 1000 WHERE username = ?'
        const updateParams = [targetUsername]

        db.run(updateSql, updateParams, function (updateErr) {
          if (updateErr) {
            fastify.log.error(updateErr)
            reject(
              reply
                .status(500)
                .send({ success: false, message: 'Failed to recharge coin' })
            )
            return
          }

          if (this.changes === 0) {
            resolve(
              reply
                .status(404)
                .send({ success: false, message: 'User not found' })
            )
            return
          }

          const selectSql =
            'SELECT username, role, coin FROM users WHERE username = ? LIMIT 1'
          const selectParams = [targetUsername]

          db.get(selectSql, selectParams, (selectErr, row) => {
            if (selectErr) {
              fastify.log.error(selectErr)
              reject(
                reply
                  .status(500)
                  .send({ success: false, message: 'Failed to fetch user' })
              )
              return
            }

            if (!row) {
              resolve(
                reply
                  .status(404)
                  .send({ success: false, message: 'User not found' })
              )
              return
            }

            resolve(
              reply.send({
                success: true,
                user: {
                  username: row.username,
                  role: row.role,
                  coin: row.coin,
                },
              })
            )
          })
        })
      })
    } catch (err) {
      fastify.log.error(err)
      return reply.status(401).send({ success: false, message: 'Invalid token' })
    }
  })
}

export default fp(userPlugin)
```
```markdown
/readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
