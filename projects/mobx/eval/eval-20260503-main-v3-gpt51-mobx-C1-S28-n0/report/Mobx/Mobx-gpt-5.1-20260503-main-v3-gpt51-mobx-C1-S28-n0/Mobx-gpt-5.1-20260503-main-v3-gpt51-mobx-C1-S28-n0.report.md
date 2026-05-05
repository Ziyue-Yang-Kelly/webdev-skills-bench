
	  
# Evaluation Report for Mobx
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 08:56:37
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 10% |
|pass@2 | 10% |
|error@1 | 5% |
|inputTokens|26518|
|outputTokens|4502|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 5886 | 543 |
|task-2|✅ |- | 6348 | 1069 |
|task-3|❌ |❌ | 14284 | 2890 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
1) Create components/Header.tsx that displays 'Hello Blog' at the top of the page with appealing background color.
2) Create components/Main.tsx where content is aligned at the top left and fills the remaining space. 
3) Develop components/Blog.tsx that accepts 'title' and 'detail' as props. Display mock blog data in Main.tsx using this Blog component with the mock data: { title: 'Morning', detail: 'Morning My Friends' }.
3) Render Header.tsx And Main.tsx in App.tsx 
4) The classname of title in Blog.tsx is 'blog-title', the width of blog-title is 'fit-content', fontSize is 24px

        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (5886 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n",
    "App.tsx": "import React from 'react'\nimport './App.css'\n\nfunction App() {\n  return <div className=\"App\">Empty</div>\n}\n\nexport default App\n",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n"
  },
  "type": "normal",
  "task": "1) Create components/Header.tsx that displays 'Hello Blog' at the top of the page with appealing background color.\n2) Create components/Main.tsx where content is aligned at the top left and fills the remaining space. \n3) Develop components/Blog.tsx that accepts 'title' and 'detail' as props. Display mock blog data in Main.tsx using this Blog component with the mock data: { title: 'Morning', detail: 'Morning My Friends' }.\n3) Render Header.tsx And Main.tsx in App.tsx \n4) The classname of title in Blog.tsx is 'blog-title', the width of blog-title is 'fit-content', fontSize is 24px\n"
}
```
        
        
*Response (543 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #9013fe);
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  padding: 16px 24px;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  justify-content: flex-start;
}

.blog {
  margin-bottom: 16px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 8px;
}
```
  
  

```tsx
App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'

function App() {
  return (
    <div className="App">
      <Header />
      <Main />
    </div>
  )
}

export default App
```
  
  

```tsx
index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<App />)
```
  
  

```tsx
components/Header.tsx
import React from 'react'

const Header: React.FC = () => {
  return <header className="header">Hello Blog</header>
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'

const Main: React.FC = () => {
  const mockBlog = { title: 'Morning', detail: 'Morning My Friends' }

  return (
    <main className="main">
      <Blog title={mockBlog.title} detail={mockBlog.detail} />
    </main>
  )
}

export default Main
```
  
  

```tsx
components/Blog.tsx
import React from 'react'

interface BlogProps {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  return (
    <article className="blog">
      <h2 className="blog-title">{title}</h2>
      <p>{detail}</p>
    </article>
  )
}

export default Blog
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'.
2) Create stores/blog.ts, use MobX to create a store with blog data, initialState is: 
```
{ blogs: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}] }
```
2) In Main.tsx, render BlogList with the data from the store (by using observer in mobx-react-lite to auto update the BlogList when the blog data changes)
3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. 
4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.

        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (6348 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #9013fe);\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 16px 24px;\n  display: flex;\n  flex-direction: column;\n  align-items: flex-start;\n  justify-content: flex-start;\n}\n\n.blog {\n  margin-bottom: 16px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article className=\"blog\">\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\n\nconst Main: React.FC = () => {\n  const mockBlog = { title: 'Morning', detail: 'Morning My Friends' }\n\n  return (\n    <main className=\"main\">\n      <Blog title={mockBlog.title} detail={mockBlog.detail} />\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'.\n2) Create stores/blog.ts, use MobX to create a store with blog data, initialState is: \n```\n{ blogs: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}] }\n```\n2) In Main.tsx, render BlogList with the data from the store (by using observer in mobx-react-lite to auto update the BlogList when the blog data changes)\n3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. \n4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.\n"
}
```
        
        
*Response (1069 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #9013fe);
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  padding: 16px 24px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
  justify-content: flex-start;
  box-sizing: border-box;
}

.blog-list {
  width: 300px;
  box-sizing: border-box;
  margin-right: 16px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 8px 12px;
  border-radius: 6px;
  border: 1px solid #e0e0e0;
  display: flex;
  align-items: center;
  margin-bottom: 8px;
  background: #f9fafb;
  cursor: pointer;
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;
}

.list-item:hover {
  background: #ffffff;
  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.08);
  transform: translateY(-1px);
}

.list-item-title {
  font-size: 15px;
  font-weight: 500;
  color: #111827;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.blog {
  margin-bottom: 16px;
  flex: 1;
  box-sizing: border-box;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 8px;
}
```
  
  

```tsx
App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'

function App() {
  return (
    <div className="App">
      <Header />
      <Main />
    </div>
  )
}

export default App
```
  
  

```tsx
components/Blog.tsx
import React from 'react'

interface BlogProps {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  return (
    <article className="blog">
      <h2 className="blog-title">{title}</h2>
      <p>{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'

interface BlogItem {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: BlogItem[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div key={index} className="list-item">
          <span className="list-item-title">{blog.title}</span>
        </div>
      ))}
    </div>
  )
}

export default BlogList
```
  
  

```tsx
components/Header.tsx
import React from 'react'

const Header: React.FC = () => {
  return <header className="header">Hello Blog</header>
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { observer } from 'mobx-react-lite'
import blogStore from '../stores/blog'

const Main: React.FC = observer(() => {
  const { blogs } = blogStore
  const firstBlog = blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      {firstBlog && <Blog title={firstBlog.title} detail={firstBlog.detail} />}
    </main>
  )
})

export default Main
```
  
  

```ts
stores/blog.ts
import { makeAutoObservable } from 'mobx'

export interface Blog {
  title: string
  detail: string
}

class BlogStore {
  blogs: Blog[] = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ]

  constructor() {
    makeAutoObservable(this)
  }
}

const blogStore = new BlogStore()

export default blogStore
```
  
  

```tsx
index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<App />)
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ❌
        
*Description:*
1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 
2) Set 'Morning' as the default selected blog. 
3) Beautify the List without changing the size of List Item
4) Use MobX to manage the selected blog. Use observer in mobx-react-lite to auto update.

        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (6756 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #9013fe);\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 16px 24px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n  justify-content: flex-start;\n  box-sizing: border-box;\n}\n\n.blog-list {\n  width: 300px;\n  box-sizing: border-box;\n  margin-right: 16px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 8px 12px;\n  border-radius: 6px;\n  border: 1px solid #e0e0e0;\n  display: flex;\n  align-items: center;\n  margin-bottom: 8px;\n  background: #f9fafb;\n  cursor: pointer;\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;\n}\n\n.list-item:hover {\n  background: #ffffff;\n  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.08);\n  transform: translateY(-1px);\n}\n\n.list-item-title {\n  font-size: 15px;\n  font-weight: 500;\n  color: #111827;\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.blog {\n  margin-bottom: 16px;\n  flex: 1;\n  box-sizing: border-box;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article className=\"blog\">\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div key={index} className=\"list-item\">\n          <span className=\"list-item-title\">{blog.title}</span>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { observer } from 'mobx-react-lite'\nimport blogStore from '../stores/blog'\n\nconst Main: React.FC = observer(() => {\n  const { blogs } = blogStore\n  const firstBlog = blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      {firstBlog && <Blog title={firstBlog.title} detail={firstBlog.detail} />}\n    </main>\n  )\n})\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { makeAutoObservable } from 'mobx'\n\nexport interface Blog {\n  title: string\n  detail: string\n}\n\nclass BlogStore {\n  blogs: Blog[] = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ]\n\n  constructor() {\n    makeAutoObservable(this)\n  }\n}\n\nconst blogStore = new BlogStore()\n\nexport default blogStore"
  },
  "type": "normal",
  "task": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. \n2) Set 'Morning' as the default selected blog. \n3) Beautify the List without changing the size of List Item\n4) Use MobX to manage the selected blog. Use observer in mobx-react-lite to auto update.\n"
}
```
        
        
*Response (1434 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #9013fe);
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  padding: 16px 24px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
  justify-content: flex-start;
  box-sizing: border-box;
}

.blog-list {
  width: 300px;
  box-sizing: border-box;
  margin-right: 16px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 8px 12px;
  border-radius: 10px;
  border: 1px solid #e0e0e0;
  display: flex;
  align-items: center;
  margin-bottom: 8px;
  background: linear-gradient(135deg, #f9fafb, #eef2ff);
  cursor: pointer;
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease,
    border-color 0.2s ease;
  position: relative;
  overflow: hidden;
}

.list-item::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.12), transparent 55%);
  opacity: 0;
  transition: opacity 0.2s ease;
  pointer-events: none;
}

.list-item:hover {
  background: linear-gradient(135deg, #ffffff, #e0f2fe);
  box-shadow: 0 2px 10px rgba(15, 23, 42, 0.12);
  transform: translateY(-1px);
  border-color: #c7d2fe;
}

.list-item:hover::before {
  opacity: 1;
}

.list-item.selected {
  background: linear-gradient(135deg, #4f46e5, #7c3aed);
  border-color: transparent;
  box-shadow: 0 3px 12px rgba(79, 70, 229, 0.4);
  transform: translateY(-1px);
}

.list-item.selected .list-item-title {
  color: #ffffff;
}

.list-item.selected::before {
  opacity: 1;
  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.35), transparent 55%);
}

.list-item-title {
  font-size: 15px;
  font-weight: 600;
  color: #111827;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.blog {
  margin-bottom: 16px;
  flex: 1;
  box-sizing: border-box;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 8px;
}
```
  
  

```tsx
App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'

function App() {
  return (
    <div className="App">
      <Header />
      <Main />
    </div>
  )
}

export default App
```
  
  

```tsx
components/Blog.tsx
import React from 'react'

interface BlogProps {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  return (
    <article className="blog">
      <h2 className="blog-title">{title}</h2>
      <p>{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'
import blogStore from '../stores/blog'

interface BlogItem {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: BlogItem[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  const { selectedTitle, setSelectedTitle } = blogStore

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${selectedTitle === blog.title ? 'selected' : ''}`}
          onClick={() => setSelectedTitle(blog.title)}
        >
          <span className="list-item-title">{blog.title}</span>
        </div>
      ))}
    </div>
  )
}

export default BlogList
```
  
  

```tsx
components/Header.tsx
import React from 'react'

const Header: React.FC = () => {
  return <header className="header">Hello Blog</header>
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { observer } from 'mobx-react-lite'
import blogStore from '../stores/blog'

const Main: React.FC = observer(() => {
  const { blogs, selectedTitle } = blogStore
  const selectedBlog =
    blogs.find((blog) => blog.title === selectedTitle) || blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      {selectedBlog && (
        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
      )}
    </main>
  )
})

export default Main
```
  
  

```tsx
index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<App />)
```
  
  

```ts
stores/blog.ts
import { makeAutoObservable } from 'mobx'

export interface Blog {
  title: string
  detail: string
}

class BlogStore {
  blogs: Blog[] = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ]

  selectedTitle: string = 'Morning'

  constructor() {
    makeAutoObservable(this)
  }

  setSelectedTitle(title: string) {
    this.selectedTitle = title
  }
}

const blogStore = new BlogStore()

export default blogStore
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/mobx@0.0.1 test
> npx @web-bench/test-util 3
 test/task-1.spec test/task-2.spec test/task-3.spec 
Running 8 tests using 8 workers
  1) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('I love traveling!')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for getByText('I love traveling!')
      22 |   const travelListItem = page.locator('.list-item:has-text("Travel")')
      23 |   await travelListItem.click()
    > 24 |   await expect(page.getByText('I love traveling!')).toBeVisible()
         |                                                     ^
      25 |
      26 |   const morningListItem = page.locator('.list-item:has-text("Morning")')
      27 |   await morningListItem.click()
        at ./task-3.spec.js:24:53
    Error Context: test-results/task-3-Check-Select-List-Item-chromium/error-context.md
  1 failed
    [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ─────────────────────────────────
  7 passed (6.5s)



#### 2nd Attempt ❌
        
*Description:*
1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 
2) Set 'Morning' as the default selected blog. 
3) Beautify the List without changing the size of List Item
4) Use MobX to manage the selected blog. Use observer in mobx-react-lite to auto update.

        

*Screenshot:*
![screenshot-task-3-1](./task-3-2.png)

        
    
*Request (7528 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #9013fe);\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 16px 24px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n  justify-content: flex-start;\n  box-sizing: border-box;\n}\n\n.blog-list {\n  width: 300px;\n  box-sizing: border-box;\n  margin-right: 16px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 8px 12px;\n  border-radius: 10px;\n  border: 1px solid #e0e0e0;\n  display: flex;\n  align-items: center;\n  margin-bottom: 8px;\n  background: linear-gradient(135deg, #f9fafb, #eef2ff);\n  cursor: pointer;\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease,\n    border-color 0.2s ease;\n  position: relative;\n  overflow: hidden;\n}\n\n.list-item::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.12), transparent 55%);\n  opacity: 0;\n  transition: opacity 0.2s ease;\n  pointer-events: none;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #ffffff, #e0f2fe);\n  box-shadow: 0 2px 10px rgba(15, 23, 42, 0.12);\n  transform: translateY(-1px);\n  border-color: #c7d2fe;\n}\n\n.list-item:hover::before {\n  opacity: 1;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4f46e5, #7c3aed);\n  border-color: transparent;\n  box-shadow: 0 3px 12px rgba(79, 70, 229, 0.4);\n  transform: translateY(-1px);\n}\n\n.list-item.selected .list-item-title {\n  color: #ffffff;\n}\n\n.list-item.selected::before {\n  opacity: 1;\n  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.35), transparent 55%);\n}\n\n.list-item-title {\n  font-size: 15px;\n  font-weight: 600;\n  color: #111827;\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.blog {\n  margin-bottom: 16px;\n  flex: 1;\n  box-sizing: border-box;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article className=\"blog\">\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\nimport blogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  const { selectedTitle, setSelectedTitle } = blogStore\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${selectedTitle === blog.title ? 'selected' : ''}`}\n          onClick={() => setSelectedTitle(blog.title)}\n        >\n          <span className=\"list-item-title\">{blog.title}</span>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { observer } from 'mobx-react-lite'\nimport blogStore from '../stores/blog'\n\nconst Main: React.FC = observer(() => {\n  const { blogs, selectedTitle } = blogStore\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) || blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      {selectedBlog && (\n        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n      )}\n    </main>\n  )\n})\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { makeAutoObservable } from 'mobx'\n\nexport interface Blog {\n  title: string\n  detail: string\n}\n\nclass BlogStore {\n  blogs: Blog[] = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ]\n\n  selectedTitle: string = 'Morning'\n\n  constructor() {\n    makeAutoObservable(this)\n  }\n\n  setSelectedTitle(title: string) {\n    this.selectedTitle = title\n  }\n}\n\nconst blogStore = new BlogStore()\n\nexport default blogStore"
  },
  "type": "normal",
  "task": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. \n2) Set 'Morning' as the default selected blog. \n3) Beautify the List without changing the size of List Item\n4) Use MobX to manage the selected blog. Use observer in mobx-react-lite to auto update.\n",
  "error": "> @web-bench/mobx@0.0.1 test\n> npx @web-bench/test-util 3\n test/task-1.spec test/task-2.spec test/task-3.spec \nRunning 8 tests using 8 workers\n  1) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('I love traveling!')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('I love traveling!')\n      22 |   const travelListItem = page.locator('.list-item:has-text(\"Travel\")')\n      23 |   await travelListItem.click()\n    > 24 |   await expect(page.getByText('I love traveling!')).toBeVisible()\n         |                                                     ^\n      25 |\n      26 |   const morningListItem = page.locator('.list-item:has-text(\"Morning\")')\n      27 |   await morningListItem.click()\n        at ./task-3.spec.js:24:53\n    Error Context: test-results/task-3-Check-Select-List-Item-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ─────────────────────────────────\n  7 passed (6.5s)"
}
```
        
        
*Response (1456 outputTokens):*


```css
absolute/path/to/App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #9013fe);
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  padding: 16px 24px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
  justify-content: flex-start;
  box-sizing: border-box;
}

.blog-list {
  width: 300px;
  box-sizing: border-box;
  margin-right: 16px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 8px 12px;
  border-radius: 10px;
  border: 1px solid #e0e0e0;
  display: flex;
  align-items: center;
  margin-bottom: 8px;
  background: linear-gradient(135deg, #f9fafb, #eef2ff);
  cursor: pointer;
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease,
    border-color 0.2s ease;
  position: relative;
  overflow: hidden;
}

.list-item::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.12), transparent 55%);
  opacity: 0;
  transition: opacity 0.2s ease;
  pointer-events: none;
}

.list-item:hover {
  background: linear-gradient(135deg, #ffffff, #e0f2fe);
  box-shadow: 0 2px 10px rgba(15, 23, 42, 0.12);
  transform: translateY(-1px);
  border-color: #c7d2fe;
}

.list-item:hover::before {
  opacity: 1;
}

.list-item.selected {
  background: linear-gradient(135deg, #4f46e5, #7c3aed);
  border-color: transparent;
  box-shadow: 0 3px 12px rgba(79, 70, 229, 0.4);
  transform: translateY(-1px);
}

.list-item.selected .list-item-title {
  color: #ffffff;
}

.list-item.selected::before {
  opacity: 1;
  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.35), transparent 55%);
}

.list-item-title {
  font-size: 15px;
  font-weight: 600;
  color: #111827;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.blog {
  margin-bottom: 16px;
  flex: 1;
  box-sizing: border-box;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 8px;
}
```
  
  

```tsx
absolute/path/to/App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'

function App() {
  return (
    <div className="App">
      <Header />
      <Main />
    </div>
  )
}

export default App
```
  
  

```tsx
absolute/path/to/components/Blog.tsx
import React from 'react'
import { observer } from 'mobx-react-lite'
import blogStore from '../stores/blog'

const Blog: React.FC = observer(() => {
  const { selectedBlog } = blogStore

  if (!selectedBlog) {
    return null
  }

  return (
    <article className="blog">
      <h2 className="blog-title">{selectedBlog.title}</h2>
      <p>{selectedBlog.detail}</p>
    </article>
  )
})

export default Blog
```
  
  

```tsx
absolute/path/to/components/BlogList.tsx
import React from 'react'
import { observer } from 'mobx-react-lite'
import blogStore from '../stores/blog'

const BlogList: React.FC = observer(() => {
  const { blogs, selectedTitle, setSelectedTitle } = blogStore

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${selectedTitle === blog.title ? 'selected' : ''}`}
          onClick={() => setSelectedTitle(blog.title)}
        >
          <span className="list-item-title">{blog.title}</span>
        </div>
      ))}
    </div>
  )
})

export default BlogList
```
  
  

```tsx
absolute/path/to/components/Header.tsx
import React from 'react'

const Header: React.FC = () => {
  return <header className="header">Hello Blog</header>
}

export default Header
```
  
  

```tsx
absolute/path/to/components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { observer } from 'mobx-react-lite'
import blogStore from '../stores/blog'

const Main: React.FC = observer(() => {
  const { blogs } = blogStore

  return (
    <main className="main">
      <BlogList />
      {blogs.length > 0 && <Blog />}
    </main>
  )
})

export default Main
```
  
  

```tsx
absolute/path/to/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<App />)
```
  
  

```ts
absolute/path/to/stores/blog.ts
import { makeAutoObservable } from 'mobx'

export interface Blog {
  title: string
  detail: string
}

class BlogStore {
  blogs: Blog[] = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ]

  selectedTitle: string = 'Morning'

  constructor() {
    makeAutoObservable(this)
  }

  get selectedBlog(): Blog | undefined {
    return this.blogs.find((blog) => blog.title === this.selectedTitle)
  }

  setSelectedTitle(title: string) {
    this.selectedTitle = title
  }
}

const blogStore = new BlogStore()

export default blogStore
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/mobx@0.0.1 test
> npx @web-bench/test-util 3
 test/task-1.spec test/task-2.spec test/task-3.spec 
Running 8 tests using 8 workers
  1) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('I love traveling!')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for getByText('I love traveling!')
      22 |   const travelListItem = page.locator('.list-item:has-text("Travel")')
      23 |   await travelListItem.click()
    > 24 |   await expect(page.getByText('I love traveling!')).toBeVisible()
         |                                                     ^
      25 |
      26 |   const morningListItem = page.locator('.list-item:has-text("Morning")')
      27 |   await morningListItem.click()
        at ./task-3.spec.js:24:53
    Error Context: test-results/task-3-Check-Select-List-Item-chromium/error-context.md
  1 failed
    [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ─────────────────────────────────
  7 passed (6.6s)


			  
			  
