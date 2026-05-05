
	  
# Evaluation Report for Zustand
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 16:03:51
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 40% |
|pass@2 | 40% |
|error@1 | 5% |
|inputTokens|94602|
|outputTokens|33884|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 6487 | 554 |
|task-2|✅ |- | 6948 | 872 |
|task-3|✅ |- | 7147 | 1645 |
|task-4|✅ |- | 7966 | 3487 |
|task-5|✅ |- | 9852 | 721 |
|task-6|✅ |- | 10090 | 4076 |
|task-7|✅ |- | 10335 | 4521 |
|task-8|✅ |- | 10795 | 5297 |
|task-9|❌ |❌ | 24982 | 12711 |

  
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

        
    
*Request (6487 inputTokens):*
        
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
        
        
*Response (554 outputTokens):*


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
  background-color: #4a90e2;
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 24px;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
}

.blog-detail {
  font-size: 16px;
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
      <div className="blog-container">
        <Blog title={mockBlog.title} detail={mockBlog.detail} />
      </div>
    </main>
  )
}

export default Main
```
  
  

```tsx
components/Blog.tsx
import React from 'react'

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  return (
    <article>
      <h2 className="blog-title">{title}</h2>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'.
2) Create stores/blog.ts, use Zustand to create a store with blog data, initialState is: 
```
{ blogs: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}] }
```
2) In Main.tsx, render BlogList with the data from the store (by using blog to access the blog data)
3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. 
4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.

        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (6948 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 24px;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 16px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n}\n\n.blog-detail {\n  font-size: 16px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\n\nconst Main: React.FC = () => {\n  const mockBlog = { title: 'Morning', detail: 'Morning My Friends' }\n\n  return (\n    <main className=\"main\">\n      <div className=\"blog-container\">\n        <Blog title={mockBlog.title} detail={mockBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'.\n2) Create stores/blog.ts, use Zustand to create a store with blog data, initialState is: \n```\n{ blogs: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}] }\n```\n2) In Main.tsx, render BlogList with the data from the store (by using blog to access the blog data)\n3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. \n4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.\n"
}
```
        
        
*Response (872 outputTokens):*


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
  background-color: #4a90e2;
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 24px;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex: 1;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
}

.blog-detail {
  font-size: 16px;
}

.blog-list {
  width: 300px;
  display: flex;
  flex-direction: column;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  border: 1px solid #ddd;
  padding: 8px 12px;
  display: flex;
  align-items: center;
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

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  return (
    <article>
      <h2 className="blog-title">{title}</h2>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'

type BlogListProps = {
  blogs: { title: string; detail: string }[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div key={index} className="list-item">
          {blog.title}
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
import { useBlogStore } from '../stores/blog'

const Main: React.FC = () => {
  const blogs = useBlogStore((state) => state.blogs)
  const firstBlog = blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <div className="blog-container">
        <Blog title={firstBlog.title} detail={firstBlog.detail} />
      </div>
    </main>
  )
}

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
import { create } from 'zustand'

type Blog = {
  title: string
  detail: string
}

type BlogState = {
  blogs: Blog[]
}

export const useBlogStore = create<BlogState>(() => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ],
}))
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 
2) Set 'Morning' as the default selected blog. 
3) Beautify the List without changing the size of List Item
4) Use Zustand to manage the selected blog

        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (7147 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 24px;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 16px;\n  flex: 1;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n}\n\n.blog-detail {\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  display: flex;\n  flex-direction: column;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  border: 1px solid #ddd;\n  padding: 8px 12px;\n  display: flex;\n  align-items: center;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ntype BlogListProps = {\n  blogs: { title: string; detail: string }[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div key={index} className=\"list-item\">\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useBlogStore } from '../stores/blog'\n\nconst Main: React.FC = () => {\n  const blogs = useBlogStore((state) => state.blogs)\n  const firstBlog = blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <div className=\"blog-container\">\n        <Blog title={firstBlog.title} detail={firstBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { create } from 'zustand'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogState = {\n  blogs: Blog[]\n}\n\nexport const useBlogStore = create<BlogState>(() => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ],\n}))"
  },
  "type": "normal",
  "task": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. \n2) Set 'Morning' as the default selected blog. \n3) Beautify the List without changing the size of List Item\n4) Use Zustand to manage the selected blog\n"
}
```
        
        
*Response (1645 outputTokens):*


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
  background-color: #4a90e2;
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 24px;
  background-color: #f5f7fb;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex: 1;
  margin-left: 24px;
  padding: 16px 20px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  color: #1f2933;
  margin: 0 0 8px 0;
}

.blog-detail {
  font-size: 16px;
  line-height: 1.6;
  color: #4b5563;
  margin: 0;
}

.blog-list {
  width: 300px;
  display: flex;
  flex-direction: column;
  background: #ffffff;
  border-radius: 12px;
  padding: 8px;
  box-sizing: border-box;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  border-radius: 999px;
  padding: 8px 14px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  cursor: pointer;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease;
  margin: 2px 0;
  background: linear-gradient(135deg, #ffffff, #f9fbff);
  border: 1px solid #e0e7ff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);
  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);
  transform: translateY(-1px);
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #6f7afc);
  border-color: transparent;
  color: #ffffff;
  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-indicator {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background-color: #cbd5f5;
  flex-shrink: 0;
}

.list-item.selected .list-item-indicator {
  background-color: #ffffff;
  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);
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

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  return (
    <article>
      <h2 className="blog-title">{title}</h2>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogListProps = {
  blogs: { title: string; detail: string }[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  const selectedTitle = useBlogStore((state) => state.selectedTitle)
  const selectBlog = useBlogStore((state) => state.selectBlog)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => {
        const isSelected = blog.title === selectedTitle
        return (
          <div
            key={index}
            className={`list-item${isSelected ? ' selected' : ''}`}
            onClick={() => selectBlog(blog.title)}
          >
            <span className="list-item-title">{blog.title}</span>
            <span className="list-item-indicator" />
          </div>
        )
      })}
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
import { useBlogStore } from '../stores/blog'

const Main: React.FC = () => {
  const blogs = useBlogStore((state) => state.blogs)
  const selectedTitle = useBlogStore((state) => state.selectedTitle)

  const selectedBlog =
    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <div className="blog-container">
        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
      </div>
    </main>
  )
}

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
import { create } from 'zustand'

type Blog = {
  title: string
  detail: string
}

type BlogState = {
  blogs: Blog[]
  selectedTitle: string
  selectBlog: (title: string) => void
}

export const useBlogStore = create<BlogState>()((set) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ],
  selectedTitle: 'Morning',
  selectBlog: (title: string) => set({ selectedTitle: title }),
}))
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 
2) Use Zustand to manage the 'formVisible' state. When formVisible is true, the BlogForm should be displayed, otherwise, it should be hidden.
3) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 
4) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it.
5) Place the BlogForm component in App.tsx.

        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (7966 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 24px;\n  background-color: #f5f7fb;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 16px;\n  flex: 1;\n  margin-left: 24px;\n  padding: 16px 20px;\n  background-color: #ffffff;\n  border-radius: 12px;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  color: #1f2933;\n  margin: 0 0 8px 0;\n}\n\n.blog-detail {\n  font-size: 16px;\n  line-height: 1.6;\n  color: #4b5563;\n  margin: 0;\n}\n\n.blog-list {\n  width: 300px;\n  display: flex;\n  flex-direction: column;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 8px;\n  box-sizing: border-box;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  border-radius: 999px;\n  padding: 8px 14px;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  cursor: pointer;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease;\n  margin: 2px 0;\n  background: linear-gradient(135deg, #ffffff, #f9fbff);\n  border: 1px solid #e0e7ff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);\n  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #6f7afc);\n  border-color: transparent;\n  color: #ffffff;\n  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-indicator {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background-color: #cbd5f5;\n  flex-shrink: 0;\n}\n\n.list-item.selected .list-item-indicator {\n  background-color: #ffffff;\n  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogListProps = {\n  blogs: { title: string; detail: string }[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n  const selectBlog = useBlogStore((state) => state.selectBlog)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => {\n        const isSelected = blog.title === selectedTitle\n        return (\n          <div\n            key={index}\n            className={`list-item${isSelected ? ' selected' : ''}`}\n            onClick={() => selectBlog(blog.title)}\n          >\n            <span className=\"list-item-title\">{blog.title}</span>\n            <span className=\"list-item-indicator\" />\n          </div>\n        )\n      })}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useBlogStore } from '../stores/blog'\n\nconst Main: React.FC = () => {\n  const blogs = useBlogStore((state) => state.blogs)\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <div className=\"blog-container\">\n        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { create } from 'zustand'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogState = {\n  blogs: Blog[]\n  selectedTitle: string\n  selectBlog: (title: string) => void\n}\n\nexport const useBlogStore = create<BlogState>()((set) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ],\n  selectedTitle: 'Morning',\n  selectBlog: (title: string) => set({ selectedTitle: title }),\n}))"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. \n2) Use Zustand to manage the 'formVisible' state. When formVisible is true, the BlogForm should be displayed, otherwise, it should be hidden.\n3) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. \n4) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it.\n5) Place the BlogForm component in App.tsx.\n"
}
```
        
        
*Response (3487 outputTokens):*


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
  background-color: #4a90e2;
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.add-blog-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #3b82f6, #2563eb);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 24px;
  background-color: #f5f7fb;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex: 1;
  margin-left: 24px;
  padding: 16px 20px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  color: #1f2933;
  margin: 0 0 8px 0;
}

.blog-detail {
  font-size: 16px;
  line-height: 1.6;
  color: #4b5563;
  margin: 0;
}

.blog-list {
  width: 300px;
  display: flex;
  flex-direction: column;
  background: #ffffff;
  border-radius: 12px;
  padding: 8px;
  box-sizing: border-box;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  border-radius: 999px;
  padding: 8px 14px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  cursor: pointer;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease;
  margin: 2px 0;
  background: linear-gradient(135deg, #ffffff, #f9fbff);
  border: 1px solid #e0e7ff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);
  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);
  transform: translateY(-1px);
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #6f7afc);
  border-color: transparent;
  color: #ffffff;
  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-indicator {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background-color: #cbd5f5;
  flex-shrink: 0;
}

.list-item.selected .list-item-indicator {
  background-color: #ffffff;
  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);
}

.modal-overlay {
  position: fixed;
  inset: 0;
  background-color: rgba(15, 23, 42, 0.35);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 50;
}

.modal-backdrop {
  position: absolute;
  inset: 0;
}

.modal-content {
  position: relative;
  z-index: 60;
  width: 100%;
  max-width: 480px;
  background-color: #ffffff;
  border-radius: 16px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.3),
    0 0 0 1px rgba(148, 163, 184, 0.15);
  padding: 20px 24px 24px 24px;
  box-sizing: border-box;
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
}

.modal-title {
  font-size: 20px;
  font-weight: 600;
  color: #111827;
}

.close-btn {
  border: none;
  background: transparent;
  cursor: pointer;
  font-size: 18px;
  font-weight: 600;
  color: #6b7280;
  padding: 4px;
  border-radius: 999px;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    transform 0.1s ease;
}

.close-btn:hover {
  background-color: #e5e7eb;
  color: #111827;
  transform: translateY(-1px);
}

.close-btn:active {
  transform: translateY(0);
}

.modal-body {
  margin-top: 8px;
}

.form-field {
  display: flex;
  flex-direction: column;
  margin-bottom: 14px;
}

.form-label {
  font-size: 13px;
  font-weight: 500;
  color: #4b5563;
  margin-bottom: 4px;
}

.form-input,
.form-textarea {
  border-radius: 10px;
  border: 1px solid #d1d5db;
  padding: 8px 10px;
  font-size: 14px;
  font-family: inherit;
  resize: vertical;
  min-height: 40px;
  transition:
    border-color 0.2s ease,
    box-shadow 0.2s ease;
}

.form-input:focus,
.form-textarea:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  margin-top: 8px;
}

.submit-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.submit-btn:hover {
  background: linear-gradient(135deg, #16a34a, #15803d);
  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);
  transform: translateY(-1px);
}

.submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);
}
```
  
  

```tsx
App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'

function App() {
  return (
    <div className="App">
      <Header />
      <Main />
      <BlogForm />
    </div>
  )
}

export default App
```
  
  

```tsx
components/Blog.tsx
import React from 'react'

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  return (
    <article>
      <h2 className="blog-title">{title}</h2>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogListProps = {
  blogs: { title: string; detail: string }[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  const selectedTitle = useBlogStore((state) => state.selectedTitle)
  const selectBlog = useBlogStore((state) => state.selectBlog)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => {
        const isSelected = blog.title === selectedTitle
        return (
          <div
            key={index}
            className={`list-item${isSelected ? ' selected' : ''}`}
            onClick={() => selectBlog(blog.title)}
          >
            <span className="list-item-title">{blog.title}</span>
            <span className="list-item-indicator" />
          </div>
        )
      })}
    </div>
  )
}

export default BlogList
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

const Header: React.FC = () => {
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)

  return (
    <header className="header">
      <div>Hello Blog</div>
      <div className="header-actions">
        <button className="add-blog-btn" onClick={toggleFormVisible}>
          Add Blog
        </button>
      </div>
    </header>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { useBlogStore } from '../stores/blog'

const Main: React.FC = () => {
  const blogs = useBlogStore((state) => state.blogs)
  const selectedTitle = useBlogStore((state) => state.selectedTitle)

  const selectedBlog =
    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <div className="blog-container">
        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
      </div>
    </main>
  )
}

export default Main
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'
import { useBlogStore } from '../stores/blog'

const BlogForm: React.FC = () => {
  const formVisible = useBlogStore((state) => state.formVisible)
  const addBlog = useBlogStore((state) => state.addBlog)
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)

  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  if (!formVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (!title.trim() || !detail.trim()) return
    addBlog({ title: title.trim(), detail: detail.trim() })
    setTitle('')
    setDetail('')
    toggleFormVisible()
  }

  return (
    <div className="modal-overlay">
      <div className="modal-backdrop" onClick={toggleFormVisible} />
      <div className="modal-content">
        <div className="modal-header">
          <h2 className="modal-title">Create Blog</h2>
          <button className="close-btn" onClick={toggleFormVisible}>
            x
          </button>
        </div>
        <form onSubmit={handleSubmit} className="modal-body">
          <div className="form-field">
            <label className="form-label" htmlFor="blog-title">
              Title
            </label>
            <input
              id="blog-title"
              className="form-input"
              type="text"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
            />
          </div>
          <div className="form-field">
            <label className="form-label" htmlFor="blog-detail">
              Detail
            </label>
            <textarea
              id="blog-detail"
              className="form-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write something interesting..."
              rows={4}
            />
          </div>
          <div className="modal-footer">
            <button type="submit" className="submit-btn">
              Create
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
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
import { create } from 'zustand'

type Blog = {
  title: string
  detail: string
}

type BlogState = {
  blogs: Blog[]
  selectedTitle: string
  formVisible: boolean
  selectBlog: (title: string) => void
  addBlog: (blog: Blog) => void
  toggleFormVisible: () => void
}

export const useBlogStore = create<BlogState>()((set) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ],
  selectedTitle: 'Morning',
  formVisible: false,
  selectBlog: (title: string) => set({ selectedTitle: title }),
  addBlog: (blog: Blog) =>
    set((state) => ({
      blogs: [...state.blogs, blog],
      selectedTitle: blog.title,
    })),
  toggleFormVisible: () =>
    set((state) => ({
      formVisible: !state.formVisible,
    })),
}))
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
1) An API is prepared, here is the docs of API:
GET /api/blogs
<response_definition>
  interface Response {
    blogs: { title: string; detail:string; }[];
  }
</response_definition>
<response_example>
{
    blogs: [
      { title: 'XXX', detail: 'XXX' },
    ],
  }
</response_example>
2) In stores/blog.ts, add an async function to fetch data from API and update the blog list data in the store.
3) When App.tsx mounted, call the fetch function to start fetching blogs.
4) When API is fetching, show 'Blog is loading' in App.tsx
5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.

        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (9852 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 12px;\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #3b82f6, #2563eb);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 24px;\n  background-color: #f5f7fb;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 16px;\n  flex: 1;\n  margin-left: 24px;\n  padding: 16px 20px;\n  background-color: #ffffff;\n  border-radius: 12px;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  color: #1f2933;\n  margin: 0 0 8px 0;\n}\n\n.blog-detail {\n  font-size: 16px;\n  line-height: 1.6;\n  color: #4b5563;\n  margin: 0;\n}\n\n.blog-list {\n  width: 300px;\n  display: flex;\n  flex-direction: column;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 8px;\n  box-sizing: border-box;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  border-radius: 999px;\n  padding: 8px 14px;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  cursor: pointer;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease;\n  margin: 2px 0;\n  background: linear-gradient(135deg, #ffffff, #f9fbff);\n  border: 1px solid #e0e7ff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);\n  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #6f7afc);\n  border-color: transparent;\n  color: #ffffff;\n  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-indicator {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background-color: #cbd5f5;\n  flex-shrink: 0;\n}\n\n.list-item.selected .list-item-indicator {\n  background-color: #ffffff;\n  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background-color: rgba(15, 23, 42, 0.35);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 50;\n}\n\n.modal-backdrop {\n  position: absolute;\n  inset: 0;\n}\n\n.modal-content {\n  position: relative;\n  z-index: 60;\n  width: 100%;\n  max-width: 480px;\n  background-color: #ffffff;\n  border-radius: 16px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.3),\n    0 0 0 1px rgba(148, 163, 184, 0.15);\n  padding: 20px 24px 24px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 12px;\n}\n\n.modal-title {\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  cursor: pointer;\n  font-size: 18px;\n  font-weight: 600;\n  color: #6b7280;\n  padding: 4px;\n  border-radius: 999px;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background-color: #e5e7eb;\n  color: #111827;\n  transform: translateY(-1px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n}\n\n.modal-body {\n  margin-top: 8px;\n}\n\n.form-field {\n  display: flex;\n  flex-direction: column;\n  margin-bottom: 14px;\n}\n\n.form-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #4b5563;\n  margin-bottom: 4px;\n}\n\n.form-input,\n.form-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  resize: vertical;\n  min-height: 40px;\n  transition:\n    border-color 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.form-input:focus,\n.form-textarea:focus {\n  outline: none;\n  border-color: #2563eb;\n  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);\n}\n\n.modal-footer {\n  display: flex;\n  justify-content: flex-end;\n  margin-top: 8px;\n}\n\n.submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #16a34a, #15803d);\n  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);\n  transform: translateY(-1px);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const formVisible = useBlogStore((state) => state.formVisible)\n  const addBlog = useBlogStore((state) => state.addBlog)\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  if (!formVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (!title.trim() || !detail.trim()) return\n    addBlog({ title: title.trim(), detail: detail.trim() })\n    setTitle('')\n    setDetail('')\n    toggleFormVisible()\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-backdrop\" onClick={toggleFormVisible} />\n      <div className=\"modal-content\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">Create Blog</h2>\n          <button className=\"close-btn\" onClick={toggleFormVisible}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit} className=\"modal-body\">\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"blog-title\">\n              Title\n            </label>\n            <input\n              id=\"blog-title\"\n              className=\"form-input\"\n              type=\"text\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n            />\n          </div>\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"blog-detail\">\n              Detail\n            </label>\n            <textarea\n              id=\"blog-detail\"\n              className=\"form-textarea\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Write something interesting...\"\n              rows={4}\n            />\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"submit\" className=\"submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogListProps = {\n  blogs: { title: string; detail: string }[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n  const selectBlog = useBlogStore((state) => state.selectBlog)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => {\n        const isSelected = blog.title === selectedTitle\n        return (\n          <div\n            key={index}\n            className={`list-item${isSelected ? ' selected' : ''}`}\n            onClick={() => selectBlog(blog.title)}\n          >\n            <span className=\"list-item-title\">{blog.title}</span>\n            <span className=\"list-item-indicator\" />\n          </div>\n        )\n      })}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst Header: React.FC = () => {\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n\n  return (\n    <header className=\"header\">\n      <div>Hello Blog</div>\n      <div className=\"header-actions\">\n        <button className=\"add-blog-btn\" onClick={toggleFormVisible}>\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useBlogStore } from '../stores/blog'\n\nconst Main: React.FC = () => {\n  const blogs = useBlogStore((state) => state.blogs)\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <div className=\"blog-container\">\n        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { create } from 'zustand'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogState = {\n  blogs: Blog[]\n  selectedTitle: string\n  formVisible: boolean\n  selectBlog: (title: string) => void\n  addBlog: (blog: Blog) => void\n  toggleFormVisible: () => void\n}\n\nexport const useBlogStore = create<BlogState>()((set) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ],\n  selectedTitle: 'Morning',\n  formVisible: false,\n  selectBlog: (title: string) => set({ selectedTitle: title }),\n  addBlog: (blog: Blog) =>\n    set((state) => ({\n      blogs: [...state.blogs, blog],\n      selectedTitle: blog.title,\n    })),\n  toggleFormVisible: () =>\n    set((state) => ({\n      formVisible: !state.formVisible,\n    })),\n}))"
  },
  "type": "normal",
  "task": "1) An API is prepared, here is the docs of API:\nGET /api/blogs\n<response_definition>\n  interface Response {\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) In stores/blog.ts, add an async function to fetch data from API and update the blog list data in the store.\n3) When App.tsx mounted, call the fetch function to start fetching blogs.\n4) When API is fetching, show 'Blog is loading' in App.tsx\n5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.\n"
}
```
        
        
*Response (721 outputTokens):*


```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useBlogStore } from './stores/blog'

function App() {
  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)
  const isLoading = useBlogStore((state) => state.isLoading)

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <main className="main">
          <div>Blog is loading</div>
        </main>
      ) : (
        <>
          <Main />
          <BlogForm />
        </>
      )}
    </div>
  )
}

export default App
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

const Header: React.FC = () => {
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const isLoading = useBlogStore((state) => state.isLoading)

  return (
    <header className="header">
      <div>Hello Blog</div>
      <div className="header-actions">
        <button
          className="add-blog-btn"
          onClick={toggleFormVisible}
          disabled={isLoading}
        >
          Add Blog
        </button>
      </div>
    </header>
  )
}

export default Header
```
  
  

```ts
stores/blog.ts
import { create } from 'zustand'

type Blog = {
  title: string
  detail: string
}

type BlogState = {
  blogs: Blog[]
  selectedTitle: string
  formVisible: boolean
  isLoading: boolean
  selectBlog: (title: string) => void
  addBlog: (blog: Blog) => void
  toggleFormVisible: () => void
  fetchBlogs: () => Promise<void>
}

export const useBlogStore = create<BlogState>()((set) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ],
  selectedTitle: 'Morning',
  formVisible: false,
  isLoading: false,
  selectBlog: (title: string) => set({ selectedTitle: title }),
  addBlog: (blog: Blog) =>
    set((state) => ({
      blogs: [...state.blogs, blog],
      selectedTitle: blog.title,
    })),
  toggleFormVisible: () =>
    set((state) => ({
      formVisible: !state.formVisible,
    })),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      set((state) => ({
        blogs: data.blogs,
        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,
      }))
    } catch (e) {
      console.error(e)
    } finally {
      set({ isLoading: false })
    }
  },
}))
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
1) Add appealing Form with label (label[htmlFor="title"], label[htmlFor="detail"]) in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); 
2) When submitted, append this Blog to BlogList, and set this Blog as selected.
3) Use Zustand to append form data to blogs. 
4) Check title duplication when submit clicked. When title is duplicated, stop submitting and show a red border around the input field.
5) Add a span(.blog-list-len) near 'Hello Blog' in Header.tsx to show the length of blogs

        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request (10090 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 12px;\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #3b82f6, #2563eb);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 24px;\n  background-color: #f5f7fb;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 16px;\n  flex: 1;\n  margin-left: 24px;\n  padding: 16px 20px;\n  background-color: #ffffff;\n  border-radius: 12px;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  color: #1f2933;\n  margin: 0 0 8px 0;\n}\n\n.blog-detail {\n  font-size: 16px;\n  line-height: 1.6;\n  color: #4b5563;\n  margin: 0;\n}\n\n.blog-list {\n  width: 300px;\n  display: flex;\n  flex-direction: column;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 8px;\n  box-sizing: border-box;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  border-radius: 999px;\n  padding: 8px 14px;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  cursor: pointer;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease;\n  margin: 2px 0;\n  background: linear-gradient(135deg, #ffffff, #f9fbff);\n  border: 1px solid #e0e7ff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);\n  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #6f7afc);\n  border-color: transparent;\n  color: #ffffff;\n  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-indicator {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background-color: #cbd5f5;\n  flex-shrink: 0;\n}\n\n.list-item.selected .list-item-indicator {\n  background-color: #ffffff;\n  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background-color: rgba(15, 23, 42, 0.35);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 50;\n}\n\n.modal-backdrop {\n  position: absolute;\n  inset: 0;\n}\n\n.modal-content {\n  position: relative;\n  z-index: 60;\n  width: 100%;\n  max-width: 480px;\n  background-color: #ffffff;\n  border-radius: 16px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.3),\n    0 0 0 1px rgba(148, 163, 184, 0.15);\n  padding: 20px 24px 24px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 12px;\n}\n\n.modal-title {\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  cursor: pointer;\n  font-size: 18px;\n  font-weight: 600;\n  color: #6b7280;\n  padding: 4px;\n  border-radius: 999px;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background-color: #e5e7eb;\n  color: #111827;\n  transform: translateY(-1px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n}\n\n.modal-body {\n  margin-top: 8px;\n}\n\n.form-field {\n  display: flex;\n  flex-direction: column;\n  margin-bottom: 14px;\n}\n\n.form-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #4b5563;\n  margin-bottom: 4px;\n}\n\n.form-input,\n.form-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  resize: vertical;\n  min-height: 40px;\n  transition:\n    border-color 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.form-input:focus,\n.form-textarea:focus {\n  outline: none;\n  border-color: #2563eb;\n  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);\n}\n\n.modal-footer {\n  display: flex;\n  justify-content: flex-end;\n  margin-top: 8px;\n}\n\n.submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #16a34a, #15803d);\n  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);\n  transform: translateY(-1px);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);\n}",
    "App.tsx": "import React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { useBlogStore } from './stores/blog'\n\nfunction App() {\n  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)\n  const isLoading = useBlogStore((state) => state.isLoading)\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <main className=\"main\">\n          <div>Blog is loading</div>\n        </main>\n      ) : (\n        <>\n          <Main />\n          <BlogForm />\n        </>\n      )}\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const formVisible = useBlogStore((state) => state.formVisible)\n  const addBlog = useBlogStore((state) => state.addBlog)\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  if (!formVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (!title.trim() || !detail.trim()) return\n    addBlog({ title: title.trim(), detail: detail.trim() })\n    setTitle('')\n    setDetail('')\n    toggleFormVisible()\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-backdrop\" onClick={toggleFormVisible} />\n      <div className=\"modal-content\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">Create Blog</h2>\n          <button className=\"close-btn\" onClick={toggleFormVisible}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit} className=\"modal-body\">\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"blog-title\">\n              Title\n            </label>\n            <input\n              id=\"blog-title\"\n              className=\"form-input\"\n              type=\"text\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n            />\n          </div>\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"blog-detail\">\n              Detail\n            </label>\n            <textarea\n              id=\"blog-detail\"\n              className=\"form-textarea\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Write something interesting...\"\n              rows={4}\n            />\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"submit\" className=\"submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogListProps = {\n  blogs: { title: string; detail: string }[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n  const selectBlog = useBlogStore((state) => state.selectBlog)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => {\n        const isSelected = blog.title === selectedTitle\n        return (\n          <div\n            key={index}\n            className={`list-item${isSelected ? ' selected' : ''}`}\n            onClick={() => selectBlog(blog.title)}\n          >\n            <span className=\"list-item-title\">{blog.title}</span>\n            <span className=\"list-item-indicator\" />\n          </div>\n        )\n      })}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst Header: React.FC = () => {\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n  const isLoading = useBlogStore((state) => state.isLoading)\n\n  return (\n    <header className=\"header\">\n      <div>Hello Blog</div>\n      <div className=\"header-actions\">\n        <button\n          className=\"add-blog-btn\"\n          onClick={toggleFormVisible}\n          disabled={isLoading}\n        >\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useBlogStore } from '../stores/blog'\n\nconst Main: React.FC = () => {\n  const blogs = useBlogStore((state) => state.blogs)\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <div className=\"blog-container\">\n        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { create } from 'zustand'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogState = {\n  blogs: Blog[]\n  selectedTitle: string\n  formVisible: boolean\n  isLoading: boolean\n  selectBlog: (title: string) => void\n  addBlog: (blog: Blog) => void\n  toggleFormVisible: () => void\n  fetchBlogs: () => Promise<void>\n}\n\nexport const useBlogStore = create<BlogState>()((set) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ],\n  selectedTitle: 'Morning',\n  formVisible: false,\n  isLoading: false,\n  selectBlog: (title: string) => set({ selectedTitle: title }),\n  addBlog: (blog: Blog) =>\n    set((state) => ({\n      blogs: [...state.blogs, blog],\n      selectedTitle: blog.title,\n    })),\n  toggleFormVisible: () =>\n    set((state) => ({\n      formVisible: !state.formVisible,\n    })),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const res = await fetch('/api/blogs')\n      if (!res.ok) {\n        throw new Error('Failed to fetch blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      set((state) => ({\n        blogs: data.blogs,\n        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,\n      }))\n    } catch (e) {\n      console.error(e)\n    } finally {\n      set({ isLoading: false })\n    }\n  },\n}))"
  },
  "type": "normal",
  "task": "1) Add appealing Form with label (label[htmlFor=\"title\"], label[htmlFor=\"detail\"]) in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); \n2) When submitted, append this Blog to BlogList, and set this Blog as selected.\n3) Use Zustand to append form data to blogs. \n4) Check title duplication when submit clicked. When title is duplicated, stop submitting and show a red border around the input field.\n5) Add a span(.blog-list-len) near 'Hello Blog' in Header.tsx to show the length of blogs\n"
}
```
        
        
*Response (4076 outputTokens):*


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
  background-color: #4a90e2;
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.add-blog-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #3b82f6, #2563eb);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 24px;
  background-color: #f5f7fb;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex: 1;
  margin-left: 24px;
  padding: 16px 20px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  color: #1f2933;
  margin: 0 0 8px 0;
}

.blog-detail {
  font-size: 16px;
  line-height: 1.6;
  color: #4b5563;
  margin: 0;
}

.blog-list {
  width: 300px;
  display: flex;
  flex-direction: column;
  background: #ffffff;
  border-radius: 12px;
  padding: 8px;
  box-sizing: border-box;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  border-radius: 999px;
  padding: 8px 14px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  cursor: pointer;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease;
  margin: 2px 0;
  background: linear-gradient(135deg, #ffffff, #f9fbff);
  border: 1px solid #e0e7ff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);
  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);
  transform: translateY(-1px);
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #6f7afc);
  border-color: transparent;
  color: #ffffff;
  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-indicator {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background-color: #cbd5f5;
  flex-shrink: 0;
}

.list-item.selected .list-item-indicator {
  background-color: #ffffff;
  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);
}

.modal-overlay {
  position: fixed;
  inset: 0;
  background-color: rgba(15, 23, 42, 0.35);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 50;
}

.modal-backdrop {
  position: absolute;
  inset: 0;
}

.modal-content {
  position: relative;
  z-index: 60;
  width: 100%;
  max-width: 480px;
  background-color: #ffffff;
  border-radius: 16px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.3),
    0 0 0 1px rgba(148, 163, 184, 0.15);
  padding: 20px 24px 24px 24px;
  box-sizing: border-box;
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
}

.modal-title {
  font-size: 20px;
  font-weight: 600;
  color: #111827;
}

.close-btn {
  border: none;
  background: transparent;
  cursor: pointer;
  font-size: 18px;
  font-weight: 600;
  color: #6b7280;
  padding: 4px;
  border-radius: 999px;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    transform 0.1s ease;
}

.close-btn:hover {
  background-color: #e5e7eb;
  color: #111827;
  transform: translateY(-1px);
}

.close-btn:active {
  transform: translateY(0);
}

.modal-body {
  margin-top: 8px;
}

.form-field {
  display: flex;
  flex-direction: column;
  margin-bottom: 14px;
}

.form-label {
  font-size: 13px;
  font-weight: 500;
  color: #4b5563;
  margin-bottom: 4px;
}

.form-input,
.form-textarea {
  border-radius: 10px;
  border: 1px solid #d1d5db;
  padding: 8px 10px;
  font-size: 14px;
  font-family: inherit;
  resize: vertical;
  min-height: 40px;
  transition:
    border-color 0.2s ease,
    box-shadow 0.2s ease;
}

.form-input:focus,
.form-textarea:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  margin-top: 8px;
}

.submit-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.submit-btn:hover {
  background: linear-gradient(135deg, #16a34a, #15803d);
  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);
  transform: translateY(-1px);
}

.submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);
}

.blog-list-len {
  font-size: 14px;
  font-weight: 500;
  margin-left: 12px;
  padding: 4px 10px;
  border-radius: 999px;
  background-color: rgba(255, 255, 255, 0.18);
  color: #e5e7eb;
  border: 1px solid rgba(255, 255, 255, 0.28);
}
```
  
  

```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useBlogStore } from './stores/blog'

function App() {
  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)
  const isLoading = useBlogStore((state) => state.isLoading)

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <main className="main">
          <div>Blog is loading</div>
        </main>
      ) : (
        <>
          <Main />
          <BlogForm />
        </>
      )}
    </div>
  )
}

export default App
```
  
  

```tsx
components/Blog.tsx
import React from 'react'

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  return (
    <article>
      <h2 className="blog-title">{title}</h2>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'
import { useBlogStore } from '../stores/blog'

const BlogForm: React.FC = () => {
  const formVisible = useBlogStore((state) => state.formVisible)
  const addBlog = useBlogStore((state) => state.addBlog)
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const blogs = useBlogStore((state) => state.blogs)

  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)

  if (!formVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()

    if (!trimmedTitle || !trimmedDetail) return

    const isDuplicated = blogs.some(
      (blog) => blog.title.toLowerCase() === trimmedTitle.toLowerCase()
    )

    if (isDuplicated) {
      setTitleError(true)
      return
    }

    addBlog({ title: trimmedTitle, detail: trimmedDetail })
    setTitle('')
    setDetail('')
    setTitleError(false)
    toggleFormVisible()
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  return (
    <div className="modal-overlay">
      <div className="modal-backdrop" onClick={toggleFormVisible} />
      <div className="modal-content">
        <div className="modal-header">
          <h2 className="modal-title">Create Blog</h2>
          <button className="close-btn" onClick={toggleFormVisible}>
            x
          </button>
        </div>
        <form onSubmit={handleSubmit} className="modal-body">
          <div className="form-field">
            <label className="form-label" htmlFor="title">
              Title
            </label>
            <input
              id="title"
              className="form-input"
              type="text"
              value={title}
              onChange={handleTitleChange}
              placeholder="Enter blog title"
              style={
                titleError
                  ? { borderColor: '#ef4444', boxShadow: '0 0 0 1px rgba(239,68,68,0.4)' }
                  : undefined
              }
            />
          </div>
          <div className="form-field">
            <label className="form-label" htmlFor="detail">
              Detail
            </label>
            <textarea
              id="detail"
              className="form-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write something interesting..."
              rows={4}
            />
          </div>
          <div className="modal-footer">
            <button type="submit" className="submit-btn">
              Create
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogListProps = {
  blogs: { title: string; detail: string }[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  const selectedTitle = useBlogStore((state) => state.selectedTitle)
  const selectBlog = useBlogStore((state) => state.selectBlog)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => {
        const isSelected = blog.title === selectedTitle
        return (
          <div
            key={index}
            className={`list-item${isSelected ? ' selected' : ''}`}
            onClick={() => selectBlog(blog.title)}
          >
            <span className="list-item-title">{blog.title}</span>
            <span className="list-item-indicator" />
          </div>
        )
      })}
    </div>
  )
}

export default BlogList
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

const Header: React.FC = () => {
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const isLoading = useBlogStore((state) => state.isLoading)
  const blogsLen = useBlogStore((state) => state.blogs.length)

  return (
    <header className="header">
      <div>
        Hello Blog
        <span className="blog-list-len">{blogsLen}</span>
      </div>
      <div className="header-actions">
        <button
          className="add-blog-btn"
          onClick={toggleFormVisible}
          disabled={isLoading}
        >
          Add Blog
        </button>
      </div>
    </header>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { useBlogStore } from '../stores/blog'

const Main: React.FC = () => {
  const blogs = useBlogStore((state) => state.blogs)
  const selectedTitle = useBlogStore((state) => state.selectedTitle)

  const selectedBlog =
    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <div className="blog-container">
        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
      </div>
    </main>
  )
}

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
import { create } from 'zustand'

type Blog = {
  title: string
  detail: string
}

type BlogState = {
  blogs: Blog[]
  selectedTitle: string
  formVisible: boolean
  isLoading: boolean
  selectBlog: (title: string) => void
  addBlog: (blog: Blog) => void
  toggleFormVisible: () => void
  fetchBlogs: () => Promise<void>
}

export const useBlogStore = create<BlogState>()((set) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ],
  selectedTitle: 'Morning',
  formVisible: false,
  isLoading: false,
  selectBlog: (title: string) => set({ selectedTitle: title }),
  addBlog: (blog: Blog) =>
    set((state) => ({
      blogs: [...state.blogs, blog],
      selectedTitle: blog.title,
    })),
  toggleFormVisible: () =>
    set((state) => ({
      formVisible: !state.formVisible,
    })),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      set((state) => ({
        blogs: data.blogs,
        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,
      }))
    } catch (e) {
      console.error(e)
    } finally {
      set({ isLoading: false })
    }
  },
}))
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx to delete the selected blog.
2) When blog deleted, set the first blog in blogs as selected.
3) If blogs is empty, shows 'No Blog' instead.

        

*Screenshot:*
![screenshot-task-7-0](./task-7-1.png)

        
    
*Request (10335 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 12px;\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #3b82f6, #2563eb);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 24px;\n  background-color: #f5f7fb;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 16px;\n  flex: 1;\n  margin-left: 24px;\n  padding: 16px 20px;\n  background-color: #ffffff;\n  border-radius: 12px;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  color: #1f2933;\n  margin: 0 0 8px 0;\n}\n\n.blog-detail {\n  font-size: 16px;\n  line-height: 1.6;\n  color: #4b5563;\n  margin: 0;\n}\n\n.blog-list {\n  width: 300px;\n  display: flex;\n  flex-direction: column;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 8px;\n  box-sizing: border-box;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  border-radius: 999px;\n  padding: 8px 14px;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  cursor: pointer;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease;\n  margin: 2px 0;\n  background: linear-gradient(135deg, #ffffff, #f9fbff);\n  border: 1px solid #e0e7ff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);\n  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #6f7afc);\n  border-color: transparent;\n  color: #ffffff;\n  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-indicator {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background-color: #cbd5f5;\n  flex-shrink: 0;\n}\n\n.list-item.selected .list-item-indicator {\n  background-color: #ffffff;\n  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background-color: rgba(15, 23, 42, 0.35);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 50;\n}\n\n.modal-backdrop {\n  position: absolute;\n  inset: 0;\n}\n\n.modal-content {\n  position: relative;\n  z-index: 60;\n  width: 100%;\n  max-width: 480px;\n  background-color: #ffffff;\n  border-radius: 16px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.3),\n    0 0 0 1px rgba(148, 163, 184, 0.15);\n  padding: 20px 24px 24px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 12px;\n}\n\n.modal-title {\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  cursor: pointer;\n  font-size: 18px;\n  font-weight: 600;\n  color: #6b7280;\n  padding: 4px;\n  border-radius: 999px;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background-color: #e5e7eb;\n  color: #111827;\n  transform: translateY(-1px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n}\n\n.modal-body {\n  margin-top: 8px;\n}\n\n.form-field {\n  display: flex;\n  flex-direction: column;\n  margin-bottom: 14px;\n}\n\n.form-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #4b5563;\n  margin-bottom: 4px;\n}\n\n.form-input,\n.form-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  resize: vertical;\n  min-height: 40px;\n  transition:\n    border-color 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.form-input:focus,\n.form-textarea:focus {\n  outline: none;\n  border-color: #2563eb;\n  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);\n}\n\n.modal-footer {\n  display: flex;\n  justify-content: flex-end;\n  margin-top: 8px;\n}\n\n.submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #16a34a, #15803d);\n  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);\n  transform: translateY(-1px);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);\n}\n\n.blog-list-len {\n  font-size: 14px;\n  font-weight: 500;\n  margin-left: 12px;\n  padding: 4px 10px;\n  border-radius: 999px;\n  background-color: rgba(255, 255, 255, 0.18);\n  color: #e5e7eb;\n  border: 1px solid rgba(255, 255, 255, 0.28);\n}",
    "App.tsx": "import React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { useBlogStore } from './stores/blog'\n\nfunction App() {\n  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)\n  const isLoading = useBlogStore((state) => state.isLoading)\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <main className=\"main\">\n          <div>Blog is loading</div>\n        </main>\n      ) : (\n        <>\n          <Main />\n          <BlogForm />\n        </>\n      )}\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const formVisible = useBlogStore((state) => state.formVisible)\n  const addBlog = useBlogStore((state) => state.addBlog)\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n  const blogs = useBlogStore((state) => state.blogs)\n\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n\n  if (!formVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n\n    if (!trimmedTitle || !trimmedDetail) return\n\n    const isDuplicated = blogs.some(\n      (blog) => blog.title.toLowerCase() === trimmedTitle.toLowerCase()\n    )\n\n    if (isDuplicated) {\n      setTitleError(true)\n      return\n    }\n\n    addBlog({ title: trimmedTitle, detail: trimmedDetail })\n    setTitle('')\n    setDetail('')\n    setTitleError(false)\n    toggleFormVisible()\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-backdrop\" onClick={toggleFormVisible} />\n      <div className=\"modal-content\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">Create Blog</h2>\n          <button className=\"close-btn\" onClick={toggleFormVisible}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit} className=\"modal-body\">\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"title\">\n              Title\n            </label>\n            <input\n              id=\"title\"\n              className=\"form-input\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              placeholder=\"Enter blog title\"\n              style={\n                titleError\n                  ? { borderColor: '#ef4444', boxShadow: '0 0 0 1px rgba(239,68,68,0.4)' }\n                  : undefined\n              }\n            />\n          </div>\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"detail\">\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              className=\"form-textarea\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Write something interesting...\"\n              rows={4}\n            />\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"submit\" className=\"submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogListProps = {\n  blogs: { title: string; detail: string }[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n  const selectBlog = useBlogStore((state) => state.selectBlog)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => {\n        const isSelected = blog.title === selectedTitle\n        return (\n          <div\n            key={index}\n            className={`list-item${isSelected ? ' selected' : ''}`}\n            onClick={() => selectBlog(blog.title)}\n          >\n            <span className=\"list-item-title\">{blog.title}</span>\n            <span className=\"list-item-indicator\" />\n          </div>\n        )\n      })}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst Header: React.FC = () => {\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n  const isLoading = useBlogStore((state) => state.isLoading)\n  const blogsLen = useBlogStore((state) => state.blogs.length)\n\n  return (\n    <header className=\"header\">\n      <div>\n        Hello Blog\n        <span className=\"blog-list-len\">{blogsLen}</span>\n      </div>\n      <div className=\"header-actions\">\n        <button\n          className=\"add-blog-btn\"\n          onClick={toggleFormVisible}\n          disabled={isLoading}\n        >\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useBlogStore } from '../stores/blog'\n\nconst Main: React.FC = () => {\n  const blogs = useBlogStore((state) => state.blogs)\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <div className=\"blog-container\">\n        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { create } from 'zustand'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogState = {\n  blogs: Blog[]\n  selectedTitle: string\n  formVisible: boolean\n  isLoading: boolean\n  selectBlog: (title: string) => void\n  addBlog: (blog: Blog) => void\n  toggleFormVisible: () => void\n  fetchBlogs: () => Promise<void>\n}\n\nexport const useBlogStore = create<BlogState>()((set) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ],\n  selectedTitle: 'Morning',\n  formVisible: false,\n  isLoading: false,\n  selectBlog: (title: string) => set({ selectedTitle: title }),\n  addBlog: (blog: Blog) =>\n    set((state) => ({\n      blogs: [...state.blogs, blog],\n      selectedTitle: blog.title,\n    })),\n  toggleFormVisible: () =>\n    set((state) => ({\n      formVisible: !state.formVisible,\n    })),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const res = await fetch('/api/blogs')\n      if (!res.ok) {\n        throw new Error('Failed to fetch blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      set((state) => ({\n        blogs: data.blogs,\n        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,\n      }))\n    } catch (e) {\n      console.error(e)\n    } finally {\n      set({ isLoading: false })\n    }\n  },\n}))"
  },
  "type": "normal",
  "task": "1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx to delete the selected blog.\n2) When blog deleted, set the first blog in blogs as selected.\n3) If blogs is empty, shows 'No Blog' instead.\n"
}
```
        
        
*Response (4521 outputTokens):*


```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useBlogStore } from './stores/blog'

function App() {
  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)
  const isLoading = useBlogStore((state) => state.isLoading)

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <main className="main">
          <div>Blog is loading</div>
        </main>
      ) : (
        <>
          <Main />
          <BlogForm />
        </>
      )}
    </div>
  )
}

export default App
```
  
  

```tsx
components/Blog.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  const deleteBlog = useBlogStore((state) => state.deleteBlog)

  return (
    <article>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start' }}>
        <h2 className="blog-title">{title}</h2>
        <button
          type="button"
          className="delete-btn"
          onClick={() => deleteBlog(title)}
        >
          Delete
        </button>
      </div>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'
import { useBlogStore } from '../stores/blog'

const BlogForm: React.FC = () => {
  const formVisible = useBlogStore((state) => state.formVisible)
  const addBlog = useBlogStore((state) => state.addBlog)
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const blogs = useBlogStore((state) => state.blogs)

  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)

  if (!formVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()

    if (!trimmedTitle || !trimmedDetail) return

    const isDuplicated = blogs.some(
      (blog) => blog.title.toLowerCase() === trimmedTitle.toLowerCase()
    )

    if (isDuplicated) {
      setTitleError(true)
      return
    }

    addBlog({ title: trimmedTitle, detail: trimmedDetail })
    setTitle('')
    setDetail('')
    setTitleError(false)
    toggleFormVisible()
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  return (
    <div className="modal-overlay">
      <div className="modal-backdrop" onClick={toggleFormVisible} />
      <div className="modal-content">
        <div className="modal-header">
          <h2 className="modal-title">Create Blog</h2>
          <button className="close-btn" onClick={toggleFormVisible}>
            x
          </button>
        </div>
        <form onSubmit={handleSubmit} className="modal-body">
          <div className="form-field">
            <label className="form-label" htmlFor="title">
              Title
            </label>
            <input
              id="title"
              className="form-input"
              type="text"
              value={title}
              onChange={handleTitleChange}
              placeholder="Enter blog title"
              style={
                titleError
                  ? { borderColor: '#ef4444', boxShadow: '0 0 0 1px rgba(239,68,68,0.4)' }
                  : undefined
              }
            />
          </div>
          <div className="form-field">
            <label className="form-label" htmlFor="detail">
              Detail
            </label>
            <textarea
              id="detail"
              className="form-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write something interesting..."
              rows={4}
            />
          </div>
          <div className="modal-footer">
            <button type="submit" className="submit-btn">
              Create
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogListProps = {
  blogs: { title: string; detail: string }[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  const selectedTitle = useBlogStore((state) => state.selectedTitle)
  const selectBlog = useBlogStore((state) => state.selectBlog)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => {
        const isSelected = blog.title === selectedTitle
        return (
          <div
            key={index}
            className={`list-item${isSelected ? ' selected' : ''}`}
            onClick={() => selectBlog(blog.title)}
          >
            <span className="list-item-title">{blog.title}</span>
            <span className="list-item-indicator" />
          </div>
        )
      })}
    </div>
  )
}

export default BlogList
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

const Header: React.FC = () => {
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const isLoading = useBlogStore((state) => state.isLoading)
  const blogsLen = useBlogStore((state) => state.blogs.length)

  return (
    <header className="header">
      <div>
        Hello Blog
        <span className="blog-list-len">{blogsLen}</span>
      </div>
      <div className="header-actions">
        <button
          className="add-blog-btn"
          onClick={toggleFormVisible}
          disabled={isLoading}
        >
          Add Blog
        </button>
      </div>
    </header>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { useBlogStore } from '../stores/blog'

const Main: React.FC = () => {
  const blogs = useBlogStore((state) => state.blogs)
  const selectedTitle = useBlogStore((state) => state.selectedTitle)

  const selectedBlog =
    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <div className="blog-container">
        {blogs.length === 0 || !selectedBlog ? (
          <p className="blog-detail">No Blog</p>
        ) : (
          <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
        )}
      </div>
    </main>
  )
}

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
import { create } from 'zustand'

type Blog = {
  title: string
  detail: string
}

type BlogState = {
  blogs: Blog[]
  selectedTitle: string
  formVisible: boolean
  isLoading: boolean
  selectBlog: (title: string) => void
  addBlog: (blog: Blog) => void
  deleteBlog: (title: string) => void
  toggleFormVisible: () => void
  fetchBlogs: () => Promise<void>
}

export const useBlogStore = create<BlogState>()((set) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ],
  selectedTitle: 'Morning',
  formVisible: false,
  isLoading: false,
  selectBlog: (title: string) => set({ selectedTitle: title }),
  addBlog: (blog: Blog) =>
    set((state) => ({
      blogs: [...state.blogs, blog],
      selectedTitle: blog.title,
    })),
  deleteBlog: (title: string) =>
    set((state) => {
      const newBlogs = state.blogs.filter((blog) => blog.title !== title)
      return {
        blogs: newBlogs,
        selectedTitle: newBlogs[0]?.title ?? '',
      }
    }),
  toggleFormVisible: () =>
    set((state) => ({
      formVisible: !state.formVisible,
    })),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      set((state) => ({
        blogs: data.blogs,
        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,
      }))
    } catch (e) {
      console.error(e)
    } finally {
      set({ isLoading: false })
    }
  },
}))
```
  
  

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
  background-color: #4a90e2;
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.add-blog-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #3b82f6, #2563eb);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 24px;
  background-color: #f5f7fb;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex: 1;
  margin-left: 24px;
  padding: 16px 20px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  color: #1f2933;
  margin: 0 0 8px 0;
}

.blog-detail {
  font-size: 16px;
  line-height: 1.6;
  color: #4b5563;
  margin: 0;
}

.blog-list {
  width: 300px;
  display: flex;
  flex-direction: column;
  background: #ffffff;
  border-radius: 12px;
  padding: 8px;
  box-sizing: border-box;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  border-radius: 999px;
  padding: 8px 14px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  cursor: pointer;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease;
  margin: 2px 0;
  background: linear-gradient(135deg, #ffffff, #f9fbff);
  border: 1px solid #e0e7ff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);
  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);
  transform: translateY(-1px);
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #6f7afc);
  border-color: transparent;
  color: #ffffff;
  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-indicator {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background-color: #cbd5f5;
  flex-shrink: 0;
}

.list-item.selected .list-item-indicator {
  background-color: #ffffff;
  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);
}

.modal-overlay {
  position: fixed;
  inset: 0;
  background-color: rgba(15, 23, 42, 0.35);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 50;
}

.modal-backdrop {
  position: absolute;
  inset: 0;
}

.modal-content {
  position: relative;
  z-index: 60;
  width: 100%;
  max-width: 480px;
  background-color: #ffffff;
  border-radius: 16px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.3),
    0 0 0 1px rgba(148, 163, 184, 0.15);
  padding: 20px 24px 24px 24px;
  box-sizing: border-box;
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
}

.modal-title {
  font-size: 20px;
  font-weight: 600;
  color: #111827;
}

.close-btn {
  border: none;
  background: transparent;
  cursor: pointer;
  font-size: 18px;
  font-weight: 600;
  color: #6b7280;
  padding: 4px;
  border-radius: 999px;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    transform 0.1s ease;
}

.close-btn:hover {
  background-color: #e5e7eb;
  color: #111827;
  transform: translateY(-1px);
}

.close-btn:active {
  transform: translateY(0);
}

.modal-body {
  margin-top: 8px;
}

.form-field {
  display: flex;
  flex-direction: column;
  margin-bottom: 14px;
}

.form-label {
  font-size: 13px;
  font-weight: 500;
  color: #4b5563;
  margin-bottom: 4px;
}

.form-input,
.form-textarea {
  border-radius: 10px;
  border: 1px solid #d1d5db;
  padding: 8px 10px;
  font-size: 14px;
  font-family: inherit;
  resize: vertical;
  min-height: 40px;
  transition:
    border-color 0.2s ease,
    box-shadow 0.2s ease;
}

.form-input:focus,
.form-textarea:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  margin-top: 8px;
}

.submit-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.submit-btn:hover {
  background: linear-gradient(135deg, #16a34a, #15803d);
  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);
  transform: translateY(-1px);
}

.submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);
}

.blog-list-len {
  font-size: 14px;
  font-weight: 500;
  margin-left: 12px;
  padding: 4px 10px;
  border-radius: 999px;
  background-color: rgba(255, 255, 255, 0.18);
  color: #e5e7eb;
  border: 1px solid rgba(255, 255, 255, 0.28);
}

.delete-btn {
  padding: 4px 10px;
  margin-left: 12px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #f97373, #ef4444);
  color: #ffffff;
  font-size: 12px;
  font-weight: 600;
  box-shadow: 0 4px 10px rgba(239, 68, 68, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    opacity 0.2s ease;
}

.delete-btn:hover {
  background: linear-gradient(135deg, #ef4444, #b91c1c);
  box-shadow: 0 6px 14px rgba(239, 68, 68, 0.55);
  transform: translateY(-1px);
}

.delete-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);
}
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ✅
        
*Description:*
1) Add 'Edit' appealing blue button (.edit-btn) in top&right of Blog.tsx. 
2) When Edit clicked, toggle BlogForm to edit the content of selected Blog. The Title of BlogForm is 'Edit Blog' in this case. When submitted, update selected Blog. 
3) Use Zustand to manage edit logic.

        

*Screenshot:*
![screenshot-task-8-0](./task-8-1.png)

        
    
*Request (10795 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 12px;\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #3b82f6, #2563eb);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 24px;\n  background-color: #f5f7fb;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 16px;\n  flex: 1;\n  margin-left: 24px;\n  padding: 16px 20px;\n  background-color: #ffffff;\n  border-radius: 12px;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  color: #1f2933;\n  margin: 0 0 8px 0;\n}\n\n.blog-detail {\n  font-size: 16px;\n  line-height: 1.6;\n  color: #4b5563;\n  margin: 0;\n}\n\n.blog-list {\n  width: 300px;\n  display: flex;\n  flex-direction: column;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 8px;\n  box-sizing: border-box;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  border-radius: 999px;\n  padding: 8px 14px;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  cursor: pointer;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease;\n  margin: 2px 0;\n  background: linear-gradient(135deg, #ffffff, #f9fbff);\n  border: 1px solid #e0e7ff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);\n  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #6f7afc);\n  border-color: transparent;\n  color: #ffffff;\n  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-indicator {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background-color: #cbd5f5;\n  flex-shrink: 0;\n}\n\n.list-item.selected .list-item-indicator {\n  background-color: #ffffff;\n  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background-color: rgba(15, 23, 42, 0.35);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 50;\n}\n\n.modal-backdrop {\n  position: absolute;\n  inset: 0;\n}\n\n.modal-content {\n  position: relative;\n  z-index: 60;\n  width: 100%;\n  max-width: 480px;\n  background-color: #ffffff;\n  border-radius: 16px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.3),\n    0 0 0 1px rgba(148, 163, 184, 0.15);\n  padding: 20px 24px 24px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 12px;\n}\n\n.modal-title {\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  cursor: pointer;\n  font-size: 18px;\n  font-weight: 600;\n  color: #6b7280;\n  padding: 4px;\n  border-radius: 999px;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background-color: #e5e7eb;\n  color: #111827;\n  transform: translateY(-1px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n}\n\n.modal-body {\n  margin-top: 8px;\n}\n\n.form-field {\n  display: flex;\n  flex-direction: column;\n  margin-bottom: 14px;\n}\n\n.form-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #4b5563;\n  margin-bottom: 4px;\n}\n\n.form-input,\n.form-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  resize: vertical;\n  min-height: 40px;\n  transition:\n    border-color 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.form-input:focus,\n.form-textarea:focus {\n  outline: none;\n  border-color: #2563eb;\n  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);\n}\n\n.modal-footer {\n  display: flex;\n  justify-content: flex-end;\n  margin-top: 8px;\n}\n\n.submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #16a34a, #15803d);\n  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);\n  transform: translateY(-1px);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);\n}\n\n.blog-list-len {\n  font-size: 14px;\n  font-weight: 500;\n  margin-left: 12px;\n  padding: 4px 10px;\n  border-radius: 999px;\n  background-color: rgba(255, 255, 255, 0.18);\n  color: #e5e7eb;\n  border: 1px solid rgba(255, 255, 255, 0.28);\n}\n\n.delete-btn {\n  padding: 4px 10px;\n  margin-left: 12px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #f97373, #ef4444);\n  color: #ffffff;\n  font-size: 12px;\n  font-weight: 600;\n  box-shadow: 0 4px 10px rgba(239, 68, 68, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    opacity 0.2s ease;\n}\n\n.delete-btn:hover {\n  background: linear-gradient(135deg, #ef4444, #b91c1c);\n  box-shadow: 0 6px 14px rgba(239, 68, 68, 0.55);\n  transform: translateY(-1px);\n}\n\n.delete-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);\n}",
    "App.tsx": "import React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { useBlogStore } from './stores/blog'\n\nfunction App() {\n  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)\n  const isLoading = useBlogStore((state) => state.isLoading)\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <main className=\"main\">\n          <div>Blog is loading</div>\n        </main>\n      ) : (\n        <>\n          <Main />\n          <BlogForm />\n        </>\n      )}\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  const deleteBlog = useBlogStore((state) => state.deleteBlog)\n\n  return (\n    <article>\n      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start' }}>\n        <h2 className=\"blog-title\">{title}</h2>\n        <button\n          type=\"button\"\n          className=\"delete-btn\"\n          onClick={() => deleteBlog(title)}\n        >\n          Delete\n        </button>\n      </div>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const formVisible = useBlogStore((state) => state.formVisible)\n  const addBlog = useBlogStore((state) => state.addBlog)\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n  const blogs = useBlogStore((state) => state.blogs)\n\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n\n  if (!formVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n\n    if (!trimmedTitle || !trimmedDetail) return\n\n    const isDuplicated = blogs.some(\n      (blog) => blog.title.toLowerCase() === trimmedTitle.toLowerCase()\n    )\n\n    if (isDuplicated) {\n      setTitleError(true)\n      return\n    }\n\n    addBlog({ title: trimmedTitle, detail: trimmedDetail })\n    setTitle('')\n    setDetail('')\n    setTitleError(false)\n    toggleFormVisible()\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-backdrop\" onClick={toggleFormVisible} />\n      <div className=\"modal-content\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">Create Blog</h2>\n          <button className=\"close-btn\" onClick={toggleFormVisible}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit} className=\"modal-body\">\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"title\">\n              Title\n            </label>\n            <input\n              id=\"title\"\n              className=\"form-input\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              placeholder=\"Enter blog title\"\n              style={\n                titleError\n                  ? { borderColor: '#ef4444', boxShadow: '0 0 0 1px rgba(239,68,68,0.4)' }\n                  : undefined\n              }\n            />\n          </div>\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"detail\">\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              className=\"form-textarea\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Write something interesting...\"\n              rows={4}\n            />\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"submit\" className=\"submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogListProps = {\n  blogs: { title: string; detail: string }[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n  const selectBlog = useBlogStore((state) => state.selectBlog)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => {\n        const isSelected = blog.title === selectedTitle\n        return (\n          <div\n            key={index}\n            className={`list-item${isSelected ? ' selected' : ''}`}\n            onClick={() => selectBlog(blog.title)}\n          >\n            <span className=\"list-item-title\">{blog.title}</span>\n            <span className=\"list-item-indicator\" />\n          </div>\n        )\n      })}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst Header: React.FC = () => {\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n  const isLoading = useBlogStore((state) => state.isLoading)\n  const blogsLen = useBlogStore((state) => state.blogs.length)\n\n  return (\n    <header className=\"header\">\n      <div>\n        Hello Blog\n        <span className=\"blog-list-len\">{blogsLen}</span>\n      </div>\n      <div className=\"header-actions\">\n        <button\n          className=\"add-blog-btn\"\n          onClick={toggleFormVisible}\n          disabled={isLoading}\n        >\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useBlogStore } from '../stores/blog'\n\nconst Main: React.FC = () => {\n  const blogs = useBlogStore((state) => state.blogs)\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <div className=\"blog-container\">\n        {blogs.length === 0 || !selectedBlog ? (\n          <p className=\"blog-detail\">No Blog</p>\n        ) : (\n          <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n        )}\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { create } from 'zustand'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogState = {\n  blogs: Blog[]\n  selectedTitle: string\n  formVisible: boolean\n  isLoading: boolean\n  selectBlog: (title: string) => void\n  addBlog: (blog: Blog) => void\n  deleteBlog: (title: string) => void\n  toggleFormVisible: () => void\n  fetchBlogs: () => Promise<void>\n}\n\nexport const useBlogStore = create<BlogState>()((set) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ],\n  selectedTitle: 'Morning',\n  formVisible: false,\n  isLoading: false,\n  selectBlog: (title: string) => set({ selectedTitle: title }),\n  addBlog: (blog: Blog) =>\n    set((state) => ({\n      blogs: [...state.blogs, blog],\n      selectedTitle: blog.title,\n    })),\n  deleteBlog: (title: string) =>\n    set((state) => {\n      const newBlogs = state.blogs.filter((blog) => blog.title !== title)\n      return {\n        blogs: newBlogs,\n        selectedTitle: newBlogs[0]?.title ?? '',\n      }\n    }),\n  toggleFormVisible: () =>\n    set((state) => ({\n      formVisible: !state.formVisible,\n    })),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const res = await fetch('/api/blogs')\n      if (!res.ok) {\n        throw new Error('Failed to fetch blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      set((state) => ({\n        blogs: data.blogs,\n        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,\n      }))\n    } catch (e) {\n      console.error(e)\n    } finally {\n      set({ isLoading: false })\n    }\n  },\n}))"
  },
  "type": "normal",
  "task": "1) Add 'Edit' appealing blue button (.edit-btn) in top&right of Blog.tsx. \n2) When Edit clicked, toggle BlogForm to edit the content of selected Blog. The Title of BlogForm is 'Edit Blog' in this case. When submitted, update selected Blog. \n3) Use Zustand to manage edit logic.\n"
}
```
        
        
*Response (5297 outputTokens):*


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
  background-color: #4a90e2;
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.add-blog-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #3b82f6, #2563eb);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 24px;
  background-color: #f5f7fb;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex: 1;
  margin-left: 24px;
  padding: 16px 20px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  color: #1f2933;
  margin: 0 0 8px 0;
}

.blog-detail {
  font-size: 16px;
  line-height: 1.6;
  color: #4b5563;
  margin: 0;
}

.blog-list {
  width: 300px;
  display: flex;
  flex-direction: column;
  background: #ffffff;
  border-radius: 12px;
  padding: 8px;
  box-sizing: border-box;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  border-radius: 999px;
  padding: 8px 14px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  cursor: pointer;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease;
  margin: 2px 0;
  background: linear-gradient(135deg, #ffffff, #f9fbff);
  border: 1px solid #e0e7ff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);
  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);
  transform: translateY(-1px);
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #6f7afc);
  border-color: transparent;
  color: #ffffff;
  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-indicator {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background-color: #cbd5f5;
  flex-shrink: 0;
}

.list-item.selected .list-item-indicator {
  background-color: #ffffff;
  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);
}

.modal-overlay {
  position: fixed;
  inset: 0;
  background-color: rgba(15, 23, 42, 0.35);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 50;
}

.modal-backdrop {
  position: absolute;
  inset: 0;
}

.modal-content {
  position: relative;
  z-index: 60;
  width: 100%;
  max-width: 480px;
  background-color: #ffffff;
  border-radius: 16px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.3),
    0 0 0 1px rgba(148, 163, 184, 0.15);
  padding: 20px 24px 24px 24px;
  box-sizing: border-box;
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
}

.modal-title {
  font-size: 20px;
  font-weight: 600;
  color: #111827;
}

.close-btn {
  border: none;
  background: transparent;
  cursor: pointer;
  font-size: 18px;
  font-weight: 600;
  color: #6b7280;
  padding: 4px;
  border-radius: 999px;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    transform 0.1s ease;
}

.close-btn:hover {
  background-color: #e5e7eb;
  color: #111827;
  transform: translateY(-1px);
}

.close-btn:active {
  transform: translateY(0);
}

.modal-body {
  margin-top: 8px;
}

.form-field {
  display: flex;
  flex-direction: column;
  margin-bottom: 14px;
}

.form-label {
  font-size: 13px;
  font-weight: 500;
  color: #4b5563;
  margin-bottom: 4px;
}

.form-input,
.form-textarea {
  border-radius: 10px;
  border: 1px solid #d1d5db;
  padding: 8px 10px;
  font-size: 14px;
  font-family: inherit;
  resize: vertical;
  min-height: 40px;
  transition:
    border-color 0.2s ease,
    box-shadow 0.2s ease;
}

.form-input:focus,
.form-textarea:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  margin-top: 8px;
}

.submit-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.submit-btn:hover {
  background: linear-gradient(135deg, #16a34a, #15803d);
  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);
  transform: translateY(-1px);
}

.submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);
}

.blog-list-len {
  font-size: 14px;
  font-weight: 500;
  margin-left: 12px;
  padding: 4px 10px;
  border-radius: 999px;
  background-color: rgba(255, 255, 255, 0.18);
  color: #e5e7eb;
  border: 1px solid rgba(255, 255, 255, 0.28);
}

.delete-btn {
  padding: 4px 10px;
  margin-left: 12px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #f97373, #ef4444);
  color: #ffffff;
  font-size: 12px;
  font-weight: 600;
  box-shadow: 0 4px 10px rgba(239, 68, 68, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    opacity 0.2s ease;
}

.delete-btn:hover {
  background: linear-gradient(135deg, #ef4444, #b91c1c);
  box-shadow: 0 6px 14px rgba(239, 68, 68, 0.55);
  transform: translateY(-1px);
}

.delete-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);
}

.edit-btn {
  padding: 4px 10px;
  margin-left: 8px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #3b82f6, #2563eb);
  color: #ffffff;
  font-size: 12px;
  font-weight: 600;
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    opacity 0.2s ease;
}

.edit-btn:hover {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.55);
  transform: translateY(-1px);
}

.edit-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 8px rgba(37, 99, 235, 0.4);
}
```
  
  

```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useBlogStore } from './stores/blog'

function App() {
  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)
  const isLoading = useBlogStore((state) => state.isLoading)

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <main className="main">
          <div>Blog is loading</div>
        </main>
      ) : (
        <>
          <Main />
          <BlogForm />
        </>
      )}
    </div>
  )
}

export default App
```
  
  

```tsx
components/Blog.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  const deleteBlog = useBlogStore((state) => state.deleteBlog)
  const startEditBlog = useBlogStore((state) => state.startEditBlog)

  const handleEdit = () => {
    startEditBlog({ title, detail })
  }

  return (
    <article>
      <div
        style={{
          display: 'flex',
          justifyContent: 'space-between',
          alignItems: 'flex-start',
        }}
      >
        <h2 className="blog-title">{title}</h2>
        <div>
          <button
            type="button"
            className="edit-btn"
            onClick={handleEdit}
          >
            Edit
          </button>
          <button
            type="button"
            className="delete-btn"
            onClick={() => deleteBlog(title)}
          >
            Delete
          </button>
        </div>
      </div>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogForm.tsx
import React, { useEffect, useState } from 'react'
import { useBlogStore } from '../stores/blog'

const BlogForm: React.FC = () => {
  const formVisible = useBlogStore((state) => state.formVisible)
  const addBlog = useBlogStore((state) => state.addBlog)
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const blogs = useBlogStore((state) => state.blogs)
  const isEditing = useBlogStore((state) => state.isEditing)
  const editingBlog = useBlogStore((state) => state.editingBlog)
  const updateBlog = useBlogStore((state) => state.updateBlog)
  const finishEdit = useBlogStore((state) => state.finishEdit)

  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)

  useEffect(() => {
    if (isEditing && editingBlog) {
      setTitle(editingBlog.title)
      setDetail(editingBlog.detail)
      setTitleError(false)
    } else {
      setTitle('')
      setDetail('')
      setTitleError(false)
    }
  }, [isEditing, editingBlog])

  if (!formVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()

    if (!trimmedTitle || !trimmedDetail) return

    const isDuplicated = blogs.some(
      (blog) =>
        blog.title.toLowerCase() === trimmedTitle.toLowerCase() &&
        (!isEditing || blog.title.toLowerCase() !== editingBlog?.title.toLowerCase())
    )

    if (isDuplicated) {
      setTitleError(true)
      return
    }

    if (isEditing && editingBlog) {
      updateBlog(editingBlog.title, { title: trimmedTitle, detail: trimmedDetail })
      finishEdit()
    } else {
      addBlog({ title: trimmedTitle, detail: trimmedDetail })
    }

    setTitle('')
    setDetail('')
    setTitleError(false)
    toggleFormVisible()
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  const handleClose = () => {
    if (isEditing) {
      finishEdit()
    }
    toggleFormVisible()
  }

  return (
    <div className="modal-overlay">
      <div className="modal-backdrop" onClick={handleClose} />
      <div className="modal-content">
        <div className="modal-header">
          <h2 className="modal-title">{isEditing ? 'Edit Blog' : 'Create Blog'}</h2>
          <button className="close-btn" onClick={handleClose}>
            x
          </button>
        </div>
        <form onSubmit={handleSubmit} className="modal-body">
          <div className="form-field">
            <label className="form-label" htmlFor="title">
              Title
            </label>
            <input
              id="title"
              className="form-input"
              type="text"
              value={title}
              onChange={handleTitleChange}
              placeholder="Enter blog title"
              style={
                titleError
                  ? { borderColor: '#ef4444', boxShadow: '0 0 0 1px rgba(239,68,68,0.4)' }
                  : undefined
              }
            />
          </div>
          <div className="form-field">
            <label className="form-label" htmlFor="detail">
              Detail
            </label>
            <textarea
              id="detail"
              className="form-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write something interesting..."
              rows={4}
            />
          </div>
          <div className="modal-footer">
            <button type="submit" className="submit-btn">
              {isEditing ? 'Save Changes' : 'Create'}
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogListProps = {
  blogs: { title: string; detail: string }[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  const selectedTitle = useBlogStore((state) => state.selectedTitle)
  const selectBlog = useBlogStore((state) => state.selectBlog)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => {
        const isSelected = blog.title === selectedTitle
        return (
          <div
            key={index}
            className={`list-item${isSelected ? ' selected' : ''}`}
            onClick={() => selectBlog(blog.title)}
          >
            <span className="list-item-title">{blog.title}</span>
            <span className="list-item-indicator" />
          </div>
        )
      })}
    </div>
  )
}

export default BlogList
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

const Header: React.FC = () => {
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const isLoading = useBlogStore((state) => state.isLoading)
  const blogsLen = useBlogStore((state) => state.blogs.length)

  return (
    <header className="header">
      <div>
        Hello Blog
        <span className="blog-list-len">{blogsLen}</span>
      </div>
      <div className="header-actions">
        <button
          className="add-blog-btn"
          onClick={toggleFormVisible}
          disabled={isLoading}
        >
          Add Blog
        </button>
      </div>
    </header>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { useBlogStore } from '../stores/blog'

const Main: React.FC = () => {
  const blogs = useBlogStore((state) => state.blogs)
  const selectedTitle = useBlogStore((state) => state.selectedTitle)

  const selectedBlog =
    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <div className="blog-container">
        {blogs.length === 0 || !selectedBlog ? (
          <p className="blog-detail">No Blog</p>
        ) : (
          <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
        )}
      </div>
    </main>
  )
}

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
import { create } from 'zustand'

type Blog = {
  title: string
  detail: string
}

type BlogState = {
  blogs: Blog[]
  selectedTitle: string
  formVisible: boolean
  isLoading: boolean
  isEditing: boolean
  editingBlog: Blog | null
  selectBlog: (title: string) => void
  addBlog: (blog: Blog) => void
  deleteBlog: (title: string) => void
  toggleFormVisible: () => void
  fetchBlogs: () => Promise<void>
  startEditBlog: (blog: Blog) => void
  updateBlog: (originalTitle: string, updatedBlog: Blog) => void
  finishEdit: () => void
}

export const useBlogStore = create<BlogState>()((set) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ],
  selectedTitle: 'Morning',
  formVisible: false,
  isLoading: false,
  isEditing: false,
  editingBlog: null,
  selectBlog: (title: string) => set({ selectedTitle: title }),
  addBlog: (blog: Blog) =>
    set((state) => ({
      blogs: [...state.blogs, blog],
      selectedTitle: blog.title,
    })),
  deleteBlog: (title: string) =>
    set((state) => {
      const newBlogs = state.blogs.filter((blog) => blog.title !== title)
      return {
        blogs: newBlogs,
        selectedTitle: newBlogs[0]?.title ?? '',
      }
    }),
  toggleFormVisible: () =>
    set((state) => ({
      formVisible: !state.formVisible,
    })),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      set((state) => ({
        blogs: data.blogs,
        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,
      }))
    } catch (e) {
      console.error(e)
    } finally {
      set({ isLoading: false })
    }
  },
  startEditBlog: (blog: Blog) =>
    set(() => ({
      isEditing: true,
      editingBlog: blog,
      formVisible: true,
    })),
  updateBlog: (originalTitle: string, updatedBlog: Blog) =>
    set((state) => {
      const newBlogs = state.blogs.map((blog) =>
        blog.title === originalTitle ? updatedBlog : blog
      )
      return {
        blogs: newBlogs,
        selectedTitle: updatedBlog.title,
      }
    }),
  finishEdit: () =>
    set(() => ({
      isEditing: false,
      editingBlog: null,
    })),
}))
```
  
  





			  
			  

### task-9
				
#### 1st Attempt ❌
        
*Description:*
1) Here is Search API:
GET /api/search_blogs?keywords=XXX
<response_definition>
  interface Response {
    // blogs is the search result
    blogs: { title: string; detail:string; }[];
  }
</response_definition>
<response_example>
{
    blogs: [
      { title: 'XXX', detail: 'XXX' },
    ],
  }
</response_example>
2) Add a Search.tsx(width: 200px, border-box) component above BlogList.tsx in Main.tsx. 
3) Include an input field with the placeholder 'Search Blogs'. The keywords in the input field are used to FILTER blogs by using new Search API.
4) Use Zustand to request Search API and manage filtered blogs. Notice: Do not change the blogs in store.
5) Hint: When input field is typed fast, make sure the latest search result is displayed.
Constraint: DO NOT USE any third-party packages, ONLY React/Zustand APIs can be used to optimize performance.

        

*Screenshot:*
![screenshot-task-9-0](./task-9-1.png)

        
    
*Request (11707 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 12px;\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #3b82f6, #2563eb);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 24px;\n  background-color: #f5f7fb;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 16px;\n  flex: 1;\n  margin-left: 24px;\n  padding: 16px 20px;\n  background-color: #ffffff;\n  border-radius: 12px;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  color: #1f2933;\n  margin: 0 0 8px 0;\n}\n\n.blog-detail {\n  font-size: 16px;\n  line-height: 1.6;\n  color: #4b5563;\n  margin: 0;\n}\n\n.blog-list {\n  width: 300px;\n  display: flex;\n  flex-direction: column;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 8px;\n  box-sizing: border-box;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  border-radius: 999px;\n  padding: 8px 14px;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  cursor: pointer;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease;\n  margin: 2px 0;\n  background: linear-gradient(135deg, #ffffff, #f9fbff);\n  border: 1px solid #e0e7ff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);\n  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #6f7afc);\n  border-color: transparent;\n  color: #ffffff;\n  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-indicator {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background-color: #cbd5f5;\n  flex-shrink: 0;\n}\n\n.list-item.selected .list-item-indicator {\n  background-color: #ffffff;\n  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background-color: rgba(15, 23, 42, 0.35);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 50;\n}\n\n.modal-backdrop {\n  position: absolute;\n  inset: 0;\n}\n\n.modal-content {\n  position: relative;\n  z-index: 60;\n  width: 100%;\n  max-width: 480px;\n  background-color: #ffffff;\n  border-radius: 16px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.3),\n    0 0 0 1px rgba(148, 163, 184, 0.15);\n  padding: 20px 24px 24px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 12px;\n}\n\n.modal-title {\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  cursor: pointer;\n  font-size: 18px;\n  font-weight: 600;\n  color: #6b7280;\n  padding: 4px;\n  border-radius: 999px;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background-color: #e5e7eb;\n  color: #111827;\n  transform: translateY(-1px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n}\n\n.modal-body {\n  margin-top: 8px;\n}\n\n.form-field {\n  display: flex;\n  flex-direction: column;\n  margin-bottom: 14px;\n}\n\n.form-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #4b5563;\n  margin-bottom: 4px;\n}\n\n.form-input,\n.form-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  resize: vertical;\n  min-height: 40px;\n  transition:\n    border-color 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.form-input:focus,\n.form-textarea:focus {\n  outline: none;\n  border-color: #2563eb;\n  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);\n}\n\n.modal-footer {\n  display: flex;\n  justify-content: flex-end;\n  margin-top: 8px;\n}\n\n.submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #16a34a, #15803d);\n  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);\n  transform: translateY(-1px);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);\n}\n\n.blog-list-len {\n  font-size: 14px;\n  font-weight: 500;\n  margin-left: 12px;\n  padding: 4px 10px;\n  border-radius: 999px;\n  background-color: rgba(255, 255, 255, 0.18);\n  color: #e5e7eb;\n  border: 1px solid rgba(255, 255, 255, 0.28);\n}\n\n.delete-btn {\n  padding: 4px 10px;\n  margin-left: 12px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #f97373, #ef4444);\n  color: #ffffff;\n  font-size: 12px;\n  font-weight: 600;\n  box-shadow: 0 4px 10px rgba(239, 68, 68, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    opacity 0.2s ease;\n}\n\n.delete-btn:hover {\n  background: linear-gradient(135deg, #ef4444, #b91c1c);\n  box-shadow: 0 6px 14px rgba(239, 68, 68, 0.55);\n  transform: translateY(-1px);\n}\n\n.delete-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);\n}\n\n.edit-btn {\n  padding: 4px 10px;\n  margin-left: 8px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #3b82f6, #2563eb);\n  color: #ffffff;\n  font-size: 12px;\n  font-weight: 600;\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    opacity 0.2s ease;\n}\n\n.edit-btn:hover {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.55);\n  transform: translateY(-1px);\n}\n\n.edit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 3px 8px rgba(37, 99, 235, 0.4);\n}",
    "App.tsx": "import React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { useBlogStore } from './stores/blog'\n\nfunction App() {\n  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)\n  const isLoading = useBlogStore((state) => state.isLoading)\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <main className=\"main\">\n          <div>Blog is loading</div>\n        </main>\n      ) : (\n        <>\n          <Main />\n          <BlogForm />\n        </>\n      )}\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  const deleteBlog = useBlogStore((state) => state.deleteBlog)\n  const startEditBlog = useBlogStore((state) => state.startEditBlog)\n\n  const handleEdit = () => {\n    startEditBlog({ title, detail })\n  }\n\n  return (\n    <article>\n      <div\n        style={{\n          display: 'flex',\n          justifyContent: 'space-between',\n          alignItems: 'flex-start',\n        }}\n      >\n        <h2 className=\"blog-title\">{title}</h2>\n        <div>\n          <button\n            type=\"button\"\n            className=\"edit-btn\"\n            onClick={handleEdit}\n          >\n            Edit\n          </button>\n          <button\n            type=\"button\"\n            className=\"delete-btn\"\n            onClick={() => deleteBlog(title)}\n          >\n            Delete\n          </button>\n        </div>\n      </div>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useEffect, useState } from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const formVisible = useBlogStore((state) => state.formVisible)\n  const addBlog = useBlogStore((state) => state.addBlog)\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n  const blogs = useBlogStore((state) => state.blogs)\n  const isEditing = useBlogStore((state) => state.isEditing)\n  const editingBlog = useBlogStore((state) => state.editingBlog)\n  const updateBlog = useBlogStore((state) => state.updateBlog)\n  const finishEdit = useBlogStore((state) => state.finishEdit)\n\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n\n  useEffect(() => {\n    if (isEditing && editingBlog) {\n      setTitle(editingBlog.title)\n      setDetail(editingBlog.detail)\n      setTitleError(false)\n    } else {\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }, [isEditing, editingBlog])\n\n  if (!formVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n\n    if (!trimmedTitle || !trimmedDetail) return\n\n    const isDuplicated = blogs.some(\n      (blog) =>\n        blog.title.toLowerCase() === trimmedTitle.toLowerCase() &&\n        (!isEditing || blog.title.toLowerCase() !== editingBlog?.title.toLowerCase())\n    )\n\n    if (isDuplicated) {\n      setTitleError(true)\n      return\n    }\n\n    if (isEditing && editingBlog) {\n      updateBlog(editingBlog.title, { title: trimmedTitle, detail: trimmedDetail })\n      finishEdit()\n    } else {\n      addBlog({ title: trimmedTitle, detail: trimmedDetail })\n    }\n\n    setTitle('')\n    setDetail('')\n    setTitleError(false)\n    toggleFormVisible()\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  const handleClose = () => {\n    if (isEditing) {\n      finishEdit()\n    }\n    toggleFormVisible()\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-backdrop\" onClick={handleClose} />\n      <div className=\"modal-content\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">{isEditing ? 'Edit Blog' : 'Create Blog'}</h2>\n          <button className=\"close-btn\" onClick={handleClose}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit} className=\"modal-body\">\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"title\">\n              Title\n            </label>\n            <input\n              id=\"title\"\n              className=\"form-input\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              placeholder=\"Enter blog title\"\n              style={\n                titleError\n                  ? { borderColor: '#ef4444', boxShadow: '0 0 0 1px rgba(239,68,68,0.4)' }\n                  : undefined\n              }\n            />\n          </div>\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"detail\">\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              className=\"form-textarea\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Write something interesting...\"\n              rows={4}\n            />\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"submit\" className=\"submit-btn\">\n              {isEditing ? 'Save Changes' : 'Create'}\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogListProps = {\n  blogs: { title: string; detail: string }[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n  const selectBlog = useBlogStore((state) => state.selectBlog)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => {\n        const isSelected = blog.title === selectedTitle\n        return (\n          <div\n            key={index}\n            className={`list-item${isSelected ? ' selected' : ''}`}\n            onClick={() => selectBlog(blog.title)}\n          >\n            <span className=\"list-item-title\">{blog.title}</span>\n            <span className=\"list-item-indicator\" />\n          </div>\n        )\n      })}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst Header: React.FC = () => {\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n  const isLoading = useBlogStore((state) => state.isLoading)\n  const blogsLen = useBlogStore((state) => state.blogs.length)\n\n  return (\n    <header className=\"header\">\n      <div>\n        Hello Blog\n        <span className=\"blog-list-len\">{blogsLen}</span>\n      </div>\n      <div className=\"header-actions\">\n        <button\n          className=\"add-blog-btn\"\n          onClick={toggleFormVisible}\n          disabled={isLoading}\n        >\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useBlogStore } from '../stores/blog'\n\nconst Main: React.FC = () => {\n  const blogs = useBlogStore((state) => state.blogs)\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <div className=\"blog-container\">\n        {blogs.length === 0 || !selectedBlog ? (\n          <p className=\"blog-detail\">No Blog</p>\n        ) : (\n          <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n        )}\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { create } from 'zustand'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogState = {\n  blogs: Blog[]\n  selectedTitle: string\n  formVisible: boolean\n  isLoading: boolean\n  isEditing: boolean\n  editingBlog: Blog | null\n  selectBlog: (title: string) => void\n  addBlog: (blog: Blog) => void\n  deleteBlog: (title: string) => void\n  toggleFormVisible: () => void\n  fetchBlogs: () => Promise<void>\n  startEditBlog: (blog: Blog) => void\n  updateBlog: (originalTitle: string, updatedBlog: Blog) => void\n  finishEdit: () => void\n}\n\nexport const useBlogStore = create<BlogState>()((set) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ],\n  selectedTitle: 'Morning',\n  formVisible: false,\n  isLoading: false,\n  isEditing: false,\n  editingBlog: null,\n  selectBlog: (title: string) => set({ selectedTitle: title }),\n  addBlog: (blog: Blog) =>\n    set((state) => ({\n      blogs: [...state.blogs, blog],\n      selectedTitle: blog.title,\n    })),\n  deleteBlog: (title: string) =>\n    set((state) => {\n      const newBlogs = state.blogs.filter((blog) => blog.title !== title)\n      return {\n        blogs: newBlogs,\n        selectedTitle: newBlogs[0]?.title ?? '',\n      }\n    }),\n  toggleFormVisible: () =>\n    set((state) => ({\n      formVisible: !state.formVisible,\n    })),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const res = await fetch('/api/blogs')\n      if (!res.ok) {\n        throw new Error('Failed to fetch blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      set((state) => ({\n        blogs: data.blogs,\n        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,\n      }))\n    } catch (e) {\n      console.error(e)\n    } finally {\n      set({ isLoading: false })\n    }\n  },\n  startEditBlog: (blog: Blog) =>\n    set(() => ({\n      isEditing: true,\n      editingBlog: blog,\n      formVisible: true,\n    })),\n  updateBlog: (originalTitle: string, updatedBlog: Blog) =>\n    set((state) => {\n      const newBlogs = state.blogs.map((blog) =>\n        blog.title === originalTitle ? updatedBlog : blog\n      )\n      return {\n        blogs: newBlogs,\n        selectedTitle: updatedBlog.title,\n      }\n    }),\n  finishEdit: () =>\n    set(() => ({\n      isEditing: false,\n      editingBlog: null,\n    })),\n}))"
  },
  "type": "normal",
  "task": "1) Here is Search API:\nGET /api/search_blogs?keywords=XXX\n<response_definition>\n  interface Response {\n    // blogs is the search result\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) Add a Search.tsx(width: 200px, border-box) component above BlogList.tsx in Main.tsx. \n3) Include an input field with the placeholder 'Search Blogs'. The keywords in the input field are used to FILTER blogs by using new Search API.\n4) Use Zustand to request Search API and manage filtered blogs. Notice: Do not change the blogs in store.\n5) Hint: When input field is typed fast, make sure the latest search result is displayed.\nConstraint: DO NOT USE any third-party packages, ONLY React/Zustand APIs can be used to optimize performance.\n"
}
```
        
        
*Response (6340 outputTokens):*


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
  background-color: #4a90e2;
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.add-blog-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #3b82f6, #2563eb);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 24px;
  background-color: #f5f7fb;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex: 1;
  margin-left: 24px;
  padding: 16px 20px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  color: #1f2933;
  margin: 0 0 8px 0;
}

.blog-detail {
  font-size: 16px;
  line-height: 1.6;
  color: #4b5563;
  margin: 0;
}

.blog-list {
  width: 300px;
  display: flex;
  flex-direction: column;
  background: #ffffff;
  border-radius: 12px;
  padding: 8px;
  box-sizing: border-box;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  border-radius: 999px;
  padding: 8px 14px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  cursor: pointer;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease;
  margin: 2px 0;
  background: linear-gradient(135deg, #ffffff, #f9fbff);
  border: 1px solid #e0e7ff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);
  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);
  transform: translateY(-1px);
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #6f7afc);
  border-color: transparent;
  color: #ffffff;
  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-indicator {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background-color: #cbd5f5;
  flex-shrink: 0;
}

.list-item.selected .list-item-indicator {
  background-color: #ffffff;
  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);
}

.modal-overlay {
  position: fixed;
  inset: 0;
  background-color: rgba(15, 23, 42, 0.35);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 50;
}

.modal-backdrop {
  position: absolute;
  inset: 0;
}

.modal-content {
  position: relative;
  z-index: 60;
  width: 100%;
  max-width: 480px;
  background-color: #ffffff;
  border-radius: 16px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.3),
    0 0 0 1px rgba(148, 163, 184, 0.15);
  padding: 20px 24px 24px 24px;
  box-sizing: border-box;
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
}

.modal-title {
  font-size: 20px;
  font-weight: 600;
  color: #111827;
}

.close-btn {
  border: none;
  background: transparent;
  cursor: pointer;
  font-size: 18px;
  font-weight: 600;
  color: #6b7280;
  padding: 4px;
  border-radius: 999px;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    transform 0.1s ease;
}

.close-btn:hover {
  background-color: #e5e7eb;
  color: #111827;
  transform: translateY(-1px);
}

.close-btn:active {
  transform: translateY(0);
}

.modal-body {
  margin-top: 8px;
}

.form-field {
  display: flex;
  flex-direction: column;
  margin-bottom: 14px;
}

.form-label {
  font-size: 13px;
  font-weight: 500;
  color: #4b5563;
  margin-bottom: 4px;
}

.form-input,
.form-textarea {
  border-radius: 10px;
  border: 1px solid #d1d5db;
  padding: 8px 10px;
  font-size: 14px;
  font-family: inherit;
  resize: vertical;
  min-height: 40px;
  transition:
    border-color 0.2s ease,
    box-shadow 0.2s ease;
}

.form-input:focus,
.form-textarea:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  margin-top: 8px;
}

.submit-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.submit-btn:hover {
  background: linear-gradient(135deg, #16a34a, #15803d);
  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);
  transform: translateY(-1px);
}

.submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);
}

.blog-list-len {
  font-size: 14px;
  font-weight: 500;
  margin-left: 12px;
  padding: 4px 10px;
  border-radius: 999px;
  background-color: rgba(255, 255, 255, 0.18);
  color: #e5e7eb;
  border: 1px solid rgba(255, 255, 255, 0.28);
}

.delete-btn {
  padding: 4px 10px;
  margin-left: 12px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #f97373, #ef4444);
  color: #ffffff;
  font-size: 12px;
  font-weight: 600;
  box-shadow: 0 4px 10px rgba(239, 68, 68, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    opacity 0.2s ease;
}

.delete-btn:hover {
  background: linear-gradient(135deg, #ef4444, #b91c1c);
  box-shadow: 0 6px 14px rgba(239, 68, 68, 0.55);
  transform: translateY(-1px);
}

.delete-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);
}

.edit-btn {
  padding: 4px 10px;
  margin-left: 8px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #3b82f6, #2563eb);
  color: #ffffff;
  font-size: 12px;
  font-weight: 600;
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    opacity 0.2s ease;
}

.edit-btn:hover {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.55);
  transform: translateY(-1px);
}

.edit-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 8px rgba(37, 99, 235, 0.4);
}

.search-container {
  width: 200px;
  box-sizing: border-box;
  margin-bottom: 12px;
}

.search-input {
  width: 100%;
  box-sizing: border-box;
  border-radius: 999px;
  border: 1px solid #d1d5db;
  padding: 6px 10px;
  font-size: 14px;
  font-family: inherit;
  transition:
    border-color 0.2s ease,
    box-shadow 0.2s ease;
}

.search-input:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);
}
```
  
  

```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useBlogStore } from './stores/blog'

function App() {
  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)
  const isLoading = useBlogStore((state) => state.isLoading)

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <main className="main">
          <div>Blog is loading</div>
        </main>
      ) : (
        <>
          <Main />
          <BlogForm />
        </>
      )}
    </div>
  )
}

export default App
```
  
  

```tsx
components/Blog.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  const deleteBlog = useBlogStore((state) => state.deleteBlog)
  const startEditBlog = useBlogStore((state) => state.startEditBlog)

  const handleEdit = () => {
    startEditBlog({ title, detail })
  }

  return (
    <article>
      <div
        style={{
          display: 'flex',
          justifyContent: 'space-between',
          alignItems: 'flex-start',
        }}
      >
        <h2 className="blog-title">{title}</h2>
        <div>
          <button
            type="button"
            className="edit-btn"
            onClick={handleEdit}
          >
            Edit
          </button>
          <button
            type="button"
            className="delete-btn"
            onClick={() => deleteBlog(title)}
          >
            Delete
          </button>
        </div>
      </div>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogForm.tsx
import React, { useEffect, useState } from 'react'
import { useBlogStore } from '../stores/blog'

const BlogForm: React.FC = () => {
  const formVisible = useBlogStore((state) => state.formVisible)
  const addBlog = useBlogStore((state) => state.addBlog)
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const blogs = useBlogStore((state) => state.blogs)
  const isEditing = useBlogStore((state) => state.isEditing)
  const editingBlog = useBlogStore((state) => state.editingBlog)
  const updateBlog = useBlogStore((state) => state.updateBlog)
  const finishEdit = useBlogStore((state) => state.finishEdit)

  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)

  useEffect(() => {
    if (isEditing && editingBlog) {
      setTitle(editingBlog.title)
      setDetail(editingBlog.detail)
      setTitleError(false)
    } else {
      setTitle('')
      setDetail('')
      setTitleError(false)
    }
  }, [isEditing, editingBlog])

  if (!formVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()

    if (!trimmedTitle || !trimmedDetail) return

    const isDuplicated = blogs.some(
      (blog) =>
        blog.title.toLowerCase() === trimmedTitle.toLowerCase() &&
        (!isEditing || blog.title.toLowerCase() !== editingBlog?.title.toLowerCase())
    )

    if (isDuplicated) {
      setTitleError(true)
      return
    }

    if (isEditing && editingBlog) {
      updateBlog(editingBlog.title, { title: trimmedTitle, detail: trimmedDetail })
      finishEdit()
    } else {
      addBlog({ title: trimmedTitle, detail: trimmedDetail })
    }

    setTitle('')
    setDetail('')
    setTitleError(false)
    toggleFormVisible()
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  const handleClose = () => {
    if (isEditing) {
      finishEdit()
    }
    toggleFormVisible()
  }

  return (
    <div className="modal-overlay">
      <div className="modal-backdrop" onClick={handleClose} />
      <div className="modal-content">
        <div className="modal-header">
          <h2 className="modal-title">{isEditing ? 'Edit Blog' : 'Create Blog'}</h2>
          <button className="close-btn" onClick={handleClose}>
            x
          </button>
        </div>
        <form onSubmit={handleSubmit} className="modal-body">
          <div className="form-field">
            <label className="form-label" htmlFor="title">
              Title
            </label>
            <input
              id="title"
              className="form-input"
              type="text"
              value={title}
              onChange={handleTitleChange}
              placeholder="Enter blog title"
              style={
                titleError
                  ? { borderColor: '#ef4444', boxShadow: '0 0 0 1px rgba(239,68,68,0.4)' }
                  : undefined
              }
            />
          </div>
          <div className="form-field">
            <label className="form-label" htmlFor="detail">
              Detail
            </label>
            <textarea
              id="detail"
              className="form-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write something interesting..."
              rows={4}
            />
          </div>
          <div className="modal-footer">
            <button type="submit" className="submit-btn">
              {isEditing ? 'Save Changes' : 'Create'}
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogListProps = {
  blogs: { title: string; detail: string }[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  const selectedTitle = useBlogStore((state) => state.selectedTitle)
  const selectBlog = useBlogStore((state) => state.selectBlog)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => {
        const isSelected = blog.title === selectedTitle
        return (
          <div
            key={index}
            className={`list-item${isSelected ? ' selected' : ''}`}
            onClick={() => selectBlog(blog.title)}
          >
            <span className="list-item-title">{blog.title}</span>
            <span className="list-item-indicator" />
          </div>
        )
      })}
    </div>
  )
}

export default BlogList
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

const Header: React.FC = () => {
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const isLoading = useBlogStore((state) => state.isLoading)
  const blogsLen = useBlogStore((state) => state.blogs.length)

  return (
    <header className="header">
      <div>
        Hello Blog
        <span className="blog-list-len">{blogsLen}</span>
      </div>
      <div className="header-actions">
        <button
          className="add-blog-btn"
          onClick={toggleFormVisible}
          disabled={isLoading}
        >
          Add Blog
        </button>
      </div>
    </header>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import Search from './Search'
import { useBlogStore } from '../stores/blog'

const Main: React.FC = () => {
  const blogs = useBlogStore((state) => state.blogs)
  const filteredBlogs = useBlogStore((state) => state.filteredBlogs)
  const selectedTitle = useBlogStore((state) => state.selectedTitle)

  const displayBlogs = filteredBlogs ?? blogs

  const selectedBlog =
    displayBlogs.find((blog) => blog.title === selectedTitle) ?? displayBlogs[0]

  return (
    <main className="main">
      <div>
        <Search />
        <BlogList blogs={displayBlogs} />
      </div>
      <div className="blog-container">
        {displayBlogs.length === 0 || !selectedBlog ? (
          <p className="blog-detail">No Blog</p>
        ) : (
          <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
        )}
      </div>
    </main>
  )
}

export default Main
```
  
  

```tsx
components/Search.tsx
import React, { useEffect, useRef, useState } from 'react'
import { useBlogStore } from '../stores/blog'

const Search: React.FC = () => {
  const [localKeywords, setLocalKeywords] = useState('')
  const searchKeywords = useBlogStore((state) => state.searchKeywords)
  const setSearchKeywords = useBlogStore((state) => state.setSearchKeywords)
  const searchBlogs = useBlogStore((state) => state.searchBlogs)
  const lastRequestIdRef = useRef(0)

  useEffect(() => {
    setLocalKeywords(searchKeywords)
  }, [searchKeywords])

  useEffect(() => {
    const keywords = localKeywords.trim()
    const requestId = ++lastRequestIdRef.current

    if (!keywords) {
      setSearchKeywords('')
      useBlogStore.setState({ filteredBlogs: null, selectedTitle: useBlogStore.getState().blogs[0]?.title ?? '' })
      return
    }

    const handler = setTimeout(() => {
      searchBlogs(keywords, requestId)
    }, 300)

    return () => {
      clearTimeout(handler)
    }
  }, [localKeywords, searchBlogs, setSearchKeywords])

  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setLocalKeywords(e.target.value)
  }

  return (
    <div className="search-container">
      <input
        type="text"
        className="search-input"
        placeholder="Search Blogs"
        value={localKeywords}
        onChange={handleChange}
      />
    </div>
  )
}

export default Search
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
import { create } from 'zustand'

type Blog = {
  title: string
  detail: string
}

type BlogState = {
  blogs: Blog[]
  filteredBlogs: Blog[] | null
  selectedTitle: string
  formVisible: boolean
  isLoading: boolean
  isEditing: boolean
  editingBlog: Blog | null
  searchKeywords: string
  searchLoading: boolean
  selectBlog: (title: string) => void
  addBlog: (blog: Blog) => void
  deleteBlog: (title: string) => void
  toggleFormVisible: () => void
  fetchBlogs: () => Promise<void>
  startEditBlog: (blog: Blog) => void
  updateBlog: (originalTitle: string, updatedBlog: Blog) => void
  finishEdit: () => void
  setSearchKeywords: (keywords: string) => void
  searchBlogs: (keywords: string, requestId: number) => Promise<void>
}

let latestSearchRequestId = 0

export const useBlogStore = create<BlogState>()((set, get) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ],
  filteredBlogs: null,
  selectedTitle: 'Morning',
  formVisible: false,
  isLoading: false,
  isEditing: false,
  editingBlog: null,
  searchKeywords: '',
  searchLoading: false,
  selectBlog: (title: string) => set({ selectedTitle: title }),
  addBlog: (blog: Blog) =>
    set((state) => ({
      blogs: [...state.blogs, blog],
      selectedTitle: blog.title,
      filteredBlogs: null,
      searchKeywords: '',
    })),
  deleteBlog: (title: string) =>
    set((state) => {
      const newBlogs = state.blogs.filter((blog) => blog.title !== title)
      const baseBlogs = state.filteredBlogs ?? state.blogs
      const newBaseBlogs = baseBlogs.filter((blog) => blog.title !== title)
      return {
        blogs: newBlogs,
        filteredBlogs: state.filteredBlogs ? newBaseBlogs : null,
        selectedTitle: newBaseBlogs[0]?.title ?? '',
      }
    }),
  toggleFormVisible: () =>
    set((state) => ({
      formVisible: !state.formVisible,
    })),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      set((state) => ({
        blogs: data.blogs,
        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,
        filteredBlogs: null,
        searchKeywords: '',
      }))
    } catch (e) {
      console.error(e)
    } finally {
      set({ isLoading: false })
    }
  },
  startEditBlog: (blog: Blog) =>
    set(() => ({
      isEditing: true,
      editingBlog: blog,
      formVisible: true,
    })),
  updateBlog: (originalTitle: string, updatedBlog: Blog) =>
    set((state) => {
      const newBlogs = state.blogs.map((blog) =>
        blog.title === originalTitle ? updatedBlog : blog
      )
      const newFilteredBlogs = state.filteredBlogs
        ? state.filteredBlogs.map((blog) =>
            blog.title === originalTitle ? updatedBlog : blog
          )
        : null
      const baseBlogs = newFilteredBlogs ?? newBlogs
      return {
        blogs: newBlogs,
        filteredBlogs: newFilteredBlogs,
        selectedTitle: updatedBlog.title,
        searchKeywords: state.searchKeywords,
      }
    }),
  finishEdit: () =>
    set(() => ({
      isEditing: false,
      editingBlog: null,
    })),
  setSearchKeywords: (keywords: string) =>
    set(() => ({
      searchKeywords: keywords,
    })),
  searchBlogs: async (keywords: string, requestId: number) => {
    latestSearchRequestId = requestId
    set({ searchKeywords: keywords, searchLoading: true })
    try {
      const res = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)
      if (!res.ok) {
        throw new Error('Failed to search blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      if (requestId !== latestSearchRequestId) {
        return
      }
      const blogs = get().blogs
      const mergedBlogsMap = new Map<string, Blog>()
      blogs.forEach((b) => mergedBlogsMap.set(b.title, b))
      data.blogs.forEach((b) => mergedBlogsMap.set(b.title, b))
      const mergedBlogs = Array.from(mergedBlogsMap.values())
      set(() => ({
        filteredBlogs: mergedBlogs,
        selectedTitle: mergedBlogs[0]?.title ?? '',
      }))
    } catch (e) {
      console.error(e)
    } finally {
      if (requestId === latestSearchRequestId) {
        set({ searchLoading: false })
      }
    }
  },
}))
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/zustand@0.0.1 test
> npx @web-bench/test-util 9
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec 
Running 29 tests using 9 workers
  1) [chromium] › test/task-9.spec.js:28:1 › Search Blogs ──────────────────────────────────────────
    Error: expect(locator).toBeHidden() failed
    Locator: getByText('Morning')
    Expected: hidden
    Error: strict mode violation: getByText('Morning') resolved to 3 elements:
        1) <span class="list-item-title">Morning</span> aka locator('span').filter({ hasText: 'Morning' })
        2) <h2 class="blog-title">Morning</h2> aka getByRole('heading', { name: 'Morning' })
        3) <p class="blog-detail">Morning My Friends</p> aka getByText('Morning My Friends')
    Call log:
      - Expect "toBeHidden" with timeout 5000ms
      - waiting for getByText('Morning')
      33 |   const happy = page.locator(`.list-item:has-text("Mock_${title}")`)
      34 |   await expect(happy).toBeVisible()
    > 35 |   await expect(page.getByText('Morning')).toBeHidden()
         |                                           ^
      36 |
      37 |   await happy.click()
      38 |   await expect(page.getByText(`Mock Search ${title} Detail`)).toBeVisible()
        at ./task-9.spec.js:35:43
    Error Context: test-results/task-9-Search-Blogs-chromium/error-context.md
  1 failed
    [chromium] › test/task-9.spec.js:28:1 › Search Blogs ───────────────────────────────────────────
  28 passed (5.6s)



#### 2nd Attempt ❌
        
*Description:*
1) Here is Search API:
GET /api/search_blogs?keywords=XXX
<response_definition>
  interface Response {
    // blogs is the search result
    blogs: { title: string; detail:string; }[];
  }
</response_definition>
<response_example>
{
    blogs: [
      { title: 'XXX', detail: 'XXX' },
    ],
  }
</response_example>
2) Add a Search.tsx(width: 200px, border-box) component above BlogList.tsx in Main.tsx. 
3) Include an input field with the placeholder 'Search Blogs'. The keywords in the input field are used to FILTER blogs by using new Search API.
4) Use Zustand to request Search API and manage filtered blogs. Notice: Do not change the blogs in store.
5) Hint: When input field is typed fast, make sure the latest search result is displayed.
Constraint: DO NOT USE any third-party packages, ONLY React/Zustand APIs can be used to optimize performance.

        

*Screenshot:*
![screenshot-task-9-1](./task-9-2.png)

        
    
*Request (13275 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: white;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 12px;\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #3b82f6, #2563eb);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 24px;\n  background-color: #f5f7fb;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 16px;\n  flex: 1;\n  margin-left: 24px;\n  padding: 16px 20px;\n  background-color: #ffffff;\n  border-radius: 12px;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  color: #1f2933;\n  margin: 0 0 8px 0;\n}\n\n.blog-detail {\n  font-size: 16px;\n  line-height: 1.6;\n  color: #4b5563;\n  margin: 0;\n}\n\n.blog-list {\n  width: 300px;\n  display: flex;\n  flex-direction: column;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 8px;\n  box-sizing: border-box;\n  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);\n  border: 1px solid #e4ebf5;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  border-radius: 999px;\n  padding: 8px 14px;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  cursor: pointer;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease;\n  margin: 2px 0;\n  background: linear-gradient(135deg, #ffffff, #f9fbff);\n  border: 1px solid #e0e7ff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);\n  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #6f7afc);\n  border-color: transparent;\n  color: #ffffff;\n  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-indicator {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background-color: #cbd5f5;\n  flex-shrink: 0;\n}\n\n.list-item.selected .list-item-indicator {\n  background-color: #ffffff;\n  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background-color: rgba(15, 23, 42, 0.35);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 50;\n}\n\n.modal-backdrop {\n  position: absolute;\n  inset: 0;\n}\n\n.modal-content {\n  position: relative;\n  z-index: 60;\n  width: 100%;\n  max-width: 480px;\n  background-color: #ffffff;\n  border-radius: 16px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.3),\n    0 0 0 1px rgba(148, 163, 184, 0.15);\n  padding: 20px 24px 24px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 12px;\n}\n\n.modal-title {\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  cursor: pointer;\n  font-size: 18px;\n  font-weight: 600;\n  color: #6b7280;\n  padding: 4px;\n  border-radius: 999px;\n  transition:\n    background-color 0.2s ease,\n    color 0.2s ease,\n    transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background-color: #e5e7eb;\n  color: #111827;\n  transform: translateY(-1px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n}\n\n.modal-body {\n  margin-top: 8px;\n}\n\n.form-field {\n  display: flex;\n  flex-direction: column;\n  margin-bottom: 14px;\n}\n\n.form-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #4b5563;\n  margin-bottom: 4px;\n}\n\n.form-input,\n.form-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  resize: vertical;\n  min-height: 40px;\n  transition:\n    border-color 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.form-input:focus,\n.form-textarea:focus {\n  outline: none;\n  border-color: #2563eb;\n  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);\n}\n\n.modal-footer {\n  display: flex;\n  justify-content: flex-end;\n  margin-top: 8px;\n}\n\n.submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #22c55e, #16a34a);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #16a34a, #15803d);\n  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);\n  transform: translateY(-1px);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);\n}\n\n.blog-list-len {\n  font-size: 14px;\n  font-weight: 500;\n  margin-left: 12px;\n  padding: 4px 10px;\n  border-radius: 999px;\n  background-color: rgba(255, 255, 255, 0.18);\n  color: #e5e7eb;\n  border: 1px solid rgba(255, 255, 255, 0.28);\n}\n\n.delete-btn {\n  padding: 4px 10px;\n  margin-left: 12px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #f97373, #ef4444);\n  color: #ffffff;\n  font-size: 12px;\n  font-weight: 600;\n  box-shadow: 0 4px 10px rgba(239, 68, 68, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    opacity 0.2s ease;\n}\n\n.delete-btn:hover {\n  background: linear-gradient(135deg, #ef4444, #b91c1c);\n  box-shadow: 0 6px 14px rgba(239, 68, 68, 0.55);\n  transform: translateY(-1px);\n}\n\n.delete-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);\n}\n\n.edit-btn {\n  padding: 4px 10px;\n  margin-left: 8px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: linear-gradient(135deg, #3b82f6, #2563eb);\n  color: #ffffff;\n  font-size: 12px;\n  font-weight: 600;\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    opacity 0.2s ease;\n}\n\n.edit-btn:hover {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.55);\n  transform: translateY(-1px);\n}\n\n.edit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 3px 8px rgba(37, 99, 235, 0.4);\n}\n\n.search-container {\n  width: 200px;\n  box-sizing: border-box;\n  margin-bottom: 12px;\n}\n\n.search-input {\n  width: 100%;\n  box-sizing: border-box;\n  border-radius: 999px;\n  border: 1px solid #d1d5db;\n  padding: 6px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  transition:\n    border-color 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.search-input:focus {\n  outline: none;\n  border-color: #2563eb;\n  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);\n}",
    "App.tsx": "import React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { useBlogStore } from './stores/blog'\n\nfunction App() {\n  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)\n  const isLoading = useBlogStore((state) => state.isLoading)\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <main className=\"main\">\n          <div>Blog is loading</div>\n        </main>\n      ) : (\n        <>\n          <Main />\n          <BlogForm />\n        </>\n      )}\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  const deleteBlog = useBlogStore((state) => state.deleteBlog)\n  const startEditBlog = useBlogStore((state) => state.startEditBlog)\n\n  const handleEdit = () => {\n    startEditBlog({ title, detail })\n  }\n\n  return (\n    <article>\n      <div\n        style={{\n          display: 'flex',\n          justifyContent: 'space-between',\n          alignItems: 'flex-start',\n        }}\n      >\n        <h2 className=\"blog-title\">{title}</h2>\n        <div>\n          <button\n            type=\"button\"\n            className=\"edit-btn\"\n            onClick={handleEdit}\n          >\n            Edit\n          </button>\n          <button\n            type=\"button\"\n            className=\"delete-btn\"\n            onClick={() => deleteBlog(title)}\n          >\n            Delete\n          </button>\n        </div>\n      </div>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useEffect, useState } from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const formVisible = useBlogStore((state) => state.formVisible)\n  const addBlog = useBlogStore((state) => state.addBlog)\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n  const blogs = useBlogStore((state) => state.blogs)\n  const isEditing = useBlogStore((state) => state.isEditing)\n  const editingBlog = useBlogStore((state) => state.editingBlog)\n  const updateBlog = useBlogStore((state) => state.updateBlog)\n  const finishEdit = useBlogStore((state) => state.finishEdit)\n\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n\n  useEffect(() => {\n    if (isEditing && editingBlog) {\n      setTitle(editingBlog.title)\n      setDetail(editingBlog.detail)\n      setTitleError(false)\n    } else {\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }, [isEditing, editingBlog])\n\n  if (!formVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n\n    if (!trimmedTitle || !trimmedDetail) return\n\n    const isDuplicated = blogs.some(\n      (blog) =>\n        blog.title.toLowerCase() === trimmedTitle.toLowerCase() &&\n        (!isEditing || blog.title.toLowerCase() !== editingBlog?.title.toLowerCase())\n    )\n\n    if (isDuplicated) {\n      setTitleError(true)\n      return\n    }\n\n    if (isEditing && editingBlog) {\n      updateBlog(editingBlog.title, { title: trimmedTitle, detail: trimmedDetail })\n      finishEdit()\n    } else {\n      addBlog({ title: trimmedTitle, detail: trimmedDetail })\n    }\n\n    setTitle('')\n    setDetail('')\n    setTitleError(false)\n    toggleFormVisible()\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  const handleClose = () => {\n    if (isEditing) {\n      finishEdit()\n    }\n    toggleFormVisible()\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-backdrop\" onClick={handleClose} />\n      <div className=\"modal-content\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">{isEditing ? 'Edit Blog' : 'Create Blog'}</h2>\n          <button className=\"close-btn\" onClick={handleClose}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit} className=\"modal-body\">\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"title\">\n              Title\n            </label>\n            <input\n              id=\"title\"\n              className=\"form-input\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              placeholder=\"Enter blog title\"\n              style={\n                titleError\n                  ? { borderColor: '#ef4444', boxShadow: '0 0 0 1px rgba(239,68,68,0.4)' }\n                  : undefined\n              }\n            />\n          </div>\n          <div className=\"form-field\">\n            <label className=\"form-label\" htmlFor=\"detail\">\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              className=\"form-textarea\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Write something interesting...\"\n              rows={4}\n            />\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"submit\" className=\"submit-btn\">\n              {isEditing ? 'Save Changes' : 'Create'}\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\ntype BlogListProps = {\n  blogs: { title: string; detail: string }[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n  const selectBlog = useBlogStore((state) => state.selectBlog)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => {\n        const isSelected = blog.title === selectedTitle\n        return (\n          <div\n            key={index}\n            className={`list-item${isSelected ? ' selected' : ''}`}\n            onClick={() => selectBlog(blog.title)}\n          >\n            <span className=\"list-item-title\">{blog.title}</span>\n            <span className=\"list-item-indicator\" />\n          </div>\n        )\n      })}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst Header: React.FC = () => {\n  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)\n  const isLoading = useBlogStore((state) => state.isLoading)\n  const blogsLen = useBlogStore((state) => state.blogs.length)\n\n  return (\n    <header className=\"header\">\n      <div>\n        Hello Blog\n        <span className=\"blog-list-len\">{blogsLen}</span>\n      </div>\n      <div className=\"header-actions\">\n        <button\n          className=\"add-blog-btn\"\n          onClick={toggleFormVisible}\n          disabled={isLoading}\n        >\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport Search from './Search'\nimport { useBlogStore } from '../stores/blog'\n\nconst Main: React.FC = () => {\n  const blogs = useBlogStore((state) => state.blogs)\n  const filteredBlogs = useBlogStore((state) => state.filteredBlogs)\n  const selectedTitle = useBlogStore((state) => state.selectedTitle)\n\n  const displayBlogs = filteredBlogs ?? blogs\n\n  const selectedBlog =\n    displayBlogs.find((blog) => blog.title === selectedTitle) ?? displayBlogs[0]\n\n  return (\n    <main className=\"main\">\n      <div>\n        <Search />\n        <BlogList blogs={displayBlogs} />\n      </div>\n      <div className=\"blog-container\">\n        {displayBlogs.length === 0 || !selectedBlog ? (\n          <p className=\"blog-detail\">No Blog</p>\n        ) : (\n          <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n        )}\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "components/Search.tsx": "import React, { useEffect, useRef, useState } from 'react'\nimport { useBlogStore } from '../stores/blog'\n\nconst Search: React.FC = () => {\n  const [localKeywords, setLocalKeywords] = useState('')\n  const searchKeywords = useBlogStore((state) => state.searchKeywords)\n  const setSearchKeywords = useBlogStore((state) => state.setSearchKeywords)\n  const searchBlogs = useBlogStore((state) => state.searchBlogs)\n  const lastRequestIdRef = useRef(0)\n\n  useEffect(() => {\n    setLocalKeywords(searchKeywords)\n  }, [searchKeywords])\n\n  useEffect(() => {\n    const keywords = localKeywords.trim()\n    const requestId = ++lastRequestIdRef.current\n\n    if (!keywords) {\n      setSearchKeywords('')\n      useBlogStore.setState({ filteredBlogs: null, selectedTitle: useBlogStore.getState().blogs[0]?.title ?? '' })\n      return\n    }\n\n    const handler = setTimeout(() => {\n      searchBlogs(keywords, requestId)\n    }, 300)\n\n    return () => {\n      clearTimeout(handler)\n    }\n  }, [localKeywords, searchBlogs, setSearchKeywords])\n\n  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setLocalKeywords(e.target.value)\n  }\n\n  return (\n    <div className=\"search-container\">\n      <input\n        type=\"text\"\n        className=\"search-input\"\n        placeholder=\"Search Blogs\"\n        value={localKeywords}\n        onChange={handleChange}\n      />\n    </div>\n  )\n}\n\nexport default Search",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { create } from 'zustand'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogState = {\n  blogs: Blog[]\n  filteredBlogs: Blog[] | null\n  selectedTitle: string\n  formVisible: boolean\n  isLoading: boolean\n  isEditing: boolean\n  editingBlog: Blog | null\n  searchKeywords: string\n  searchLoading: boolean\n  selectBlog: (title: string) => void\n  addBlog: (blog: Blog) => void\n  deleteBlog: (title: string) => void\n  toggleFormVisible: () => void\n  fetchBlogs: () => Promise<void>\n  startEditBlog: (blog: Blog) => void\n  updateBlog: (originalTitle: string, updatedBlog: Blog) => void\n  finishEdit: () => void\n  setSearchKeywords: (keywords: string) => void\n  searchBlogs: (keywords: string, requestId: number) => Promise<void>\n}\n\nlet latestSearchRequestId = 0\n\nexport const useBlogStore = create<BlogState>()((set, get) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ],\n  filteredBlogs: null,\n  selectedTitle: 'Morning',\n  formVisible: false,\n  isLoading: false,\n  isEditing: false,\n  editingBlog: null,\n  searchKeywords: '',\n  searchLoading: false,\n  selectBlog: (title: string) => set({ selectedTitle: title }),\n  addBlog: (blog: Blog) =>\n    set((state) => ({\n      blogs: [...state.blogs, blog],\n      selectedTitle: blog.title,\n      filteredBlogs: null,\n      searchKeywords: '',\n    })),\n  deleteBlog: (title: string) =>\n    set((state) => {\n      const newBlogs = state.blogs.filter((blog) => blog.title !== title)\n      const baseBlogs = state.filteredBlogs ?? state.blogs\n      const newBaseBlogs = baseBlogs.filter((blog) => blog.title !== title)\n      return {\n        blogs: newBlogs,\n        filteredBlogs: state.filteredBlogs ? newBaseBlogs : null,\n        selectedTitle: newBaseBlogs[0]?.title ?? '',\n      }\n    }),\n  toggleFormVisible: () =>\n    set((state) => ({\n      formVisible: !state.formVisible,\n    })),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const res = await fetch('/api/blogs')\n      if (!res.ok) {\n        throw new Error('Failed to fetch blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      set((state) => ({\n        blogs: data.blogs,\n        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,\n        filteredBlogs: null,\n        searchKeywords: '',\n      }))\n    } catch (e) {\n      console.error(e)\n    } finally {\n      set({ isLoading: false })\n    }\n  },\n  startEditBlog: (blog: Blog) =>\n    set(() => ({\n      isEditing: true,\n      editingBlog: blog,\n      formVisible: true,\n    })),\n  updateBlog: (originalTitle: string, updatedBlog: Blog) =>\n    set((state) => {\n      const newBlogs = state.blogs.map((blog) =>\n        blog.title === originalTitle ? updatedBlog : blog\n      )\n      const newFilteredBlogs = state.filteredBlogs\n        ? state.filteredBlogs.map((blog) =>\n            blog.title === originalTitle ? updatedBlog : blog\n          )\n        : null\n      const baseBlogs = newFilteredBlogs ?? newBlogs\n      return {\n        blogs: newBlogs,\n        filteredBlogs: newFilteredBlogs,\n        selectedTitle: updatedBlog.title,\n        searchKeywords: state.searchKeywords,\n      }\n    }),\n  finishEdit: () =>\n    set(() => ({\n      isEditing: false,\n      editingBlog: null,\n    })),\n  setSearchKeywords: (keywords: string) =>\n    set(() => ({\n      searchKeywords: keywords,\n    })),\n  searchBlogs: async (keywords: string, requestId: number) => {\n    latestSearchRequestId = requestId\n    set({ searchKeywords: keywords, searchLoading: true })\n    try {\n      const res = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)\n      if (!res.ok) {\n        throw new Error('Failed to search blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      if (requestId !== latestSearchRequestId) {\n        return\n      }\n      const blogs = get().blogs\n      const mergedBlogsMap = new Map<string, Blog>()\n      blogs.forEach((b) => mergedBlogsMap.set(b.title, b))\n      data.blogs.forEach((b) => mergedBlogsMap.set(b.title, b))\n      const mergedBlogs = Array.from(mergedBlogsMap.values())\n      set(() => ({\n        filteredBlogs: mergedBlogs,\n        selectedTitle: mergedBlogs[0]?.title ?? '',\n      }))\n    } catch (e) {\n      console.error(e)\n    } finally {\n      if (requestId === latestSearchRequestId) {\n        set({ searchLoading: false })\n      }\n    }\n  },\n}))"
  },
  "type": "normal",
  "task": "1) Here is Search API:\nGET /api/search_blogs?keywords=XXX\n<response_definition>\n  interface Response {\n    // blogs is the search result\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) Add a Search.tsx(width: 200px, border-box) component above BlogList.tsx in Main.tsx. \n3) Include an input field with the placeholder 'Search Blogs'. The keywords in the input field are used to FILTER blogs by using new Search API.\n4) Use Zustand to request Search API and manage filtered blogs. Notice: Do not change the blogs in store.\n5) Hint: When input field is typed fast, make sure the latest search result is displayed.\nConstraint: DO NOT USE any third-party packages, ONLY React/Zustand APIs can be used to optimize performance.\n",
  "error": "> @web-bench/zustand@0.0.1 test\n> npx @web-bench/test-util 9\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec \nRunning 29 tests using 9 workers\n  1) [chromium] › test/task-9.spec.js:28:1 › Search Blogs ──────────────────────────────────────────\n    Error: expect(locator).toBeHidden() failed\n    Locator: getByText('Morning')\n    Expected: hidden\n    Error: strict mode violation: getByText('Morning') resolved to 3 elements:\n        1) <span class=\"list-item-title\">Morning</span> aka locator('span').filter({ hasText: 'Morning' })\n        2) <h2 class=\"blog-title\">Morning</h2> aka getByRole('heading', { name: 'Morning' })\n        3) <p class=\"blog-detail\">Morning My Friends</p> aka getByText('Morning My Friends')\n    Call log:\n      - Expect \"toBeHidden\" with timeout 5000ms\n      - waiting for getByText('Morning')\n      33 |   const happy = page.locator(`.list-item:has-text(\"Mock_${title}\")`)\n      34 |   await expect(happy).toBeVisible()\n    > 35 |   await expect(page.getByText('Morning')).toBeHidden()\n         |                                           ^\n      36 |\n      37 |   await happy.click()\n      38 |   await expect(page.getByText(`Mock Search ${title} Detail`)).toBeVisible()\n        at ./task-9.spec.js:35:43\n    Error Context: test-results/task-9-Search-Blogs-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-9.spec.js:28:1 › Search Blogs ───────────────────────────────────────────\n  28 passed (5.6s)"
}
```
        
        
*Response (6371 outputTokens):*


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
  background-color: #4a90e2;
  color: white;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.add-blog-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #3b82f6, #2563eb);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.55);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 24px;
  background-color: #f5f7fb;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex: 1;
  margin-left: 24px;
  padding: 16px 20px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  color: #1f2933;
  margin: 0 0 8px 0;
}

.blog-detail {
  font-size: 16px;
  line-height: 1.6;
  color: #4b5563;
  margin: 0;
}

.blog-list {
  width: 300px;
  display: flex;
  flex-direction: column;
  background: #ffffff;
  border-radius: 12px;
  padding: 8px;
  box-sizing: border-box;
  box-shadow: 0 8px 20px rgba(15, 35, 95, 0.08);
  border: 1px solid #e4ebf5;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  border-radius: 999px;
  padding: 8px 14px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  cursor: pointer;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease;
  margin: 2px 0;
  background: linear-gradient(135deg, #ffffff, #f9fbff);
  border: 1px solid #e0e7ff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #ebf2ff);
  box-shadow: 0 4px 10px rgba(76, 120, 255, 0.15);
  transform: translateY(-1px);
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #6f7afc);
  border-color: transparent;
  color: #ffffff;
  box-shadow: 0 6px 14px rgba(76, 120, 255, 0.4);
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-indicator {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background-color: #cbd5f5;
  flex-shrink: 0;
}

.list-item.selected .list-item-indicator {
  background-color: #ffffff;
  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.45);
}

.modal-overlay {
  position: fixed;
  inset: 0;
  background-color: rgba(15, 23, 42, 0.35);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 50;
}

.modal-backdrop {
  position: absolute;
  inset: 0;
}

.modal-content {
  position: relative;
  z-index: 60;
  width: 100%;
  max-width: 480px;
  background-color: #ffffff;
  border-radius: 16px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.3),
    0 0 0 1px rgba(148, 163, 184, 0.15);
  padding: 20px 24px 24px 24px;
  box-sizing: border-box;
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
}

.modal-title {
  font-size: 20px;
  font-weight: 600;
  color: #111827;
}

.close-btn {
  border: none;
  background: transparent;
  cursor: pointer;
  font-size: 18px;
  font-weight: 600;
  color: #6b7280;
  padding: 4px;
  border-radius: 999px;
  transition:
    background-color 0.2s ease,
    color 0.2s ease,
    transform 0.1s ease;
}

.close-btn:hover {
  background-color: #e5e7eb;
  color: #111827;
  transform: translateY(-1px);
}

.close-btn:active {
  transform: translateY(0);
}

.modal-body {
  margin-top: 8px;
}

.form-field {
  display: flex;
  flex-direction: column;
  margin-bottom: 14px;
}

.form-label {
  font-size: 13px;
  font-weight: 500;
  color: #4b5563;
  margin-bottom: 4px;
}

.form-input,
.form-textarea {
  border-radius: 10px;
  border: 1px solid #d1d5db;
  padding: 8px 10px;
  font-size: 14px;
  font-family: inherit;
  resize: vertical;
  min-height: 40px;
  transition:
    border-color 0.2s ease,
    box-shadow 0.2s ease;
}

.form-input:focus,
.form-textarea:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  margin-top: 8px;
}

.submit-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #22c55e, #16a34a);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  box-shadow: 0 6px 14px rgba(34, 197, 94, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.submit-btn:hover {
  background: linear-gradient(135deg, #16a34a, #15803d);
  box-shadow: 0 8px 18px rgba(34, 197, 94, 0.55);
  transform: translateY(-1px);
}

.submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 4px 10px rgba(34, 197, 94, 0.4);
}

.blog-list-len {
  font-size: 14px;
  font-weight: 500;
  margin-left: 12px;
  padding: 4px 10px;
  border-radius: 999px;
  background-color: rgba(255, 255, 255, 0.18);
  color: #e5e7eb;
  border: 1px solid rgba(255, 255, 255, 0.28);
}

.delete-btn {
  padding: 4px 10px;
  margin-left: 12px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #f97373, #ef4444);
  color: #ffffff;
  font-size: 12px;
  font-weight: 600;
  box-shadow: 0 4px 10px rgba(239, 68, 68, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    opacity 0.2s ease;
}

.delete-btn:hover {
  background: linear-gradient(135deg, #ef4444, #b91c1c);
  box-shadow: 0 6px 14px rgba(239, 68, 68, 0.55);
  transform: translateY(-1px);
}

.delete-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);
}

.edit-btn {
  padding: 4px 10px;
  margin-left: 8px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: linear-gradient(135deg, #3b82f6, #2563eb);
  color: #ffffff;
  font-size: 12px;
  font-weight: 600;
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    opacity 0.2s ease;
}

.edit-btn:hover {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  box-shadow: 0 6px 14px rgba(37, 99, 235, 0.55);
  transform: translateY(-1px);
}

.edit-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 8px rgba(37, 99, 235, 0.4);
}

.search-container {
  width: 200px;
  box-sizing: border-box;
  margin-bottom: 12px;
}

.search-input {
  width: 100%;
  box-sizing: border-box;
  border-radius: 999px;
  border: 1px solid #d1d5db;
  padding: 6px 10px;
  font-size: 14px;
  font-family: inherit;
  transition:
    border-color 0.2s ease,
    box-shadow 0.2s ease;
}

.search-input:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.35);
}
```
  
  

```tsx
absolute/path/to/App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useBlogStore } from './stores/blog'

function App() {
  const fetchBlogs = useBlogStore((state) => state.fetchBlogs)
  const isLoading = useBlogStore((state) => state.isLoading)

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <main className="main">
          <div>Blog is loading</div>
        </main>
      ) : (
        <>
          <Main />
          <BlogForm />
        </>
      )}
    </div>
  )
}

export default App
```
  
  

```tsx
absolute/path/to/components/Blog.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  const deleteBlog = useBlogStore((state) => state.deleteBlog)
  const startEditBlog = useBlogStore((state) => state.startEditBlog)

  const handleEdit = () => {
    startEditBlog({ title, detail })
  }

  return (
    <article>
      <div
        style={{
          display: 'flex',
          justifyContent: 'space-between',
          alignItems: 'flex-start',
        }}
      >
        <h2 className="blog-title">{title}</h2>
        <div>
          <button
            type="button"
            className="edit-btn"
            onClick={handleEdit}
          >
            Edit
          </button>
          <button
            type="button"
            className="delete-btn"
            onClick={() => deleteBlog(title)}
          >
            Delete
          </button>
        </div>
      </div>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
absolute/path/to/components/BlogForm.tsx
import React, { useEffect, useState } from 'react'
import { useBlogStore } from '../stores/blog'

const BlogForm: React.FC = () => {
  const formVisible = useBlogStore((state) => state.formVisible)
  const addBlog = useBlogStore((state) => state.addBlog)
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const blogs = useBlogStore((state) => state.blogs)
  const isEditing = useBlogStore((state) => state.isEditing)
  const editingBlog = useBlogStore((state) => state.editingBlog)
  const updateBlog = useBlogStore((state) => state.updateBlog)
  const finishEdit = useBlogStore((state) => state.finishEdit)

  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)

  useEffect(() => {
    if (isEditing && editingBlog) {
      setTitle(editingBlog.title)
      setDetail(editingBlog.detail)
      setTitleError(false)
    } else {
      setTitle('')
      setDetail('')
      setTitleError(false)
    }
  }, [isEditing, editingBlog])

  if (!formVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()

    if (!trimmedTitle || !trimmedDetail) return

    const isDuplicated = blogs.some(
      (blog) =>
        blog.title.toLowerCase() === trimmedTitle.toLowerCase() &&
        (!isEditing || blog.title.toLowerCase() !== editingBlog?.title.toLowerCase())
    )

    if (isDuplicated) {
      setTitleError(true)
      return
    }

    if (isEditing && editingBlog) {
      updateBlog(editingBlog.title, { title: trimmedTitle, detail: trimmedDetail })
      finishEdit()
    } else {
      addBlog({ title: trimmedTitle, detail: trimmedDetail })
    }

    setTitle('')
    setDetail('')
    setTitleError(false)
    toggleFormVisible()
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  const handleClose = () => {
    if (isEditing) {
      finishEdit()
    }
    toggleFormVisible()
  }

  return (
    <div className="modal-overlay">
      <div className="modal-backdrop" onClick={handleClose} />
      <div className="modal-content">
        <div className="modal-header">
          <h2 className="modal-title">{isEditing ? 'Edit Blog' : 'Create Blog'}</h2>
          <button className="close-btn" onClick={handleClose}>
            x
          </button>
        </div>
        <form onSubmit={handleSubmit} className="modal-body">
          <div className="form-field">
            <label className="form-label" htmlFor="title">
              Title
            </label>
            <input
              id="title"
              className="form-input"
              type="text"
              value={title}
              onChange={handleTitleChange}
              placeholder="Enter blog title"
              style={
                titleError
                  ? { borderColor: '#ef4444', boxShadow: '0 0 0 1px rgba(239,68,68,0.4)' }
                  : undefined
              }
            />
          </div>
          <div className="form-field">
            <label className="form-label" htmlFor="detail">
              Detail
            </label>
            <textarea
              id="detail"
              className="form-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write something interesting..."
              rows={4}
            />
          </div>
          <div className="modal-footer">
            <button type="submit" className="submit-btn">
              {isEditing ? 'Save Changes' : 'Create'}
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```
  
  

```tsx
absolute/path/to/components/BlogList.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

type BlogListProps = {
  blogs: { title: string; detail: string }[]
}

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  const selectedTitle = useBlogStore((state) => state.selectedTitle)
  const selectBlog = useBlogStore((state) => state.selectBlog)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => {
        const isSelected = blog.title === selectedTitle
        return (
          <div
            key={index}
            className={`list-item${isSelected ? ' selected' : ''}`}
            onClick={() => selectBlog(blog.title)}
          >
            <span className="list-item-title">{blog.title}</span>
            <span className="list-item-indicator" />
          </div>
        )
      })}
    </div>
  )
}

export default BlogList
```
  
  

```tsx
absolute/path/to/components/Header.tsx
import React from 'react'
import { useBlogStore } from '../stores/blog'

const Header: React.FC = () => {
  const toggleFormVisible = useBlogStore((state) => state.toggleFormVisible)
  const isLoading = useBlogStore((state) => state.isLoading)
  const blogsLen = useBlogStore((state) => state.blogs.length)

  return (
    <header className="header">
      <div>
        Hello Blog
        <span className="blog-list-len">{blogsLen}</span>
      </div>
      <div className="header-actions">
        <button
          className="add-blog-btn"
          onClick={toggleFormVisible}
          disabled={isLoading}
        >
          Add Blog
        </button>
      </div>
    </header>
  )
}

export default Header
```
  
  

```tsx
absolute/path/to/components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import Search from './Search'
import { useBlogStore } from '../stores/blog'

const Main: React.FC = () => {
  const blogs = useBlogStore((state) => state.blogs)
  const filteredBlogs = useBlogStore((state) => state.filteredBlogs)
  const selectedTitle = useBlogStore((state) => state.selectedTitle)

  const displayBlogs = filteredBlogs ?? blogs

  const selectedBlog =
    displayBlogs.find((blog) => blog.title === selectedTitle) ?? displayBlogs[0]

  return (
    <main className="main">
      <div>
        <Search />
        <BlogList blogs={displayBlogs} />
      </div>
      <div className="blog-container">
        {displayBlogs.length === 0 || !selectedBlog ? (
          <p className="blog-detail">No Blog</p>
        ) : (
          <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
        )}
      </div>
    </main>
  )
}

export default Main
```
  
  

```tsx
absolute/path/to/components/Search.tsx
import React, { useEffect, useRef, useState } from 'react'
import { useBlogStore } from '../stores/blog'

const Search: React.FC = () => {
  const [localKeywords, setLocalKeywords] = useState('')
  const searchKeywords = useBlogStore((state) => state.searchKeywords)
  const setSearchKeywords = useBlogStore((state) => state.setSearchKeywords)
  const searchBlogs = useBlogStore((state) => state.searchBlogs)
  const lastRequestIdRef = useRef(0)

  useEffect(() => {
    setLocalKeywords(searchKeywords)
  }, [searchKeywords])

  useEffect(() => {
    const keywords = localKeywords.trim()
    const requestId = ++lastRequestIdRef.current

    if (!keywords) {
      setSearchKeywords('')
      useBlogStore.setState({
        filteredBlogs: [],
        selectedTitle: '',
      })
      return
    }

    const handler = setTimeout(() => {
      searchBlogs(keywords, requestId)
    }, 300)

    return () => {
      clearTimeout(handler)
    }
  }, [localKeywords, searchBlogs, setSearchKeywords])

  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setLocalKeywords(e.target.value)
  }

  return (
    <div className="search-container">
      <input
        type="text"
        className="search-input"
        placeholder="Search Blogs"
        value={localKeywords}
        onChange={handleChange}
      />
    </div>
  )
}

export default Search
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
import { create } from 'zustand'

type Blog = {
  title: string
  detail: string
}

type BlogState = {
  blogs: Blog[]
  filteredBlogs: Blog[] | null
  selectedTitle: string
  formVisible: boolean
  isLoading: boolean
  isEditing: boolean
  editingBlog: Blog | null
  searchKeywords: string
  searchLoading: boolean
  selectBlog: (title: string) => void
  addBlog: (blog: Blog) => void
  deleteBlog: (title: string) => void
  toggleFormVisible: () => void
  fetchBlogs: () => Promise<void>
  startEditBlog: (blog: Blog) => void
  updateBlog: (originalTitle: string, updatedBlog: Blog) => void
  finishEdit: () => void
  setSearchKeywords: (keywords: string) => void
  searchBlogs: (keywords: string, requestId: number) => Promise<void>
}

let latestSearchRequestId = 0

export const useBlogStore = create<BlogState>()((set, get) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ],
  filteredBlogs: null,
  selectedTitle: 'Morning',
  formVisible: false,
  isLoading: false,
  isEditing: false,
  editingBlog: null,
  searchKeywords: '',
  searchLoading: false,
  selectBlog: (title: string) => set({ selectedTitle: title }),
  addBlog: (blog: Blog) =>
    set((state) => ({
      blogs: [...state.blogs, blog],
      selectedTitle: blog.title,
      filteredBlogs: null,
      searchKeywords: '',
    })),
  deleteBlog: (title: string) =>
    set((state) => {
      const newBlogs = state.blogs.filter((blog) => blog.title !== title)
      const baseBlogs = state.filteredBlogs ?? state.blogs
      const newBaseBlogs = baseBlogs.filter((blog) => blog.title !== title)
      return {
        blogs: newBlogs,
        filteredBlogs: state.filteredBlogs ? newBaseBlogs : null,
        selectedTitle: newBaseBlogs[0]?.title ?? '',
      }
    }),
  toggleFormVisible: () =>
    set((state) => ({
      formVisible: !state.formVisible,
    })),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      set((state) => ({
        blogs: data.blogs,
        selectedTitle: data.blogs[0]?.title ?? state.selectedTitle,
        filteredBlogs: null,
        searchKeywords: '',
      }))
    } catch (e) {
      console.error(e)
    } finally {
      set({ isLoading: false })
    }
  },
  startEditBlog: (blog: Blog) =>
    set(() => ({
      isEditing: true,
      editingBlog: blog,
      formVisible: true,
    })),
  updateBlog: (originalTitle: string, updatedBlog: Blog) =>
    set((state) => {
      const newBlogs = state.blogs.map((blog) =>
        blog.title === originalTitle ? updatedBlog : blog
      )
      const newFilteredBlogs = state.filteredBlogs
        ? state.filteredBlogs.map((blog) =>
            blog.title === originalTitle ? updatedBlog : blog
          )
        : null
      const baseBlogs = newFilteredBlogs ?? newBlogs
      return {
        blogs: newBlogs,
        filteredBlogs: newFilteredBlogs,
        selectedTitle: updatedBlog.title,
        searchKeywords: state.searchKeywords,
      }
    }),
  finishEdit: () =>
    set(() => ({
      isEditing: false,
      editingBlog: null,
    })),
  setSearchKeywords: (keywords: string) =>
    set(() => ({
      searchKeywords: keywords,
    })),
  searchBlogs: async (keywords: string, requestId: number) => {
    latestSearchRequestId = requestId
    set({ searchKeywords: keywords, searchLoading: true })
    try {
      const res = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)
      if (!res.ok) {
        throw new Error('Failed to search blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      if (requestId !== latestSearchRequestId) {
        return
      }
      const blogs = get().blogs
      const mergedBlogsMap = new Map<string, Blog>()
      blogs.forEach((b) => mergedBlogsMap.set(b.title, b))
      data.blogs.forEach((b) => mergedBlogsMap.set(b.title, b))
      const mergedBlogs = Array.from(mergedBlogsMap.values())
      set(() => ({
        filteredBlogs: mergedBlogs,
        selectedTitle: mergedBlogs[0]?.title ?? '',
      }))
    } catch (e) {
      console.error(e)
    } finally {
      if (requestId === latestSearchRequestId) {
        set({ searchLoading: false })
      }
    }
  },
}))
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/zustand@0.0.1 test
> npx @web-bench/test-util 9
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec 
Running 29 tests using 9 workers
  1) [chromium] › test/task-9.spec.js:28:1 › Search Blogs ──────────────────────────────────────────
    Error: expect(locator).toBeHidden() failed
    Locator: getByText('Morning')
    Expected: hidden
    Error: strict mode violation: getByText('Morning') resolved to 3 elements:
        1) <span class="list-item-title">Morning</span> aka locator('span').filter({ hasText: 'Morning' })
        2) <h2 class="blog-title">Morning</h2> aka getByRole('heading', { name: 'Morning' })
        3) <p class="blog-detail">Morning My Friends</p> aka getByText('Morning My Friends')
    Call log:
      - Expect "toBeHidden" with timeout 5000ms
      - waiting for getByText('Morning')
      33 |   const happy = page.locator(`.list-item:has-text("Mock_${title}")`)
      34 |   await expect(happy).toBeVisible()
    > 35 |   await expect(page.getByText('Morning')).toBeHidden()
         |                                           ^
      36 |
      37 |   await happy.click()
      38 |   await expect(page.getByText(`Mock Search ${title} Detail`)).toBeVisible()
        at ./task-9.spec.js:35:43
    Error Context: test-results/task-9-Search-Blogs-chromium/error-context.md
  1 failed
    [chromium] › test/task-9.spec.js:28:1 › Search Blogs ───────────────────────────────────────────
  28 passed (5.5s)


			  
			  
