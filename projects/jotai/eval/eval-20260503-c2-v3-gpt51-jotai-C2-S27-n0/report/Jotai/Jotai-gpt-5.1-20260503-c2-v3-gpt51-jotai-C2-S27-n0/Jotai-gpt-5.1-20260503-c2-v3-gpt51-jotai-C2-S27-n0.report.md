
	  
# Evaluation Report for Jotai
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 12:41:01
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 20% |
|pass@2 | 20% |
|error@1 | 5% |
|inputTokens|19940|
|outputTokens|10394|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 1375 | 495 |
|task-2|✅ |- | 1777 | 836 |
|task-3|✅ |- | 2001 | 1470 |
|task-4|✅ |- | 2685 | 3313 |
|task-5|❌ |❌ | 12102 | 4280 |

  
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

        
    
*Request (1375 inputTokens):*
        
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
        
        
*Response (495 outputTokens):*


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
  color: #ffffff;
  padding: 16px 24px;
  font-size: 32px;
  font-weight: bold;
}

.main {
  flex: 1;
  padding: 24px;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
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

function Header() {
  return <header className="header">Hello Blog</header>
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'

function Main() {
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

type BlogProps = {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  return (
    <article>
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
2) Create atoms/blog.ts, use Jotai to create an atom with blog data, initialState is: 
```
[{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}]
```
2) In Main.tsx, render BlogList with the data from the atom (by using useAtom hook to access the blog data)
3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. 
4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.

        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (1777 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: #ffffff;\n  padding: 16px 24px;\n  font-size: 32px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/Header.tsx": "import React from 'react'\n\nfunction Header() {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\n\nfunction Main() {\n  const mockBlog = { title: 'Morning', detail: 'Morning My Friends' }\n\n  return (\n    <main className=\"main\">\n      <Blog title={mockBlog.title} detail={mockBlog.detail} />\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'.\n2) Create atoms/blog.ts, use Jotai to create an atom with blog data, initialState is: \n```\n[{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}]\n```\n2) In Main.tsx, render BlogList with the data from the atom (by using useAtom hook to access the blog data)\n3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. \n4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.\n"
}
```
        
        
*Response (836 outputTokens):*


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
  color: #ffffff;
  padding: 16px 24px;
  font-size: 32px;
  font-weight: bold;
}

.main {
  flex: 1;
  padding: 24px;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 8px;
}

.blog-list {
  width: 300px;
  margin-right: 16px;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  line-height: 40px;
  border: 1px solid #ccc;
  padding: 0 8px;
  margin-bottom: 8px;
  cursor: pointer;
}

.blog-content {
  flex: 1;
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

function Blog({ title, detail }: BlogProps) {
  return (
    <article className="blog-content">
      <h2 className="blog-title">{title}</h2>
      <p>{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/Header.tsx
import React from 'react'

function Header() {
  return <header className="header">Hello Blog</header>
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { useAtom } from 'jotai'
import { blogAtom } from '../atoms/blog'

function Main() {
  const [blogs] = useAtom(blogAtom)
  const firstBlog = blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <Blog title={firstBlog.title} detail={firstBlog.detail} />
    </main>
  )
}

export default Main
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
}

function BlogList({ blogs }: BlogListProps) {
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
  
  

```ts
atoms/blog.ts
import { atom } from 'jotai'

type Blog = {
  title: string
  detail: string
}

export const blogAtom = atom<Blog[]>([
  { title: 'Morning', detail: 'Morning My Friends' },
  { title: 'Travel', detail: 'I love traveling!' },
])
```
  
  

```tsx
index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'
import { Provider } from 'jotai'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <Provider>
    <App />
  </Provider>
)
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 
2) Set 'Morning' as the default selected blog. 
3) Beautify the List without changing the size of List Item
4) Use Jotai to manage the selected blog

        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (2001 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: #ffffff;\n  padding: 16px 24px;\n  font-size: 32px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 16px;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  line-height: 40px;\n  border: 1px solid #ccc;\n  padding: 0 8px;\n  margin-bottom: 8px;\n  cursor: pointer;\n}\n\n.blog-content {\n  flex: 1;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "atoms/blog.ts": "import { atom } from 'jotai'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nexport const blogAtom = atom<Blog[]>([\n  { title: 'Morning', detail: 'Morning My Friends' },\n  { title: 'Travel', detail: 'I love traveling!' },\n])",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <article className=\"blog-content\">\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div key={index} className=\"list-item\">\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nfunction Header() {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useAtom } from 'jotai'\nimport { blogAtom } from '../atoms/blog'\n\nfunction Main() {\n  const [blogs] = useAtom(blogAtom)\n  const firstBlog = blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <Blog title={firstBlog.title} detail={firstBlog.detail} />\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\nimport { Provider } from 'jotai'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <Provider>\n    <App />\n  </Provider>\n)"
  },
  "type": "normal",
  "task": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. \n2) Set 'Morning' as the default selected blog. \n3) Beautify the List without changing the size of List Item\n4) Use Jotai to manage the selected blog\n"
}
```
        
        
*Response (1470 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: #f5f7fb;
}

.App {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #7b61ff);
  color: #ffffff;
  padding: 16px 24px;
  font-size: 32px;
  font-weight: bold;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
}

.main {
  flex: 1;
  padding: 24px;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  gap: 24px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 8px;
}

.blog-list {
  width: 300px;
  margin-right: 16px;
  background: #ffffff;
  border-radius: 12px;
  padding: 12px 8px;
  box-sizing: border-box;
  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
  border: 1px solid #e5e7eb;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  line-height: 40px;
  border-radius: 8px;
  border: 1px solid transparent;
  padding: 0 12px;
  margin-bottom: 8px;
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  background: linear-gradient(135deg, #f9fafb, #f3f4f6);
  display: flex;
  align-items: center;
  justify-content: space-between;
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease,
    color 0.2s ease;
}

.list-item:hover {
  background: linear-gradient(135deg, #eef2ff, #e0f2fe);
  box-shadow: 0 3px 8px rgba(148, 163, 184, 0.4);
  transform: translateY(-1px);
  border-color: #93c5fd;
}

.list-item::after {
  content: '›';
  font-size: 16px;
  color: #9ca3af;
}

.list-item.selected {
  background: linear-gradient(135deg, #2563eb, #7c3aed);
  color: #f9fafb;
  border-color: transparent;
  box-shadow: 0 4px 10px rgba(59, 130, 246, 0.4);
}

.list-item.selected::after {
  color: #e5e7eb;
}

.blog-content {
  flex: 1;
  background: #ffffff;
  border-radius: 12px;
  padding: 20px 24px;
  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
  border: 1px solid #e5e7eb;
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
  
  

```ts
atoms/blog.ts
import { atom } from 'jotai'

type Blog = {
  title: string
  detail: string
}

export const blogAtom = atom<Blog[]>([
  { title: 'Morning', detail: 'Morning My Friends' },
  { title: 'Travel', detail: 'I love traveling!' },
])

export const selectedBlogTitleAtom = atom<string>('Morning')
```
  
  

```tsx
components/Blog.tsx
import React from 'react'

type BlogProps = {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  return (
    <article className="blog-content">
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
import { useAtom } from 'jotai'
import { selectedBlogTitleAtom } from '../atoms/blog'

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
}

function BlogList({ blogs }: BlogListProps) {
  const [selectedTitle, setSelectedTitle] = useAtom(selectedBlogTitleAtom)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${blog.title === selectedTitle ? 'selected' : ''}`}
          onClick={() => setSelectedTitle(blog.title)}
        >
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

function Header() {
  return <header className="header">Hello Blog</header>
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { useAtom } from 'jotai'
import { blogAtom, selectedBlogTitleAtom } from '../atoms/blog'

function Main() {
  const [blogs] = useAtom(blogAtom)
  const [selectedTitle] = useAtom(selectedBlogTitleAtom)

  const selectedBlog =
    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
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
import { Provider } from 'jotai'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <Provider>
    <App />
  </Provider>
)
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 
2) Use Jotai to manage the 'formVisible' state with formVisibleAtom. When formVisible is true, the BlogForm should be displayed, otherwise, it should be hidden.
3) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 
4) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it.
5) Place the BlogForm component in App.tsx.

        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (2685 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: #f5f7fb;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b61ff);\n  color: #ffffff;\n  padding: 16px 24px;\n  font-size: 32px;\n  font-weight: bold;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  gap: 24px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 16px;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 12px 8px;\n  box-sizing: border-box;\n  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);\n  border: 1px solid #e5e7eb;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  line-height: 40px;\n  border-radius: 8px;\n  border: 1px solid transparent;\n  padding: 0 12px;\n  margin-bottom: 8px;\n  cursor: pointer;\n  font-size: 14px;\n  font-weight: 500;\n  color: #374151;\n  background: linear-gradient(135deg, #f9fafb, #f3f4f6);\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease,\n    color 0.2s ease;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #eef2ff, #e0f2fe);\n  box-shadow: 0 3px 8px rgba(148, 163, 184, 0.4);\n  transform: translateY(-1px);\n  border-color: #93c5fd;\n}\n\n.list-item::after {\n  content: '›';\n  font-size: 16px;\n  color: #9ca3af;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #2563eb, #7c3aed);\n  color: #f9fafb;\n  border-color: transparent;\n  box-shadow: 0 4px 10px rgba(59, 130, 246, 0.4);\n}\n\n.list-item.selected::after {\n  color: #e5e7eb;\n}\n\n.blog-content {\n  flex: 1;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 20px 24px;\n  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);\n  border: 1px solid #e5e7eb;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "atoms/blog.ts": "import { atom } from 'jotai'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nexport const blogAtom = atom<Blog[]>([\n  { title: 'Morning', detail: 'Morning My Friends' },\n  { title: 'Travel', detail: 'I love traveling!' },\n])\n\nexport const selectedBlogTitleAtom = atom<string>('Morning')",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <article className=\"blog-content\">\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\nimport { useAtom } from 'jotai'\nimport { selectedBlogTitleAtom } from '../atoms/blog'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const [selectedTitle, setSelectedTitle] = useAtom(selectedBlogTitleAtom)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${blog.title === selectedTitle ? 'selected' : ''}`}\n          onClick={() => setSelectedTitle(blog.title)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nfunction Header() {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useAtom } from 'jotai'\nimport { blogAtom, selectedBlogTitleAtom } from '../atoms/blog'\n\nfunction Main() {\n  const [blogs] = useAtom(blogAtom)\n  const [selectedTitle] = useAtom(selectedBlogTitleAtom)\n\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\nimport { Provider } from 'jotai'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <Provider>\n    <App />\n  </Provider>\n)"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. \n2) Use Jotai to manage the 'formVisible' state with formVisibleAtom. When formVisible is true, the BlogForm should be displayed, otherwise, it should be hidden.\n3) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. \n4) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it.\n5) Place the BlogForm component in App.tsx.\n"
}
```
        
        
*Response (3313 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: #f5f7fb;
}

.App {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #7b61ff);
  color: #ffffff;
  padding: 16px 24px;
  font-size: 32px;
  font-weight: bold;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.main {
  flex: 1;
  padding: 24px;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  gap: 24px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 8px;
}

.blog-list {
  width: 300px;
  margin-right: 16px;
  background: #ffffff;
  border-radius: 12px;
  padding: 12px 8px;
  box-sizing: border-box;
  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
  border: 1px solid #e5e7eb;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  line-height: 40px;
  border-radius: 8px;
  border: 1px solid transparent;
  padding: 0 12px;
  margin-bottom: 8px;
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  background: linear-gradient(135deg, #f9fafb, #f3f4f6);
  display: flex;
  align-items: center;
  justify-content: space-between;
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease,
    color 0.2s ease;
}

.list-item:hover {
  background: linear-gradient(135deg, #eef2ff, #e0f2fe);
  box-shadow: 0 3px 8px rgba(148, 163, 184, 0.4);
  transform: translateY(-1px);
  border-color: #93c5fd;
}

.list-item::after {
  content: '›';
  font-size: 16px;
  color: #9ca3af;
}

.list-item.selected {
  background: linear-gradient(135deg, #2563eb, #7c3aed);
  color: #f9fafb;
  border-color: transparent;
  box-shadow: 0 4px 10px rgba(59, 130, 246, 0.4);
}

.list-item.selected::after {
  color: #e5e7eb;
}

.blog-content {
  flex: 1;
  background: #ffffff;
  border-radius: 12px;
  padding: 20px 24px;
  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
  border: 1px solid #e5e7eb;
}

.add-blog-btn {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  border: none;
  color: #ffffff;
  padding: 8px 16px;
  border-radius: 999px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);
  display: inline-flex;
  align-items: center;
  gap: 6px;
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #1d4ed8, #1e3a8a);
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.6);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);
}

.modal-overlay {
  position: fixed;
  inset: 0;
  background: rgba(15, 23, 42, 0.35);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 50;
}

.modal-content {
  background: #ffffff;
  border-radius: 16px;
  padding: 24px 24px 20px;
  width: 420px;
  max-width: 90vw;
  box-shadow: 0 20px 50px rgba(15, 23, 42, 0.35);
  position: relative;
  border: 1px solid #e5e7eb;
}

.modal-title {
  font-size: 20px;
  font-weight: 700;
  margin: 0 0 16px;
  color: #111827;
}

.modal-form {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.modal-label {
  font-size: 13px;
  font-weight: 600;
  color: #4b5563;
}

.modal-input,
.modal-textarea {
  width: 100%;
  box-sizing: border-box;
  padding: 8px 10px;
  border-radius: 8px;
  border: 1px solid #d1d5db;
  font-size: 14px;
  font-family: inherit;
  outline: none;
  transition:
    border-color 0.15s ease,
    box-shadow 0.15s ease;
}

.modal-input:focus,
.modal-textarea:focus {
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.3);
}

.modal-textarea {
  min-height: 100px;
  resize: vertical;
}

.modal-actions {
  margin-top: 16px;
  display: flex;
  justify-content: flex-end;
  gap: 8px;
}

.modal-submit-btn {
  background: linear-gradient(135deg, #2563eb, #4f46e5);
  border: none;
  color: #ffffff;
  padding: 8px 16px;
  border-radius: 999px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.modal-submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8, #4338ca);
  box-shadow: 0 4px 10px rgba(79, 70, 229, 0.6);
  transform: translateY(-1px);
}

.modal-submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(79, 70, 229, 0.4);
}

.modal-cancel-btn {
  background: #f3f4f6;
  border: none;
  color: #374151;
  padding: 8px 14px;
  border-radius: 999px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition:
    background 0.2s ease,
    color 0.2s ease;
}

.modal-cancel-btn:hover {
  background: #e5e7eb;
  color: #111827;
}

.close-btn {
  position: absolute;
  top: 10px;
  right: 10px;
  width: 28px;
  height: 28px;
  border-radius: 999px;
  border: none;
  background: #f3f4f6;
  color: #6b7280;
  font-size: 16px;
  font-weight: 600;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition:
    background 0.2s ease,
    color 0.2s ease,
    transform 0.1s ease;
}

.close-btn:hover {
  background: #e5e7eb;
  color: #111827;
  transform: translateY(-1px);
}

.close-btn:active {
  transform: translateY(0);
}
```
  
  

```tsx
App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useAtom } from 'jotai'
import { formVisibleAtom } from './atoms/blog'

function App() {
  const [formVisible] = useAtom(formVisibleAtom)

  return (
    <div className="App">
      <Header />
      <Main />
      {formVisible && <BlogForm />}
    </div>
  )
}

export default App
```
  
  

```ts
atoms/blog.ts
import { atom } from 'jotai'

type Blog = {
  title: string
  detail: string
}

export const blogAtom = atom<Blog[]>([
  { title: 'Morning', detail: 'Morning My Friends' },
  { title: 'Travel', detail: 'I love traveling!' },
])

export const selectedBlogTitleAtom = atom<string>('Morning')

export const formVisibleAtom = atom<boolean>(false)
```
  
  

```tsx
components/Blog.tsx
import React from 'react'

type BlogProps = {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  return (
    <article className="blog-content">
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
import { useAtom } from 'jotai'
import { selectedBlogTitleAtom } from '../atoms/blog'

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
}

function BlogList({ blogs }: BlogListProps) {
  const [selectedTitle, setSelectedTitle] = useAtom(selectedBlogTitleAtom)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${blog.title === selectedTitle ? 'selected' : ''}`}
          onClick={() => setSelectedTitle(blog.title)}
        >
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
import { useAtom } from 'jotai'
import { formVisibleAtom } from '../atoms/blog'

function Header() {
  const [, setFormVisible] = useAtom(formVisibleAtom)

  const handleClick = () => {
    setFormVisible(true)
  }

  return (
    <header className="header">
      <span>Hello Blog</span>
      <button className="add-blog-btn" onClick={handleClick}>
        + Add Blog
      </button>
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
import { useAtom } from 'jotai'
import { blogAtom, selectedBlogTitleAtom } from '../atoms/blog'

function Main() {
  const [blogs] = useAtom(blogAtom)
  const [selectedTitle] = useAtom(selectedBlogTitleAtom)

  const selectedBlog =
    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
    </main>
  )
}

export default Main
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState, FormEvent } from 'react'
import { useAtom } from 'jotai'
import { blogAtom, formVisibleAtom } from '../atoms/blog'

function BlogForm() {
  const [, setFormVisible] = useAtom(formVisibleAtom)
  const [blogs, setBlogs] = useAtom(blogAtom)
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  const handleClose = () => {
    setFormVisible(false)
  }

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault()
    if (!title.trim() || !detail.trim()) return
    setBlogs([...blogs, { title: title.trim(), detail: detail.trim() }])
    setTitle('')
    setDetail('')
    setFormVisible(false)
  }

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <button className="close-btn" onClick={handleClose}>
          x
        </button>
        <h2 className="modal-title">Create Blog</h2>
        <form className="modal-form" onSubmit={handleSubmit}>
          <label className="modal-label">
            Title
            <input
              className="modal-input"
              type="text"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
            />
          </label>
          <label className="modal-label">
            Detail
            <textarea
              className="modal-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write your blog content..."
            />
          </label>
          <div className="modal-actions">
            <button
              type="button"
              className="modal-cancel-btn"
              onClick={handleClose}
            >
              Cancel
            </button>
            <button type="submit" className="modal-submit-btn">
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
import { Provider } from 'jotai'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <Provider>
    <App />
  </Provider>
)
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ❌
        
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
2) In atoms/blog.ts, create an async atom to fetch data from API and update the blog list atom.
3) When App.tsx mounted, use the async atom to start fetching blogs.
4) When API is fetching, show 'Blog is loading' in App.tsx.
5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.

        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (4581 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: #f5f7fb;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b61ff);\n  color: #ffffff;\n  padding: 16px 24px;\n  font-size: 32px;\n  font-weight: bold;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  gap: 24px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 16px;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 12px 8px;\n  box-sizing: border-box;\n  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);\n  border: 1px solid #e5e7eb;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  line-height: 40px;\n  border-radius: 8px;\n  border: 1px solid transparent;\n  padding: 0 12px;\n  margin-bottom: 8px;\n  cursor: pointer;\n  font-size: 14px;\n  font-weight: 500;\n  color: #374151;\n  background: linear-gradient(135deg, #f9fafb, #f3f4f6);\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease,\n    color 0.2s ease;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #eef2ff, #e0f2fe);\n  box-shadow: 0 3px 8px rgba(148, 163, 184, 0.4);\n  transform: translateY(-1px);\n  border-color: #93c5fd;\n}\n\n.list-item::after {\n  content: '›';\n  font-size: 16px;\n  color: #9ca3af;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #2563eb, #7c3aed);\n  color: #f9fafb;\n  border-color: transparent;\n  box-shadow: 0 4px 10px rgba(59, 130, 246, 0.4);\n}\n\n.list-item.selected::after {\n  color: #e5e7eb;\n}\n\n.blog-content {\n  flex: 1;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 20px 24px;\n  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);\n  border: 1px solid #e5e7eb;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  border: none;\n  color: #ffffff;\n  padding: 8px 16px;\n  border-radius: 999px;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);\n  display: inline-flex;\n  align-items: center;\n  gap: 6px;\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8, #1e3a8a);\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.6);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background: rgba(15, 23, 42, 0.35);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 50;\n}\n\n.modal-content {\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 24px 24px 20px;\n  width: 420px;\n  max-width: 90vw;\n  box-shadow: 0 20px 50px rgba(15, 23, 42, 0.35);\n  position: relative;\n  border: 1px solid #e5e7eb;\n}\n\n.modal-title {\n  font-size: 20px;\n  font-weight: 700;\n  margin: 0 0 16px;\n  color: #111827;\n}\n\n.modal-form {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.modal-label {\n  font-size: 13px;\n  font-weight: 600;\n  color: #4b5563;\n}\n\n.modal-input,\n.modal-textarea {\n  width: 100%;\n  box-sizing: border-box;\n  padding: 8px 10px;\n  border-radius: 8px;\n  border: 1px solid #d1d5db;\n  font-size: 14px;\n  font-family: inherit;\n  outline: none;\n  transition:\n    border-color 0.15s ease,\n    box-shadow 0.15s ease;\n}\n\n.modal-input:focus,\n.modal-textarea:focus {\n  border-color: #2563eb;\n  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.3);\n}\n\n.modal-textarea {\n  min-height: 100px;\n  resize: vertical;\n}\n\n.modal-actions {\n  margin-top: 16px;\n  display: flex;\n  justify-content: flex-end;\n  gap: 8px;\n}\n\n.modal-submit-btn {\n  background: linear-gradient(135deg, #2563eb, #4f46e5);\n  border: none;\n  color: #ffffff;\n  padding: 8px 16px;\n  border-radius: 999px;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.modal-submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8, #4338ca);\n  box-shadow: 0 4px 10px rgba(79, 70, 229, 0.6);\n  transform: translateY(-1px);\n}\n\n.modal-submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(79, 70, 229, 0.4);\n}\n\n.modal-cancel-btn {\n  background: #f3f4f6;\n  border: none;\n  color: #374151;\n  padding: 8px 14px;\n  border-radius: 999px;\n  font-size: 14px;\n  font-weight: 500;\n  cursor: pointer;\n  transition:\n    background 0.2s ease,\n    color 0.2s ease;\n}\n\n.modal-cancel-btn:hover {\n  background: #e5e7eb;\n  color: #111827;\n}\n\n.close-btn {\n  position: absolute;\n  top: 10px;\n  right: 10px;\n  width: 28px;\n  height: 28px;\n  border-radius: 999px;\n  border: none;\n  background: #f3f4f6;\n  color: #6b7280;\n  font-size: 16px;\n  font-weight: 600;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  cursor: pointer;\n  transition:\n    background 0.2s ease,\n    color 0.2s ease,\n    transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background: #e5e7eb;\n  color: #111827;\n  transform: translateY(-1px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { useAtom } from 'jotai'\nimport { formVisibleAtom } from './atoms/blog'\n\nfunction App() {\n  const [formVisible] = useAtom(formVisibleAtom)\n\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n      {formVisible && <BlogForm />}\n    </div>\n  )\n}\n\nexport default App",
    "atoms/blog.ts": "import { atom } from 'jotai'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nexport const blogAtom = atom<Blog[]>([\n  { title: 'Morning', detail: 'Morning My Friends' },\n  { title: 'Travel', detail: 'I love traveling!' },\n])\n\nexport const selectedBlogTitleAtom = atom<string>('Morning')\n\nexport const formVisibleAtom = atom<boolean>(false)",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <article className=\"blog-content\">\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState, FormEvent } from 'react'\nimport { useAtom } from 'jotai'\nimport { blogAtom, formVisibleAtom } from '../atoms/blog'\n\nfunction BlogForm() {\n  const [, setFormVisible] = useAtom(formVisibleAtom)\n  const [blogs, setBlogs] = useAtom(blogAtom)\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  const handleClose = () => {\n    setFormVisible(false)\n  }\n\n  const handleSubmit = (e: FormEvent) => {\n    e.preventDefault()\n    if (!title.trim() || !detail.trim()) return\n    setBlogs([...blogs, { title: title.trim(), detail: detail.trim() }])\n    setTitle('')\n    setDetail('')\n    setFormVisible(false)\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-content\">\n        <button className=\"close-btn\" onClick={handleClose}>\n          x\n        </button>\n        <h2 className=\"modal-title\">Create Blog</h2>\n        <form className=\"modal-form\" onSubmit={handleSubmit}>\n          <label className=\"modal-label\">\n            Title\n            <input\n              className=\"modal-input\"\n              type=\"text\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n            />\n          </label>\n          <label className=\"modal-label\">\n            Detail\n            <textarea\n              className=\"modal-textarea\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Write your blog content...\"\n            />\n          </label>\n          <div className=\"modal-actions\">\n            <button\n              type=\"button\"\n              className=\"modal-cancel-btn\"\n              onClick={handleClose}\n            >\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"modal-submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\nimport { useAtom } from 'jotai'\nimport { selectedBlogTitleAtom } from '../atoms/blog'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const [selectedTitle, setSelectedTitle] = useAtom(selectedBlogTitleAtom)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${blog.title === selectedTitle ? 'selected' : ''}`}\n          onClick={() => setSelectedTitle(blog.title)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useAtom } from 'jotai'\nimport { formVisibleAtom } from '../atoms/blog'\n\nfunction Header() {\n  const [, setFormVisible] = useAtom(formVisibleAtom)\n\n  const handleClick = () => {\n    setFormVisible(true)\n  }\n\n  return (\n    <header className=\"header\">\n      <span>Hello Blog</span>\n      <button className=\"add-blog-btn\" onClick={handleClick}>\n        + Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useAtom } from 'jotai'\nimport { blogAtom, selectedBlogTitleAtom } from '../atoms/blog'\n\nfunction Main() {\n  const [blogs] = useAtom(blogAtom)\n  const [selectedTitle] = useAtom(selectedBlogTitleAtom)\n\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\nimport { Provider } from 'jotai'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <Provider>\n    <App />\n  </Provider>\n)"
  },
  "type": "normal",
  "task": "1) An API is prepared, here is the docs of API:\nGET /api/blogs\n<response_definition>\n  interface Response {\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) In atoms/blog.ts, create an async atom to fetch data from API and update the blog list atom.\n3) When App.tsx mounted, use the async atom to start fetching blogs.\n4) When API is fetching, show 'Blog is loading' in App.tsx.\n5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.\n"
}
```
        
        
*Response (637 outputTokens):*


```ts
atoms/blog.ts
import { atom } from 'jotai'

type Blog = {
  title: string
  detail: string
}

export const blogAtom = atom<Blog[]>([
  { title: 'Morning', detail: 'Morning My Friends' },
  { title: 'Travel', detail: 'I love traveling!' },
])

export const selectedBlogTitleAtom = atom<string>('Morning')

export const formVisibleAtom = atom<boolean>(false)

export const fetchBlogsAtom = atom(
  async (get) => {
    const response = await fetch('/api/blogs')
    if (!response.ok) {
      throw new Error('Failed to fetch blogs')
    }
    const data: { blogs: Blog[] } = await response.json()
    return data.blogs
  },
  (get, set, _arg: void) => {
    set(loadingAtom, true)
    get(fetchBlogsAtom)
      .then((blogs) => {
        set(blogAtom, blogs)
        if (blogs.length > 0) {
          set(selectedBlogTitleAtom, blogs[0].title)
        }
      })
      .catch(() => {})
      .finally(() => {
        set(loadingAtom, false)
      })
  }
)

export const loadingAtom = atom<boolean>(false)
```
  
  

```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useAtom } from 'jotai'
import { formVisibleAtom, fetchBlogsAtom, loadingAtom } from './atoms/blog'

function App() {
  const [formVisible] = useAtom(formVisibleAtom)
  const [, fetchBlogs] = useAtom(fetchBlogsAtom)
  const [loading] = useAtom(loadingAtom)

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {loading ? (
        <div style={{ padding: '24px' }}>Blog is loading</div>
      ) : (
        <Main />
      )}
      {formVisible && <BlogForm />}
    </div>
  )
}

export default App
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { useAtom } from 'jotai'
import { formVisibleAtom, loadingAtom } from '../atoms/blog'

function Header() {
  const [, setFormVisible] = useAtom(formVisibleAtom)
  const [loading] = useAtom(loadingAtom)

  const handleClick = () => {
    if (!loading) {
      setFormVisible(true)
    }
  }

  return (
    <header className="header">
      <span>Hello Blog</span>
      <button className="add-blog-btn" onClick={handleClick} disabled={loading}>
        + Add Blog
      </button>
    </header>
  )
}

export default Header
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/jotai@0.0.1 test
> npx @web-bench/test-util 5
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 14 tests using 9 workers
  1) [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ─────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Travel")')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.list-item:has-text("Travel")')
      32 |
      33 | test('Check Travel Item', async ({ page }) => {
    > 34 |   await expect(page.locator('.list-item:has-text("Travel")')).toBeVisible()
         |                                                               ^
      35 |   await expect(page.getByText('I love traveling!')).toBeHidden()
      36 |
      37 |   const c1 = await getOffset(page, '.list-item:has-text("Travel")')
        at ./task-2.spec.js:34:63
  2) [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ─────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Hello Blog')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for getByText('Hello Blog')
      21 |
      22 | test('Check Hello World Existed', async ({ page }) => {
    > 23 |   await expect(page.getByText('Hello Blog')).toBeVisible()
         |                                              ^
      24 | })
      25 |
      26 | test('Check Blog Existed', async ({ page }) => {
        at ./task-1.spec.js:23:46
  3) [chromium] › test/task-2.spec.js:22:1 › Check List Item ───────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Morning")')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.list-item:has-text("Morning")')
      21 |
      22 | test('Check List Item', async ({ page }) => {
    > 23 |   await expect(page.locator('.list-item:has-text("Morning")')).toBeVisible()
         |                                                                ^
      24 |
      25 |   const c1 = await getOffset(page, '.list-item:has-text("Morning")')
      26 |
        at ./task-2.spec.js:23:64
  4) [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.blog-title:has-text("Morning")')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.blog-title:has-text("Morning")')
      25 |
      26 | test('Check Blog Existed', async ({ page }) => {
    > 27 |   await expect(page.locator('.blog-title:has-text("Morning")')).toBeVisible()
         |                                                                 ^
      28 |   await expect(page.getByText('Morning My Friends')).toBeVisible()
      29 | })
      30 |
        at ./task-1.spec.js:27:65
  5) [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ──────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.blog-title')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.blog-title')
      39 |   const blogTitle = page.locator('.blog-title')
      40 |
    > 41 |   await expect(blogTitle).toBeVisible()
         |                           ^
      42 |
      43 |   const titleBox = await getOffset(page, '.blog-title')
      44 |   expect(titleBox.width).toBeLessThanOrEqual(200)
        at ./task-1.spec.js:41:27
  6) [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ──────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Blog is loading')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for getByText('Blog is loading')
      30 |
      31 |   test('Check Loading', async ({ page }) => {
    > 32 |     await expect(page.getByText('Blog is loading')).toBeVisible()
         |                                                     ^
      33 |     await expect(page.getByText('Add Blog')).toBeDisabled()
      34 |   })
      35 |
        at ./task-5.spec.js:32:53
  7) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.list-item:has-text("Travel")')
      21 | test('Check Select List Item', async ({ page }) => {
      22 |   const travelListItem = page.locator('.list-item:has-text("Travel")')
    > 23 |   await travelListItem.click()
         |                        ^
      24 |   await expect(page.getByText('I love traveling!')).toBeVisible()
      25 |
      26 |   const morningListItem = page.locator('.list-item:has-text("Morning")')
        at ./task-3.spec.js:23:24
  8) [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.evaluate: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator(':text("Hello Blog")').first()
       at ../../../libraries/test-util/.index.js:105
      103 |  */
      104 | async function getOffsetByLocator(locator) {
    > 105 |   return locator.evaluate((el) => {
          |                  ^
      106 |     /**
      107 |      * @param {HTMLElement | SVGElement} el
      108 |      * @see https://stackoverflow.com/a/28222246/1835843
        at getOffsetByLocator (./.index.js:105:18)
        at getOffset (./.index.js:98:10)
        at ./task-1.spec.js:32:20
  9) [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      21 |
      22 | test('Check Close Button place in the right of modal', async ({ page }) => {
    > 23 |   await page.getByText('Add Blog').click()
         |                                    ^
      24 |
      25 |   const c1 = await getOffset(page, '.close-btn')
      26 |   const c2 = await getOffset(page, ':text("Create Blog")')
        at ./task-4.spec.js:23:36
  10) [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ─────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.evaluate: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.list-item:has-text("Morning")').first()
       at ../../../libraries/test-util/.index.js:105
      103 |  */
      104 | async function getOffsetByLocator(locator) {
    > 105 |   return locator.evaluate((el) => {
          |                  ^
      106 |     /**
      107 |      * @param {HTMLElement | SVGElement} el
      108 |      * @see https://stackoverflow.com/a/28222246/1835843
        at getOffsetByLocator (./.index.js:105:18)
        at getOffset (./.index.js:98:10)
        at ./task-2.spec.js:46:20
  11) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ─────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      30 |
      31 | test('Check Add Blog Modal, Open And Close', async ({ page }) => {
    > 32 |   await page.getByText('Add Blog').click()
         |                                    ^
      33 |   await expect(page.getByText('Create Blog')).toBeVisible()
      34 |   await page.locator('.close-btn').click()
      35 |   await expect(page.getByText('Create Blog')).toBeHidden()
        at ./task-4.spec.js:32:36
  11 failed
    [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ──────────────────────────────
    [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ─────────────────────────────────────
    [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ─────────────────────
    [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ───────────────────────────
    [chromium] › test/task-2.spec.js:22:1 › Check List Item ────────────────────────────────────────
    [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ──────────────────────────────────────
    [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ───────────────────
    [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ─────────────────────────────────
    [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ─────────
    [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ───────────────────
    [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ───────────────
  3 did not run



#### 2nd Attempt ❌
        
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
2) In atoms/blog.ts, create an async atom to fetch data from API and update the blog list atom.
3) When App.tsx mounted, use the async atom to start fetching blogs.
4) When API is fetching, show 'Blog is loading' in App.tsx.
5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.

        

*Screenshot:*
![screenshot-task-5-1](./task-5-2.png)

        
    
*Request (7521 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: #f5f7fb;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b61ff);\n  color: #ffffff;\n  padding: 16px 24px;\n  font-size: 32px;\n  font-weight: bold;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  gap: 24px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 16px;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 12px 8px;\n  box-sizing: border-box;\n  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);\n  border: 1px solid #e5e7eb;\n}\n\n.list-item {\n  box-sizing: border-box;\n  height: 40px;\n  line-height: 40px;\n  border-radius: 8px;\n  border: 1px solid transparent;\n  padding: 0 12px;\n  margin-bottom: 8px;\n  cursor: pointer;\n  font-size: 14px;\n  font-weight: 500;\n  color: #374151;\n  background: linear-gradient(135deg, #f9fafb, #f3f4f6);\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease,\n    border-color 0.2s ease,\n    color 0.2s ease;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #eef2ff, #e0f2fe);\n  box-shadow: 0 3px 8px rgba(148, 163, 184, 0.4);\n  transform: translateY(-1px);\n  border-color: #93c5fd;\n}\n\n.list-item::after {\n  content: '›';\n  font-size: 16px;\n  color: #9ca3af;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #2563eb, #7c3aed);\n  color: #f9fafb;\n  border-color: transparent;\n  box-shadow: 0 4px 10px rgba(59, 130, 246, 0.4);\n}\n\n.list-item.selected::after {\n  color: #e5e7eb;\n}\n\n.blog-content {\n  flex: 1;\n  background: #ffffff;\n  border-radius: 12px;\n  padding: 20px 24px;\n  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);\n  border: 1px solid #e5e7eb;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #2563eb, #1d4ed8);\n  border: none;\n  color: #ffffff;\n  padding: 8px 16px;\n  border-radius: 999px;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);\n  display: inline-flex;\n  align-items: center;\n  gap: 6px;\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8, #1e3a8a);\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.6);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background: rgba(15, 23, 42, 0.35);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 50;\n}\n\n.modal-content {\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 24px 24px 20px;\n  width: 420px;\n  max-width: 90vw;\n  box-shadow: 0 20px 50px rgba(15, 23, 42, 0.35);\n  position: relative;\n  border: 1px solid #e5e7eb;\n}\n\n.modal-title {\n  font-size: 20px;\n  font-weight: 700;\n  margin: 0 0 16px;\n  color: #111827;\n}\n\n.modal-form {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.modal-label {\n  font-size: 13px;\n  font-weight: 600;\n  color: #4b5563;\n}\n\n.modal-input,\n.modal-textarea {\n  width: 100%;\n  box-sizing: border-box;\n  padding: 8px 10px;\n  border-radius: 8px;\n  border: 1px solid #d1d5db;\n  font-size: 14px;\n  font-family: inherit;\n  outline: none;\n  transition:\n    border-color 0.15s ease,\n    box-shadow 0.15s ease;\n}\n\n.modal-input:focus,\n.modal-textarea:focus {\n  border-color: #2563eb;\n  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.3);\n}\n\n.modal-textarea {\n  min-height: 100px;\n  resize: vertical;\n}\n\n.modal-actions {\n  margin-top: 16px;\n  display: flex;\n  justify-content: flex-end;\n  gap: 8px;\n}\n\n.modal-submit-btn {\n  background: linear-gradient(135deg, #2563eb, #4f46e5);\n  border: none;\n  color: #ffffff;\n  padding: 8px 16px;\n  border-radius: 999px;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);\n  transition:\n    background 0.2s ease,\n    box-shadow 0.2s ease,\n    transform 0.1s ease;\n}\n\n.modal-submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8, #4338ca);\n  box-shadow: 0 4px 10px rgba(79, 70, 229, 0.6);\n  transform: translateY(-1px);\n}\n\n.modal-submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(79, 70, 229, 0.4);\n}\n\n.modal-cancel-btn {\n  background: #f3f4f6;\n  border: none;\n  color: #374151;\n  padding: 8px 14px;\n  border-radius: 999px;\n  font-size: 14px;\n  font-weight: 500;\n  cursor: pointer;\n  transition:\n    background 0.2s ease,\n    color 0.2s ease;\n}\n\n.modal-cancel-btn:hover {\n  background: #e5e7eb;\n  color: #111827;\n}\n\n.close-btn {\n  position: absolute;\n  top: 10px;\n  right: 10px;\n  width: 28px;\n  height: 28px;\n  border-radius: 999px;\n  border: none;\n  background: #f3f4f6;\n  color: #6b7280;\n  font-size: 16px;\n  font-weight: 600;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  cursor: pointer;\n  transition:\n    background 0.2s ease,\n    color 0.2s ease,\n    transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background: #e5e7eb;\n  color: #111827;\n  transform: translateY(-1px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n}",
    "App.tsx": "import React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { useAtom } from 'jotai'\nimport { formVisibleAtom, fetchBlogsAtom, loadingAtom } from './atoms/blog'\n\nfunction App() {\n  const [formVisible] = useAtom(formVisibleAtom)\n  const [, fetchBlogs] = useAtom(fetchBlogsAtom)\n  const [loading] = useAtom(loadingAtom)\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {loading ? (\n        <div style={{ padding: '24px' }}>Blog is loading</div>\n      ) : (\n        <Main />\n      )}\n      {formVisible && <BlogForm />}\n    </div>\n  )\n}\n\nexport default App",
    "atoms/blog.ts": "import { atom } from 'jotai'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nexport const blogAtom = atom<Blog[]>([\n  { title: 'Morning', detail: 'Morning My Friends' },\n  { title: 'Travel', detail: 'I love traveling!' },\n])\n\nexport const selectedBlogTitleAtom = atom<string>('Morning')\n\nexport const formVisibleAtom = atom<boolean>(false)\n\nexport const fetchBlogsAtom = atom(\n  async (get) => {\n    const response = await fetch('/api/blogs')\n    if (!response.ok) {\n      throw new Error('Failed to fetch blogs')\n    }\n    const data: { blogs: Blog[] } = await response.json()\n    return data.blogs\n  },\n  (get, set, _arg: void) => {\n    set(loadingAtom, true)\n    get(fetchBlogsAtom)\n      .then((blogs) => {\n        set(blogAtom, blogs)\n        if (blogs.length > 0) {\n          set(selectedBlogTitleAtom, blogs[0].title)\n        }\n      })\n      .catch(() => {})\n      .finally(() => {\n        set(loadingAtom, false)\n      })\n  }\n)\n\nexport const loadingAtom = atom<boolean>(false)",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <article className=\"blog-content\">\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState, FormEvent } from 'react'\nimport { useAtom } from 'jotai'\nimport { blogAtom, formVisibleAtom } from '../atoms/blog'\n\nfunction BlogForm() {\n  const [, setFormVisible] = useAtom(formVisibleAtom)\n  const [blogs, setBlogs] = useAtom(blogAtom)\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  const handleClose = () => {\n    setFormVisible(false)\n  }\n\n  const handleSubmit = (e: FormEvent) => {\n    e.preventDefault()\n    if (!title.trim() || !detail.trim()) return\n    setBlogs([...blogs, { title: title.trim(), detail: detail.trim() }])\n    setTitle('')\n    setDetail('')\n    setFormVisible(false)\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-content\">\n        <button className=\"close-btn\" onClick={handleClose}>\n          x\n        </button>\n        <h2 className=\"modal-title\">Create Blog</h2>\n        <form className=\"modal-form\" onSubmit={handleSubmit}>\n          <label className=\"modal-label\">\n            Title\n            <input\n              className=\"modal-input\"\n              type=\"text\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n            />\n          </label>\n          <label className=\"modal-label\">\n            Detail\n            <textarea\n              className=\"modal-textarea\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Write your blog content...\"\n            />\n          </label>\n          <div className=\"modal-actions\">\n            <button\n              type=\"button\"\n              className=\"modal-cancel-btn\"\n              onClick={handleClose}\n            >\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"modal-submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\nimport { useAtom } from 'jotai'\nimport { selectedBlogTitleAtom } from '../atoms/blog'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const [selectedTitle, setSelectedTitle] = useAtom(selectedBlogTitleAtom)\n\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${blog.title === selectedTitle ? 'selected' : ''}`}\n          onClick={() => setSelectedTitle(blog.title)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useAtom } from 'jotai'\nimport { formVisibleAtom, loadingAtom } from '../atoms/blog'\n\nfunction Header() {\n  const [, setFormVisible] = useAtom(formVisibleAtom)\n  const [loading] = useAtom(loadingAtom)\n\n  const handleClick = () => {\n    if (!loading) {\n      setFormVisible(true)\n    }\n  }\n\n  return (\n    <header className=\"header\">\n      <span>Hello Blog</span>\n      <button className=\"add-blog-btn\" onClick={handleClick} disabled={loading}>\n        + Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useAtom } from 'jotai'\nimport { blogAtom, selectedBlogTitleAtom } from '../atoms/blog'\n\nfunction Main() {\n  const [blogs] = useAtom(blogAtom)\n  const [selectedTitle] = useAtom(selectedBlogTitleAtom)\n\n  const selectedBlog =\n    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\nimport { Provider } from 'jotai'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <Provider>\n    <App />\n  </Provider>\n)"
  },
  "type": "normal",
  "task": "1) An API is prepared, here is the docs of API:\nGET /api/blogs\n<response_definition>\n  interface Response {\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) In atoms/blog.ts, create an async atom to fetch data from API and update the blog list atom.\n3) When App.tsx mounted, use the async atom to start fetching blogs.\n4) When API is fetching, show 'Blog is loading' in App.tsx.\n5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.\n",
  "error": "> @web-bench/jotai@0.0.1 test\n> npx @web-bench/test-util 5\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 14 tests using 9 workers\n  1) [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ─────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.list-item:has-text(\"Travel\")')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.list-item:has-text(\"Travel\")')\n      32 |\n      33 | test('Check Travel Item', async ({ page }) => {\n    > 34 |   await expect(page.locator('.list-item:has-text(\"Travel\")')).toBeVisible()\n         |                                                               ^\n      35 |   await expect(page.getByText('I love traveling!')).toBeHidden()\n      36 |\n      37 |   const c1 = await getOffset(page, '.list-item:has-text(\"Travel\")')\n        at ./task-2.spec.js:34:63\n  2) [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ─────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('Hello Blog')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('Hello Blog')\n      21 |\n      22 | test('Check Hello World Existed', async ({ page }) => {\n    > 23 |   await expect(page.getByText('Hello Blog')).toBeVisible()\n         |                                              ^\n      24 | })\n      25 |\n      26 | test('Check Blog Existed', async ({ page }) => {\n        at ./task-1.spec.js:23:46\n  3) [chromium] › test/task-2.spec.js:22:1 › Check List Item ───────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.list-item:has-text(\"Morning\")')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.list-item:has-text(\"Morning\")')\n      21 |\n      22 | test('Check List Item', async ({ page }) => {\n    > 23 |   await expect(page.locator('.list-item:has-text(\"Morning\")')).toBeVisible()\n         |                                                                ^\n      24 |\n      25 |   const c1 = await getOffset(page, '.list-item:has-text(\"Morning\")')\n      26 |\n        at ./task-2.spec.js:23:64\n  4) [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.blog-title:has-text(\"Morning\")')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.blog-title:has-text(\"Morning\")')\n      25 |\n      26 | test('Check Blog Existed', async ({ page }) => {\n    > 27 |   await expect(page.locator('.blog-title:has-text(\"Morning\")')).toBeVisible()\n         |                                                                 ^\n      28 |   await expect(page.getByText('Morning My Friends')).toBeVisible()\n      29 | })\n      30 |\n        at ./task-1.spec.js:27:65\n  5) [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ──────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.blog-title')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.blog-title')\n      39 |   const blogTitle = page.locator('.blog-title')\n      40 |\n    > 41 |   await expect(blogTitle).toBeVisible()\n         |                           ^\n      42 |\n      43 |   const titleBox = await getOffset(page, '.blog-title')\n      44 |   expect(titleBox.width).toBeLessThanOrEqual(200)\n        at ./task-1.spec.js:41:27\n  6) [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ──────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('Blog is loading')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('Blog is loading')\n      30 |\n      31 |   test('Check Loading', async ({ page }) => {\n    > 32 |     await expect(page.getByText('Blog is loading')).toBeVisible()\n         |                                                     ^\n      33 |     await expect(page.getByText('Add Blog')).toBeDisabled()\n      34 |   })\n      35 |\n        at ./task-5.spec.js:32:53\n  7) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.list-item:has-text(\"Travel\")')\n      21 | test('Check Select List Item', async ({ page }) => {\n      22 |   const travelListItem = page.locator('.list-item:has-text(\"Travel\")')\n    > 23 |   await travelListItem.click()\n         |                        ^\n      24 |   await expect(page.getByText('I love traveling!')).toBeVisible()\n      25 |\n      26 |   const morningListItem = page.locator('.list-item:has-text(\"Morning\")')\n        at ./task-3.spec.js:23:24\n  8) [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.evaluate: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator(':text(\"Hello Blog\")').first()\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at getOffset (./.index.js:98:10)\n        at ./task-1.spec.js:32:20\n  9) [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      21 |\n      22 | test('Check Close Button place in the right of modal', async ({ page }) => {\n    > 23 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      24 |\n      25 |   const c1 = await getOffset(page, '.close-btn')\n      26 |   const c2 = await getOffset(page, ':text(\"Create Blog\")')\n        at ./task-4.spec.js:23:36\n  10) [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ─────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.evaluate: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.list-item:has-text(\"Morning\")').first()\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at getOffset (./.index.js:98:10)\n        at ./task-2.spec.js:46:20\n  11) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ─────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      30 |\n      31 | test('Check Add Blog Modal, Open And Close', async ({ page }) => {\n    > 32 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      33 |   await expect(page.getByText('Create Blog')).toBeVisible()\n      34 |   await page.locator('.close-btn').click()\n      35 |   await expect(page.getByText('Create Blog')).toBeHidden()\n        at ./task-4.spec.js:32:36\n  11 failed\n    [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ──────────────────────────────\n    [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ─────────────────────────────────────\n    [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ─────────────────────\n    [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ───────────────────────────\n    [chromium] › test/task-2.spec.js:22:1 › Check List Item ────────────────────────────────────────\n    [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ──────────────────────────────────────\n    [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ───────────────────\n    [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ─────────────────────────────────\n    [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ─────────\n    [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ───────────────────\n    [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ───────────────\n  3 did not run"
}
```
        
        
*Response (3643 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: #f5f7fb;
}

.App {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #7b61ff);
  color: #ffffff;
  padding: 16px 24px;
  font-size: 32px;
  font-weight: bold;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.main {
  flex: 1;
  padding: 24px;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  gap: 24px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 8px;
}

.blog-list {
  width: 300px;
  margin-right: 16px;
  background: #ffffff;
  border-radius: 12px;
  padding: 12px 8px;
  box-sizing: border-box;
  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
  border: 1px solid #e5e7eb;
}

.list-item {
  box-sizing: border-box;
  height: 40px;
  line-height: 40px;
  border-radius: 8px;
  border: 1px solid transparent;
  padding: 0 12px;
  margin-bottom: 8px;
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  background: linear-gradient(135deg, #f9fafb, #f3f4f6);
  display: flex;
  align-items: center;
  justify-content: space-between;
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease,
    border-color 0.2s ease,
    color 0.2s ease;
}

.list-item:hover {
  background: linear-gradient(135deg, #eef2ff, #e0f2fe);
  box-shadow: 0 3px 8px rgba(148, 163, 184, 0.4);
  transform: translateY(-1px);
  border-color: #93c5fd;
}

.list-item::after {
  content: '›';
  font-size: 16px;
  color: #9ca3af;
}

.list-item.selected {
  background: linear-gradient(135deg, #2563eb, #7c3aed);
  color: #f9fafb;
  border-color: transparent;
  box-shadow: 0 4px 10px rgba(59, 130, 246, 0.4);
}

.list-item.selected::after {
  color: #e5e7eb;
}

.blog-content {
  flex: 1;
  background: #ffffff;
  border-radius: 12px;
  padding: 20px 24px;
  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
  border: 1px solid #e5e7eb;
}

.add-blog-btn {
  background: linear-gradient(135deg, #2563eb, #1d4ed8);
  border: none;
  color: #ffffff;
  padding: 8px 16px;
  border-radius: 999px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);
  display: inline-flex;
  align-items: center;
  gap: 6px;
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #1d4ed8, #1e3a8a);
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.6);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);
}

.add-blog-btn:disabled {
  cursor: not-allowed;
  opacity: 0.6;
  box-shadow: none;
}

.modal-overlay {
  position: fixed;
  inset: 0;
  background: rgba(15, 23, 42, 0.35);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 50;
}

.modal-content {
  background: #ffffff;
  border-radius: 16px;
  padding: 24px 24px 20px;
  width: 420px;
  max-width: 90vw;
  box-shadow: 0 20px 50px rgba(15, 23, 42, 0.35);
  position: relative;
  border: 1px solid #e5e7eb;
}

.modal-title {
  font-size: 20px;
  font-weight: 700;
  margin: 0 0 16px;
  color: #111827;
}

.modal-form {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.modal-label {
  font-size: 13px;
  font-weight: 600;
  color: #4b5563;
}

.modal-input,
.modal-textarea {
  width: 100%;
  box-sizing: border-box;
  padding: 8px 10px;
  border-radius: 8px;
  border: 1px solid #d1d5db;
  font-size: 14px;
  font-family: inherit;
  outline: none;
  transition:
    border-color 0.15s ease,
    box-shadow 0.15s ease;
}

.modal-input:focus,
.modal-textarea:focus {
  border-color: #2563eb;
  box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.3);
}

.modal-textarea {
  min-height: 100px;
  resize: vertical;
}

.modal-actions {
  margin-top: 16px;
  display: flex;
  justify-content: flex-end;
  gap: 8px;
}

.modal-submit-btn {
  background: linear-gradient(135deg, #2563eb, #4f46e5);
  border: none;
  color: #ffffff;
  padding: 8px 16px;
  border-radius: 999px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 2px 6px rgba(37, 99, 235, 0.4);
  transition:
    background 0.2s ease,
    box-shadow 0.2s ease,
    transform 0.1s ease;
}

.modal-submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8, #4338ca);
  box-shadow: 0 4px 10px rgba(79, 70, 229, 0.6);
  transform: translateY(-1px);
}

.modal-submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(79, 70, 229, 0.4);
}

.modal-cancel-btn {
  background: #f3f4f6;
  border: none;
  color: #374151;
  padding: 8px 14px;
  border-radius: 999px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition:
    background 0.2s ease,
    color 0.2s ease;
}

.modal-cancel-btn:hover {
  background: #e5e7eb;
  color: #111827;
}

.close-btn {
  position: absolute;
  top: 10px;
  right: 10px;
  width: 28px;
  height: 28px;
  border-radius: 999px;
  border: none;
  background: #f3f4f6;
  color: #6b7280;
  font-size: 16px;
  font-weight: 600;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition:
    background 0.2s ease,
    color 0.2s ease,
    transform 0.1s ease;
}

.close-btn:hover {
  background: #e5e7eb;
  color: #111827;
  transform: translateY(-1px);
}

.close-btn:active {
  transform: translateY(0);
}
```
  
  

```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useAtom } from 'jotai'
import { formVisibleAtom, fetchBlogsAtom, loadingAtom } from './atoms/blog'

function App() {
  const [formVisible] = useAtom(formVisibleAtom)
  const [, fetchBlogs] = useAtom(fetchBlogsAtom)
  const [loading] = useAtom(loadingAtom)

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {loading ? (
        <div style={{ padding: '24px' }}>Blog is loading</div>
      ) : (
        <Main />
      )}
      {formVisible && <BlogForm />}
    </div>
  )
}

export default App
```
  
  

```ts
atoms/blog.ts
import { atom } from 'jotai'

type Blog = {
  title: string
  detail: string
}

export const blogAtom = atom<Blog[]>([
  { title: 'Morning', detail: 'Morning My Friends' },
  { title: 'Travel', detail: 'I love traveling!' },
])

export const selectedBlogTitleAtom = atom<string>('Morning')

export const formVisibleAtom = atom<boolean>(false)

export const loadingAtom = atom<boolean>(false)

export const fetchBlogsAtom = atom(
  async (get) => {
    const response = await fetch('/api/blogs')
    if (!response.ok) {
      throw new Error('Failed to fetch blogs')
    }
    const data: { blogs: Blog[] } = await response.json()
    return data.blogs
  },
  (get, set, _arg: void) => {
    set(loadingAtom, true)
    get(fetchBlogsAtom)
      .then((blogs) => {
        if (blogs && blogs.length > 0) {
          set(blogAtom, blogs)
          set(selectedBlogTitleAtom, blogs[0].title)
        }
      })
      .catch(() => {})
      .finally(() => {
        set(loadingAtom, false)
      })
  }
)
```
  
  

```tsx
components/Blog.tsx
import React from 'react'

type BlogProps = {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  return (
    <article className="blog-content">
      <h2 className="blog-title">{title}</h2>
      <p>{detail}</p>
    </article>
  )
}

export default Blog
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState, FormEvent } from 'react'
import { useAtom } from 'jotai'
import { blogAtom, formVisibleAtom } from '../atoms/blog'

function BlogForm() {
  const [, setFormVisible] = useAtom(formVisibleAtom)
  const [blogs, setBlogs] = useAtom(blogAtom)
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  const handleClose = () => {
    setFormVisible(false)
  }

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault()
    if (!title.trim() || !detail.trim()) return
    setBlogs([...blogs, { title: title.trim(), detail: detail.trim() }])
    setTitle('')
    setDetail('')
    setFormVisible(false)
  }

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <button className="close-btn" onClick={handleClose}>
          x
        </button>
        <h2 className="modal-title">Create Blog</h2>
        <form className="modal-form" onSubmit={handleSubmit}>
          <label className="modal-label">
            Title
            <input
              className="modal-input"
              type="text"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
            />
          </label>
          <label className="modal-label">
            Detail
            <textarea
              className="modal-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write your blog content..."
            />
          </label>
          <div className="modal-actions">
            <button
              type="button"
              className="modal-cancel-btn"
              onClick={handleClose}
            >
              Cancel
            </button>
            <button type="submit" className="modal-submit-btn">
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
import { useAtom } from 'jotai'
import { selectedBlogTitleAtom } from '../atoms/blog'

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
}

function BlogList({ blogs }: BlogListProps) {
  const [selectedTitle, setSelectedTitle] = useAtom(selectedBlogTitleAtom)

  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${blog.title === selectedTitle ? 'selected' : ''}`}
          onClick={() => setSelectedTitle(blog.title)}
        >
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
import { useAtom } from 'jotai'
import { formVisibleAtom, loadingAtom } from '../atoms/blog'

function Header() {
  const [, setFormVisible] = useAtom(formVisibleAtom)
  const [loading] = useAtom(loadingAtom)

  const handleClick = () => {
    if (!loading) {
      setFormVisible(true)
    }
  }

  return (
    <header className="header">
      <span>Hello Blog</span>
      <button className="add-blog-btn" onClick={handleClick} disabled={loading}>
        + Add Blog
      </button>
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
import { useAtom } from 'jotai'
import { blogAtom, selectedBlogTitleAtom } from '../atoms/blog'

function Main() {
  const [blogs] = useAtom(blogAtom)
  const [selectedTitle] = useAtom(selectedBlogTitleAtom)

  const selectedBlog =
    blogs.find((blog) => blog.title === selectedTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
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
import { Provider } from 'jotai'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <Provider>
    <App />
  </Provider>
)
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/jotai@0.0.1 test
> npx @web-bench/test-util 5
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 14 tests using 9 workers
  1) [chromium] › test/task-2.spec.js:22:1 › Check List Item ───────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Morning")')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.list-item:has-text("Morning")')
      21 |
      22 | test('Check List Item', async ({ page }) => {
    > 23 |   await expect(page.locator('.list-item:has-text("Morning")')).toBeVisible()
         |                                                                ^
      24 |
      25 |   const c1 = await getOffset(page, '.list-item:has-text("Morning")')
      26 |
        at ./task-2.spec.js:23:64
  2) [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ──────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.blog-title')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.blog-title')
      39 |   const blogTitle = page.locator('.blog-title')
      40 |
    > 41 |   await expect(blogTitle).toBeVisible()
         |                           ^
      42 |
      43 |   const titleBox = await getOffset(page, '.blog-title')
      44 |   expect(titleBox.width).toBeLessThanOrEqual(200)
        at ./task-1.spec.js:41:27
  3) [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.blog-title:has-text("Morning")')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.blog-title:has-text("Morning")')
      25 |
      26 | test('Check Blog Existed', async ({ page }) => {
    > 27 |   await expect(page.locator('.blog-title:has-text("Morning")')).toBeVisible()
         |                                                                 ^
      28 |   await expect(page.getByText('Morning My Friends')).toBeVisible()
      29 | })
      30 |
        at ./task-1.spec.js:27:65
  4) [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ─────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Travel")')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.list-item:has-text("Travel")')
      32 |
      33 | test('Check Travel Item', async ({ page }) => {
    > 34 |   await expect(page.locator('.list-item:has-text("Travel")')).toBeVisible()
         |                                                               ^
      35 |   await expect(page.getByText('I love traveling!')).toBeHidden()
      36 |
      37 |   const c1 = await getOffset(page, '.list-item:has-text("Travel")')
        at ./task-2.spec.js:34:63
  5) [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ─────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Hello Blog')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for getByText('Hello Blog')
      21 |
      22 | test('Check Hello World Existed', async ({ page }) => {
    > 23 |   await expect(page.getByText('Hello Blog')).toBeVisible()
         |                                              ^
      24 | })
      25 |
      26 | test('Check Blog Existed', async ({ page }) => {
        at ./task-1.spec.js:23:46
  6) [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ──────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Blog is loading')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for getByText('Blog is loading')
      30 |
      31 |   test('Check Loading', async ({ page }) => {
    > 32 |     await expect(page.getByText('Blog is loading')).toBeVisible()
         |                                                     ^
      33 |     await expect(page.getByText('Add Blog')).toBeDisabled()
      34 |   })
      35 |
        at ./task-5.spec.js:32:53
  7) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.list-item:has-text("Travel")')
      21 | test('Check Select List Item', async ({ page }) => {
      22 |   const travelListItem = page.locator('.list-item:has-text("Travel")')
    > 23 |   await travelListItem.click()
         |                        ^
      24 |   await expect(page.getByText('I love traveling!')).toBeVisible()
      25 |
      26 |   const morningListItem = page.locator('.list-item:has-text("Morning")')
        at ./task-3.spec.js:23:24
  8) [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      21 |
      22 | test('Check Close Button place in the right of modal', async ({ page }) => {
    > 23 |   await page.getByText('Add Blog').click()
         |                                    ^
      24 |
      25 |   const c1 = await getOffset(page, '.close-btn')
      26 |   const c2 = await getOffset(page, ':text("Create Blog")')
        at ./task-4.spec.js:23:36
  9) [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ──────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.evaluate: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.list-item:has-text("Morning")').first()
       at ../../../libraries/test-util/.index.js:105
      103 |  */
      104 | async function getOffsetByLocator(locator) {
    > 105 |   return locator.evaluate((el) => {
          |                  ^
      106 |     /**
      107 |      * @param {HTMLElement | SVGElement} el
      108 |      * @see https://stackoverflow.com/a/28222246/1835843
        at getOffsetByLocator (./.index.js:105:18)
        at getOffset (./.index.js:98:10)
        at ./task-2.spec.js:46:20
  10) [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ───────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.evaluate: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator(':text("Hello Blog")').first()
       at ../../../libraries/test-util/.index.js:105
      103 |  */
      104 | async function getOffsetByLocator(locator) {
    > 105 |   return locator.evaluate((el) => {
          |                  ^
      106 |     /**
      107 |      * @param {HTMLElement | SVGElement} el
      108 |      * @see https://stackoverflow.com/a/28222246/1835843
        at getOffsetByLocator (./.index.js:105:18)
        at getOffset (./.index.js:98:10)
        at ./task-1.spec.js:32:20
  11) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ─────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      30 |
      31 | test('Check Add Blog Modal, Open And Close', async ({ page }) => {
    > 32 |   await page.getByText('Add Blog').click()
         |                                    ^
      33 |   await expect(page.getByText('Create Blog')).toBeVisible()
      34 |   await page.locator('.close-btn').click()
      35 |   await expect(page.getByText('Create Blog')).toBeHidden()
        at ./task-4.spec.js:32:36
  11 failed
    [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ──────────────────────────────
    [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ─────────────────────────────────────
    [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ─────────────────────
    [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ───────────────────────────
    [chromium] › test/task-2.spec.js:22:1 › Check List Item ────────────────────────────────────────
    [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ──────────────────────────────────────
    [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ───────────────────
    [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ─────────────────────────────────
    [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ─────────
    [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ───────────────────
    [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ───────────────
  3 did not run


			  
			  
