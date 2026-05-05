
	  
# Evaluation Report for Jotai
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 17:58:08
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 20% |
|pass@2 | 20% |
|error@1 | 5% |
|inputTokens|15710|
|outputTokens|9300|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 1150 | 528 |
|task-2|✅ |- | 1585 | 873 |
|task-3|✅ |- | 1813 | 1236 |
|task-4|✅ |- | 2226 | 2570 |
|task-5|❌ |❌ | 8936 | 4093 |

  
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

        
    
*Request (1150 inputTokens):*
        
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
        
        
*Response (528 outputTokens):*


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
  color: #fff;
  padding: 16px 24px;
  font-size: 28px;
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
2) Create atoms/blog.ts, use Jotai to create an atom with blog data, initialState is: 
```
[{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}]
```
2) In Main.tsx, render BlogList with the data from the atom (by using useAtom hook to access the blog data)
3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. 
4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.

        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (1585 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: #fff;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}\n\n.blog-detail {\n  font-size: 16px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\n\nconst Main: React.FC = () => {\n  const mockBlog = { title: 'Morning', detail: 'Morning My Friends' }\n\n  return (\n    <main className=\"main\">\n      <Blog title={mockBlog.title} detail={mockBlog.detail} />\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'.\n2) Create atoms/blog.ts, use Jotai to create an atom with blog data, initialState is: \n```\n[{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}]\n```\n2) In Main.tsx, render BlogList with the data from the atom (by using useAtom hook to access the blog data)\n3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. \n4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.\n"
}
```
        
        
*Response (873 outputTokens):*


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
  color: #fff;
  padding: 16px 24px;
  font-size: 28px;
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

.blog-detail {
  font-size: 16px;
}

.blog-list {
  width: 300px;
  box-sizing: border-box;
  margin-right: 24px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  border: 1px solid #ccc;
  display: flex;
  align-items: center;
  padding: 0 8px;
  cursor: pointer;
}

.main-content {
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
import { useAtom } from 'jotai'
import { blogAtom } from '../atoms/blog'

const Main: React.FC = () => {
  const [blogs] = useAtom(blogAtom)
  const firstBlog = blogs[0]

  return (
    <main className="main">
      <div className="blog-list">
        <BlogList blogs={blogs} />
      </div>
      <div className="main-content">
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

const BlogList: React.FC<BlogListProps> = ({ blogs }) => {
  return (
    <div>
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
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 
2) Set 'Morning' as the default selected blog. 
3) Beautify the List without changing the size of List Item
4) Use Jotai to manage the selected blog

        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (1813 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: #fff;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}\n\n.blog-detail {\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  box-sizing: border-box;\n  margin-right: 24px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  border: 1px solid #ccc;\n  display: flex;\n  align-items: center;\n  padding: 0 8px;\n  cursor: pointer;\n}\n\n.main-content {\n  flex: 1;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "atoms/blog.ts": "import { atom } from 'jotai'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nexport const blogAtom = atom<Blog[]>([\n  { title: 'Morning', detail: 'Morning My Friends' },\n  { title: 'Travel', detail: 'I love traveling!' },\n])",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  return (\n    <div>\n      {blogs.map((blog, index) => (\n        <div key={index} className=\"list-item\">\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useAtom } from 'jotai'\nimport { blogAtom } from '../atoms/blog'\n\nconst Main: React.FC = () => {\n  const [blogs] = useAtom(blogAtom)\n  const firstBlog = blogs[0]\n\n  return (\n    <main className=\"main\">\n      <div className=\"blog-list\">\n        <BlogList blogs={blogs} />\n      </div>\n      <div className=\"main-content\">\n        <Blog title={firstBlog.title} detail={firstBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. \n2) Set 'Morning' as the default selected blog. \n3) Beautify the List without changing the size of List Item\n4) Use Jotai to manage the selected blog\n"
}
```
        
        
*Response (1236 outputTokens):*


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
  color: #fff;
  padding: 16px 24px;
  font-size: 28px;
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

.blog-detail {
  font-size: 16px;
}

.blog-list {
  width: 300px;
  box-sizing: border-box;
  margin-right: 24px;
}

.blog-list-inner {
  border-radius: 12px;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.06);
  background: #ffffff;
  overflow: hidden;
  border: 1px solid #e0e0e0;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  border-bottom: 1px solid #eee;
  display: flex;
  align-items: center;
  padding: 0 12px;
  cursor: pointer;
  font-size: 14px;
  color: #333;
  background: linear-gradient(to right, #ffffff, #fafafa);
  transition: background 0.2s ease, color 0.2s ease, padding-left 0.2s ease,
    box-shadow 0.2s ease;
}

.list-item:last-child {
  border-bottom: none;
}

.list-item:hover {
  background: linear-gradient(to right, #f5f9ff, #eef4ff);
  padding-left: 16px;
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #72b4ff);
  color: #ffffff;
  font-weight: 600;
  box-shadow: inset 3px 0 0 rgba(0, 0, 0, 0.08);
}

.main-content {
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

export const selectedBlogIndexAtom = atom<number>(0)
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

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
  selectedIndex: number
  onSelect: (index: number) => void
}

const BlogList: React.FC<BlogListProps> = ({
  blogs,
  selectedIndex,
  onSelect,
}) => {
  return (
    <div className="blog-list-inner">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${selectedIndex === index ? 'selected' : ''}`}
          onClick={() => onSelect(index)}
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
import { useAtom } from 'jotai'
import { blogAtom, selectedBlogIndexAtom } from '../atoms/blog'

const Main: React.FC = () => {
  const [blogs] = useAtom(blogAtom)
  const [selectedIndex, setSelectedIndex] = useAtom(selectedBlogIndexAtom)
  const selectedBlog = blogs[selectedIndex] ?? blogs[0]

  return (
    <main className="main">
      <div className="blog-list">
        <BlogList
          blogs={blogs}
          selectedIndex={selectedIndex}
          onSelect={setSelectedIndex}
        />
      </div>
      <div className="main-content">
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

        
    
*Request (2226 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: #fff;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}\n\n.blog-detail {\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  box-sizing: border-box;\n  margin-right: 24px;\n}\n\n.blog-list-inner {\n  border-radius: 12px;\n  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.06);\n  background: #ffffff;\n  overflow: hidden;\n  border: 1px solid #e0e0e0;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  border-bottom: 1px solid #eee;\n  display: flex;\n  align-items: center;\n  padding: 0 12px;\n  cursor: pointer;\n  font-size: 14px;\n  color: #333;\n  background: linear-gradient(to right, #ffffff, #fafafa);\n  transition: background 0.2s ease, color 0.2s ease, padding-left 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.list-item:last-child {\n  border-bottom: none;\n}\n\n.list-item:hover {\n  background: linear-gradient(to right, #f5f9ff, #eef4ff);\n  padding-left: 16px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #72b4ff);\n  color: #ffffff;\n  font-weight: 600;\n  box-shadow: inset 3px 0 0 rgba(0, 0, 0, 0.08);\n}\n\n.main-content {\n  flex: 1;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "atoms/blog.ts": "import { atom } from 'jotai'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nexport const blogAtom = atom<Blog[]>([\n  { title: 'Morning', detail: 'Morning My Friends' },\n  { title: 'Travel', detail: 'I love traveling!' },\n])\n\nexport const selectedBlogIndexAtom = atom<number>(0)",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelect: (index: number) => void\n}\n\nconst BlogList: React.FC<BlogListProps> = ({\n  blogs,\n  selectedIndex,\n  onSelect,\n}) => {\n  return (\n    <div className=\"blog-list-inner\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${selectedIndex === index ? 'selected' : ''}`}\n          onClick={() => onSelect(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useAtom } from 'jotai'\nimport { blogAtom, selectedBlogIndexAtom } from '../atoms/blog'\n\nconst Main: React.FC = () => {\n  const [blogs] = useAtom(blogAtom)\n  const [selectedIndex, setSelectedIndex] = useAtom(selectedBlogIndexAtom)\n  const selectedBlog = blogs[selectedIndex] ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <div className=\"blog-list\">\n        <BlogList\n          blogs={blogs}\n          selectedIndex={selectedIndex}\n          onSelect={setSelectedIndex}\n        />\n      </div>\n      <div className=\"main-content\">\n        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. \n2) Use Jotai to manage the 'formVisible' state with formVisibleAtom. When formVisible is true, the BlogForm should be displayed, otherwise, it should be hidden.\n3) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. \n4) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it.\n5) Place the BlogForm component in App.tsx.\n"
}
```
        
        
*Response (2570 outputTokens):*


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
  color: #fff;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-right {
  display: flex;
  align-items: center;
}

.add-blog-btn {
  padding: 8px 16px;
  background: linear-gradient(135deg, #4a90e2, #72b4ff);
  border: none;
  border-radius: 999px;
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.3);
  transition: transform 0.1s ease, box-shadow 0.1s ease, background 0.2s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #3a7bd5, #5fa5ff);
  box-shadow: 0 6px 14px rgba(74, 144, 226, 0.4);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 7px rgba(74, 144, 226, 0.3);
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

.blog-detail {
  font-size: 16px;
}

.blog-list {
  width: 300px;
  box-sizing: border-box;
  margin-right: 24px;
}

.blog-list-inner {
  border-radius: 12px;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.06);
  background: #ffffff;
  overflow: hidden;
  border: 1px solid #e0e0e0;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  border-bottom: 1px solid #eee;
  display: flex;
  align-items: center;
  padding: 0 12px;
  cursor: pointer;
  font-size: 14px;
  color: #333;
  background: linear-gradient(to right, #ffffff, #fafafa);
  transition: background 0.2s ease, color 0.2s ease, padding-left 0.2s ease,
    box-shadow 0.2s ease;
}

.list-item:last-child {
  border-bottom: none;
}

.list-item:hover {
  background: linear-gradient(to right, #f5f9ff, #eef4ff);
  padding-left: 16px;
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #72b4ff);
  color: #ffffff;
  font-weight: 600;
  box-shadow: inset 3px 0 0 rgba(0, 0, 0, 0.08);
}

.main-content {
  flex: 1;
}

/* BlogForm Modal Styles */
.modal-overlay {
  position: fixed;
  inset: 0;
  background: rgba(15, 23, 42, 0.45);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 999;
}

.modal {
  width: 420px;
  max-width: 90vw;
  background: #ffffff;
  border-radius: 18px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.35),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  position: relative;
  padding: 24px 24px 20px;
  box-sizing: border-box;
}

.modal-header {
  font-size: 20px;
  font-weight: 700;
  color: #111827;
  margin-bottom: 16px;
  padding-right: 24px;
}

.close-btn {
  position: absolute;
  top: 14px;
  right: 14px;
  width: 28px;
  height: 28px;
  border-radius: 999px;
  border: none;
  background: rgba(148, 163, 184, 0.16);
  color: #4b5563;
  font-size: 16px;
  font-weight: 700;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition:
    background 0.15s ease,
    transform 0.1s ease,
    box-shadow 0.15s ease,
    color 0.15s ease;
}

.close-btn:hover {
  background: rgba(148, 163, 184, 0.3);
  color: #111827;
  box-shadow: 0 4px 10px rgba(15, 23, 42, 0.18);
  transform: translateY(-0.5px);
}

.close-btn:active {
  transform: translateY(0);
  box-shadow: none;
}

.modal-body {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.modal-label {
  font-size: 13px;
  font-weight: 600;
  color: #4b5563;
  margin-bottom: 4px;
}

.modal-input,
.modal-textarea {
  width: 100%;
  box-sizing: border-box;
  padding: 8px 10px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 14px;
  outline: none;
  transition:
    border-color 0.15s ease,
    box-shadow 0.15s ease,
    background 0.15s ease;
}

.modal-input:focus,
.modal-textarea:focus {
  border-color: #4a90e2;
  box-shadow: 0 0 0 1px rgba(74, 144, 226, 0.35);
  background: #f9fbff;
}

.modal-textarea {
  min-height: 100px;
  resize: vertical;
}

.modal-footer {
  margin-top: 16px;
  display: flex;
  justify-content: flex-end;
  gap: 8px;
}

.modal-submit-btn {
  padding: 8px 18px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-size: 14px;
  font-weight: 600;
  background: linear-gradient(135deg, #4a90e2, #72b4ff);
  color: #ffffff;
  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);
  transition:
    background 0.15s ease,
    box-shadow 0.15s ease,
    transform 0.1s ease;
}

.modal-submit-btn:hover {
  background: linear-gradient(135deg, #3a7bd5, #5fa5ff);
  box-shadow: 0 6px 14px rgba(74, 144, 226, 0.45);
  transform: translateY(-1px);
}

.modal-submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 7px rgba(74, 144, 226, 0.35);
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

export const selectedBlogIndexAtom = atom<number>(0)

export const formVisibleAtom = atom<boolean>(false)
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { useAtom } from 'jotai'
import { formVisibleAtom } from '../atoms/blog'

const Header: React.FC = () => {
  const [, setFormVisible] = useAtom(formVisibleAtom)

  const handleAddBlogClick = () => {
    setFormVisible(true)
  }

  return (
    <header className="header">
      <div>Hello Blog</div>
      <div className="header-right">
        <button className="add-blog-btn" onClick={handleAddBlogClick}>
          Add Blog
        </button>
      </div>
    </header>
  )
}

export default Header
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'
import { useAtom } from 'jotai'
import { blogAtom, formVisibleAtom } from '../atoms/blog'

const BlogForm: React.FC = () => {
  const [blogs, setBlogs] = useAtom(blogAtom)
  const [formVisible, setFormVisible] = useAtom(formVisibleAtom)

  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  const handleClose = () => {
    setFormVisible(false)
  }

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (!title.trim() || !detail.trim()) return

    setBlogs([...blogs, { title: title.trim(), detail: detail.trim() }])
    setTitle('')
    setDetail('')
    setFormVisible(false)
  }

  if (!formVisible) {
    return null
  }

  return (
    <div className="modal-overlay">
      <div className="modal">
        <button className="close-btn" onClick={handleClose}>
          x
        </button>
        <div className="modal-header">Create Blog</div>
        <form onSubmit={handleSubmit}>
          <div className="modal-body">
            <div>
              <label className="modal-label" htmlFor="blog-title">
                Title
              </label>
              <input
                id="blog-title"
                className="modal-input"
                type="text"
                value={title}
                onChange={(e) => setTitle(e.target.value)}
                placeholder="Enter blog title"
              />
            </div>
            <div>
              <label className="modal-label" htmlFor="blog-detail">
                Detail
              </label>
              <textarea
                id="blog-detail"
                className="modal-textarea"
                value={detail}
                onChange={(e) => setDetail(e.target.value)}
                placeholder="Write something interesting..."
              />
            </div>
          </div>
          <div className="modal-footer">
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

        
    
*Request (4119 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: #fff;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.header-right {\n  display: flex;\n  align-items: center;\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  background: linear-gradient(135deg, #4a90e2, #72b4ff);\n  border: none;\n  border-radius: 999px;\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.3);\n  transition: transform 0.1s ease, box-shadow 0.1s ease, background 0.2s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #3a7bd5, #5fa5ff);\n  box-shadow: 0 6px 14px rgba(74, 144, 226, 0.4);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 3px 7px rgba(74, 144, 226, 0.3);\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}\n\n.blog-detail {\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  box-sizing: border-box;\n  margin-right: 24px;\n}\n\n.blog-list-inner {\n  border-radius: 12px;\n  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.06);\n  background: #ffffff;\n  overflow: hidden;\n  border: 1px solid #e0e0e0;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  border-bottom: 1px solid #eee;\n  display: flex;\n  align-items: center;\n  padding: 0 12px;\n  cursor: pointer;\n  font-size: 14px;\n  color: #333;\n  background: linear-gradient(to right, #ffffff, #fafafa);\n  transition: background 0.2s ease, color 0.2s ease, padding-left 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.list-item:last-child {\n  border-bottom: none;\n}\n\n.list-item:hover {\n  background: linear-gradient(to right, #f5f9ff, #eef4ff);\n  padding-left: 16px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #72b4ff);\n  color: #ffffff;\n  font-weight: 600;\n  box-shadow: inset 3px 0 0 rgba(0, 0, 0, 0.08);\n}\n\n.main-content {\n  flex: 1;\n}\n\n/* BlogForm Modal Styles */\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background: rgba(15, 23, 42, 0.45);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 999;\n}\n\n.modal {\n  width: 420px;\n  max-width: 90vw;\n  background: #ffffff;\n  border-radius: 18px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.35),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  position: relative;\n  padding: 24px 24px 20px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  font-size: 20px;\n  font-weight: 700;\n  color: #111827;\n  margin-bottom: 16px;\n  padding-right: 24px;\n}\n\n.close-btn {\n  position: absolute;\n  top: 14px;\n  right: 14px;\n  width: 28px;\n  height: 28px;\n  border-radius: 999px;\n  border: none;\n  background: rgba(148, 163, 184, 0.16);\n  color: #4b5563;\n  font-size: 16px;\n  font-weight: 700;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  cursor: pointer;\n  transition:\n    background 0.15s ease,\n    transform 0.1s ease,\n    box-shadow 0.15s ease,\n    color 0.15s ease;\n}\n\n.close-btn:hover {\n  background: rgba(148, 163, 184, 0.3);\n  color: #111827;\n  box-shadow: 0 4px 10px rgba(15, 23, 42, 0.18);\n  transform: translateY(-0.5px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n  box-shadow: none;\n}\n\n.modal-body {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.modal-label {\n  font-size: 13px;\n  font-weight: 600;\n  color: #4b5563;\n  margin-bottom: 4px;\n}\n\n.modal-input,\n.modal-textarea {\n  width: 100%;\n  box-sizing: border-box;\n  padding: 8px 10px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 14px;\n  outline: none;\n  transition:\n    border-color 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.15s ease;\n}\n\n.modal-input:focus,\n.modal-textarea:focus {\n  border-color: #4a90e2;\n  box-shadow: 0 0 0 1px rgba(74, 144, 226, 0.35);\n  background: #f9fbff;\n}\n\n.modal-textarea {\n  min-height: 100px;\n  resize: vertical;\n}\n\n.modal-footer {\n  margin-top: 16px;\n  display: flex;\n  justify-content: flex-end;\n  gap: 8px;\n}\n\n.modal-submit-btn {\n  padding: 8px 18px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-size: 14px;\n  font-weight: 600;\n  background: linear-gradient(135deg, #4a90e2, #72b4ff);\n  color: #ffffff;\n  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);\n  transition:\n    background 0.15s ease,\n    box-shadow 0.15s ease,\n    transform 0.1s ease;\n}\n\n.modal-submit-btn:hover {\n  background: linear-gradient(135deg, #3a7bd5, #5fa5ff);\n  box-shadow: 0 6px 14px rgba(74, 144, 226, 0.45);\n  transform: translateY(-1px);\n}\n\n.modal-submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 3px 7px rgba(74, 144, 226, 0.35);\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App",
    "atoms/blog.ts": "import { atom } from 'jotai'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nexport const blogAtom = atom<Blog[]>([\n  { title: 'Morning', detail: 'Morning My Friends' },\n  { title: 'Travel', detail: 'I love traveling!' },\n])\n\nexport const selectedBlogIndexAtom = atom<number>(0)\n\nexport const formVisibleAtom = atom<boolean>(false)",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport { useAtom } from 'jotai'\nimport { blogAtom, formVisibleAtom } from '../atoms/blog'\n\nconst BlogForm: React.FC = () => {\n  const [blogs, setBlogs] = useAtom(blogAtom)\n  const [formVisible, setFormVisible] = useAtom(formVisibleAtom)\n\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  const handleClose = () => {\n    setFormVisible(false)\n  }\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (!title.trim() || !detail.trim()) return\n\n    setBlogs([...blogs, { title: title.trim(), detail: detail.trim() }])\n    setTitle('')\n    setDetail('')\n    setFormVisible(false)\n  }\n\n  if (!formVisible) {\n    return null\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal\">\n        <button className=\"close-btn\" onClick={handleClose}>\n          x\n        </button>\n        <div className=\"modal-header\">Create Blog</div>\n        <form onSubmit={handleSubmit}>\n          <div className=\"modal-body\">\n            <div>\n              <label className=\"modal-label\" htmlFor=\"blog-title\">\n                Title\n              </label>\n              <input\n                id=\"blog-title\"\n                className=\"modal-input\"\n                type=\"text\"\n                value={title}\n                onChange={(e) => setTitle(e.target.value)}\n                placeholder=\"Enter blog title\"\n              />\n            </div>\n            <div>\n              <label className=\"modal-label\" htmlFor=\"blog-detail\">\n                Detail\n              </label>\n              <textarea\n                id=\"blog-detail\"\n                className=\"modal-textarea\"\n                value={detail}\n                onChange={(e) => setDetail(e.target.value)}\n                placeholder=\"Write something interesting...\"\n              />\n            </div>\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"submit\" className=\"modal-submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelect: (index: number) => void\n}\n\nconst BlogList: React.FC<BlogListProps> = ({\n  blogs,\n  selectedIndex,\n  onSelect,\n}) => {\n  return (\n    <div className=\"blog-list-inner\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${selectedIndex === index ? 'selected' : ''}`}\n          onClick={() => onSelect(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useAtom } from 'jotai'\nimport { formVisibleAtom } from '../atoms/blog'\n\nconst Header: React.FC = () => {\n  const [, setFormVisible] = useAtom(formVisibleAtom)\n\n  const handleAddBlogClick = () => {\n    setFormVisible(true)\n  }\n\n  return (\n    <header className=\"header\">\n      <div>Hello Blog</div>\n      <div className=\"header-right\">\n        <button className=\"add-blog-btn\" onClick={handleAddBlogClick}>\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useAtom } from 'jotai'\nimport { blogAtom, selectedBlogIndexAtom } from '../atoms/blog'\n\nconst Main: React.FC = () => {\n  const [blogs] = useAtom(blogAtom)\n  const [selectedIndex, setSelectedIndex] = useAtom(selectedBlogIndexAtom)\n  const selectedBlog = blogs[selectedIndex] ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <div className=\"blog-list\">\n        <BlogList\n          blogs={blogs}\n          selectedIndex={selectedIndex}\n          onSelect={setSelectedIndex}\n        />\n      </div>\n      <div className=\"main-content\">\n        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) An API is prepared, here is the docs of API:\nGET /api/blogs\n<response_definition>\n  interface Response {\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) In atoms/blog.ts, create an async atom to fetch data from API and update the blog list atom.\n3) When App.tsx mounted, use the async atom to start fetching blogs.\n4) When API is fetching, show 'Blog is loading' in App.tsx.\n5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.\n"
}
```
        
        
*Response (674 outputTokens):*


```tsx
App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useAtom } from 'jotai'
import { blogFetchAtom } from './atoms/blog'

function App() {
  const [isLoading] = useAtom(blogFetchAtom)

  if (isLoading) {
    return (
      <div className="App">
        <Header />
        <div className="main">
          Blog is loading
        </div>
        <BlogForm />
      </div>
    )
  }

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

export const selectedBlogIndexAtom = atom<number>(0)

export const formVisibleAtom = atom<boolean>(false)

export const blogFetchAtom = atom(
  false,
  async (get, set) => {
    if (get(blogFetchAtom)) return

    set(blogFetchAtom, true)
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      if (Array.isArray(data.blogs)) {
        set(blogAtom, data.blogs)
        set(selectedBlogIndexAtom, 0)
      }
    } catch (e) {
      console.error(e)
    } finally {
      set(blogFetchAtom, false)
    }
  }
)
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { useAtom } from 'jotai'
import { formVisibleAtom, blogFetchAtom } from '../atoms/blog'

const Header: React.FC = () => {
  const [, setFormVisible] = useAtom(formVisibleAtom)
  const [isLoading] = useAtom(blogFetchAtom)

  const handleAddBlogClick = () => {
    setFormVisible(true)
  }

  return (
    <header className="header">
      <div>Hello Blog</div>
      <div className="header-right">
        <button
          className="add-blog-btn"
          onClick={handleAddBlogClick}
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
  1) [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ──────────────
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
    Error Context: test-results/task-5-Check-API-fetching-logic-Check-Loading-chromium/error-context.md
  1 failed
    [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ───────────────
  3 did not run
  10 passed (6.8s)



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

        
    
*Request (4817 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.header {\n  background-color: #4a90e2;\n  color: #fff;\n  padding: 16px 24px;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.header-right {\n  display: flex;\n  align-items: center;\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  background: linear-gradient(135deg, #4a90e2, #72b4ff);\n  border: none;\n  border-radius: 999px;\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.3);\n  transition: transform 0.1s ease, box-shadow 0.1s ease, background 0.2s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #3a7bd5, #5fa5ff);\n  box-shadow: 0 6px 14px rgba(74, 144, 226, 0.4);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 3px 7px rgba(74, 144, 226, 0.3);\n}\n\n.main {\n  flex: 1;\n  padding: 24px;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin-bottom: 8px;\n}\n\n.blog-detail {\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  box-sizing: border-box;\n  margin-right: 24px;\n}\n\n.blog-list-inner {\n  border-radius: 12px;\n  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.06);\n  background: #ffffff;\n  overflow: hidden;\n  border: 1px solid #e0e0e0;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  border-bottom: 1px solid #eee;\n  display: flex;\n  align-items: center;\n  padding: 0 12px;\n  cursor: pointer;\n  font-size: 14px;\n  color: #333;\n  background: linear-gradient(to right, #ffffff, #fafafa);\n  transition: background 0.2s ease, color 0.2s ease, padding-left 0.2s ease,\n    box-shadow 0.2s ease;\n}\n\n.list-item:last-child {\n  border-bottom: none;\n}\n\n.list-item:hover {\n  background: linear-gradient(to right, #f5f9ff, #eef4ff);\n  padding-left: 16px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #4a90e2, #72b4ff);\n  color: #ffffff;\n  font-weight: 600;\n  box-shadow: inset 3px 0 0 rgba(0, 0, 0, 0.08);\n}\n\n.main-content {\n  flex: 1;\n}\n\n/* BlogForm Modal Styles */\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background: rgba(15, 23, 42, 0.45);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 999;\n}\n\n.modal {\n  width: 420px;\n  max-width: 90vw;\n  background: #ffffff;\n  border-radius: 18px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.35),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  position: relative;\n  padding: 24px 24px 20px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  font-size: 20px;\n  font-weight: 700;\n  color: #111827;\n  margin-bottom: 16px;\n  padding-right: 24px;\n}\n\n.close-btn {\n  position: absolute;\n  top: 14px;\n  right: 14px;\n  width: 28px;\n  height: 28px;\n  border-radius: 999px;\n  border: none;\n  background: rgba(148, 163, 184, 0.16);\n  color: #4b5563;\n  font-size: 16px;\n  font-weight: 700;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  cursor: pointer;\n  transition:\n    background 0.15s ease,\n    transform 0.1s ease,\n    box-shadow 0.15s ease,\n    color 0.15s ease;\n}\n\n.close-btn:hover {\n  background: rgba(148, 163, 184, 0.3);\n  color: #111827;\n  box-shadow: 0 4px 10px rgba(15, 23, 42, 0.18);\n  transform: translateY(-0.5px);\n}\n\n.close-btn:active {\n  transform: translateY(0);\n  box-shadow: none;\n}\n\n.modal-body {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.modal-label {\n  font-size: 13px;\n  font-weight: 600;\n  color: #4b5563;\n  margin-bottom: 4px;\n}\n\n.modal-input,\n.modal-textarea {\n  width: 100%;\n  box-sizing: border-box;\n  padding: 8px 10px;\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  font-size: 14px;\n  outline: none;\n  transition:\n    border-color 0.15s ease,\n    box-shadow 0.15s ease,\n    background 0.15s ease;\n}\n\n.modal-input:focus,\n.modal-textarea:focus {\n  border-color: #4a90e2;\n  box-shadow: 0 0 0 1px rgba(74, 144, 226, 0.35);\n  background: #f9fbff;\n}\n\n.modal-textarea {\n  min-height: 100px;\n  resize: vertical;\n}\n\n.modal-footer {\n  margin-top: 16px;\n  display: flex;\n  justify-content: flex-end;\n  gap: 8px;\n}\n\n.modal-submit-btn {\n  padding: 8px 18px;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  font-size: 14px;\n  font-weight: 600;\n  background: linear-gradient(135deg, #4a90e2, #72b4ff);\n  color: #ffffff;\n  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);\n  transition:\n    background 0.15s ease,\n    box-shadow 0.15s ease,\n    transform 0.1s ease;\n}\n\n.modal-submit-btn:hover {\n  background: linear-gradient(135deg, #3a7bd5, #5fa5ff);\n  box-shadow: 0 6px 14px rgba(74, 144, 226, 0.45);\n  transform: translateY(-1px);\n}\n\n.modal-submit-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 3px 7px rgba(74, 144, 226, 0.35);\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { useAtom } from 'jotai'\nimport { blogFetchAtom } from './atoms/blog'\n\nfunction App() {\n  const [isLoading] = useAtom(blogFetchAtom)\n\n  if (isLoading) {\n    return (\n      <div className=\"App\">\n        <Header />\n        <div className=\"main\">\n          Blog is loading\n        </div>\n        <BlogForm />\n      </div>\n    )\n  }\n\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App",
    "atoms/blog.ts": "import { atom } from 'jotai'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nexport const blogAtom = atom<Blog[]>([\n  { title: 'Morning', detail: 'Morning My Friends' },\n  { title: 'Travel', detail: 'I love traveling!' },\n])\n\nexport const selectedBlogIndexAtom = atom<number>(0)\n\nexport const formVisibleAtom = atom<boolean>(false)\n\nexport const blogFetchAtom = atom(\n  false,\n  async (get, set) => {\n    if (get(blogFetchAtom)) return\n\n    set(blogFetchAtom, true)\n    try {\n      const res = await fetch('/api/blogs')\n      if (!res.ok) {\n        throw new Error('Failed to fetch blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      if (Array.isArray(data.blogs)) {\n        set(blogAtom, data.blogs)\n        set(selectedBlogIndexAtom, 0)\n      }\n    } catch (e) {\n      console.error(e)\n    } finally {\n      set(blogFetchAtom, false)\n    }\n  }\n)",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport { useAtom } from 'jotai'\nimport { blogAtom, formVisibleAtom } from '../atoms/blog'\n\nconst BlogForm: React.FC = () => {\n  const [blogs, setBlogs] = useAtom(blogAtom)\n  const [formVisible, setFormVisible] = useAtom(formVisibleAtom)\n\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  const handleClose = () => {\n    setFormVisible(false)\n  }\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (!title.trim() || !detail.trim()) return\n\n    setBlogs([...blogs, { title: title.trim(), detail: detail.trim() }])\n    setTitle('')\n    setDetail('')\n    setFormVisible(false)\n  }\n\n  if (!formVisible) {\n    return null\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal\">\n        <button className=\"close-btn\" onClick={handleClose}>\n          x\n        </button>\n        <div className=\"modal-header\">Create Blog</div>\n        <form onSubmit={handleSubmit}>\n          <div className=\"modal-body\">\n            <div>\n              <label className=\"modal-label\" htmlFor=\"blog-title\">\n                Title\n              </label>\n              <input\n                id=\"blog-title\"\n                className=\"modal-input\"\n                type=\"text\"\n                value={title}\n                onChange={(e) => setTitle(e.target.value)}\n                placeholder=\"Enter blog title\"\n              />\n            </div>\n            <div>\n              <label className=\"modal-label\" htmlFor=\"blog-detail\">\n                Detail\n              </label>\n              <textarea\n                id=\"blog-detail\"\n                className=\"modal-textarea\"\n                value={detail}\n                onChange={(e) => setDetail(e.target.value)}\n                placeholder=\"Write something interesting...\"\n              />\n            </div>\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"submit\" className=\"modal-submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelect: (index: number) => void\n}\n\nconst BlogList: React.FC<BlogListProps> = ({\n  blogs,\n  selectedIndex,\n  onSelect,\n}) => {\n  return (\n    <div className=\"blog-list-inner\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${selectedIndex === index ? 'selected' : ''}`}\n          onClick={() => onSelect(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useAtom } from 'jotai'\nimport { formVisibleAtom, blogFetchAtom } from '../atoms/blog'\n\nconst Header: React.FC = () => {\n  const [, setFormVisible] = useAtom(formVisibleAtom)\n  const [isLoading] = useAtom(blogFetchAtom)\n\n  const handleAddBlogClick = () => {\n    setFormVisible(true)\n  }\n\n  return (\n    <header className=\"header\">\n      <div>Hello Blog</div>\n      <div className=\"header-right\">\n        <button\n          className=\"add-blog-btn\"\n          onClick={handleAddBlogClick}\n          disabled={isLoading}\n        >\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useAtom } from 'jotai'\nimport { blogAtom, selectedBlogIndexAtom } from '../atoms/blog'\n\nconst Main: React.FC = () => {\n  const [blogs] = useAtom(blogAtom)\n  const [selectedIndex, setSelectedIndex] = useAtom(selectedBlogIndexAtom)\n  const selectedBlog = blogs[selectedIndex] ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <div className=\"blog-list\">\n        <BlogList\n          blogs={blogs}\n          selectedIndex={selectedIndex}\n          onSelect={setSelectedIndex}\n        />\n      </div>\n      <div className=\"main-content\">\n        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\nimport { Provider } from 'jotai'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <Provider>\n    <App />\n  </Provider>\n)"
  },
  "type": "normal",
  "task": "1) An API is prepared, here is the docs of API:\nGET /api/blogs\n<response_definition>\n  interface Response {\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) In atoms/blog.ts, create an async atom to fetch data from API and update the blog list atom.\n3) When App.tsx mounted, use the async atom to start fetching blogs.\n4) When API is fetching, show 'Blog is loading' in App.tsx.\n5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.\n",
  "error": "> @web-bench/jotai@0.0.1 test\n> npx @web-bench/test-util 5\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 14 tests using 9 workers\n  1) [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ──────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('Blog is loading')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('Blog is loading')\n      30 |\n      31 |   test('Check Loading', async ({ page }) => {\n    > 32 |     await expect(page.getByText('Blog is loading')).toBeVisible()\n         |                                                     ^\n      33 |     await expect(page.getByText('Add Blog')).toBeDisabled()\n      34 |   })\n      35 |\n        at ./task-5.spec.js:32:53\n    Error Context: test-results/task-5-Check-API-fetching-logic-Check-Loading-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ───────────────\n  3 did not run\n  10 passed (6.8s)"
}
```
        
        
*Response (3419 outputTokens):*


```css
home/project/App.css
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
  color: #fff;
  padding: 16px 24px;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.header-right {
  display: flex;
  align-items: center;
}

.add-blog-btn {
  padding: 8px 16px;
  background: linear-gradient(135deg, #4a90e2, #72b4ff);
  border: none;
  border-radius: 999px;
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.3);
  transition: transform 0.1s ease, box-shadow 0.1s ease, background 0.2s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #3a7bd5, #5fa5ff);
  box-shadow: 0 6px 14px rgba(74, 144, 226, 0.4);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 7px rgba(74, 144, 226, 0.3);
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

.blog-detail {
  font-size: 16px;
}

.blog-list {
  width: 300px;
  box-sizing: border-box;
  margin-right: 24px;
}

.blog-list-inner {
  border-radius: 12px;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.06);
  background: #ffffff;
  overflow: hidden;
  border: 1px solid #e0e0e0;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  border-bottom: 1px solid #eee;
  display: flex;
  align-items: center;
  padding: 0 12px;
  cursor: pointer;
  font-size: 14px;
  color: #333;
  background: linear-gradient(to right, #ffffff, #fafafa);
  transition: background 0.2s ease, color 0.2s ease, padding-left 0.2s ease,
    box-shadow 0.2s ease;
}

.list-item:last-child {
  border-bottom: none;
}

.list-item:hover {
  background: linear-gradient(to right, #f5f9ff, #eef4ff);
  padding-left: 16px;
}

.list-item.selected {
  background: linear-gradient(135deg, #4a90e2, #72b4ff);
  color: #ffffff;
  font-weight: 600;
  box-shadow: inset 3px 0 0 rgba(0, 0, 0, 0.08);
}

.main-content {
  flex: 1;
}

/* BlogForm Modal Styles */
.modal-overlay {
  position: fixed;
  inset: 0;
  background: rgba(15, 23, 42, 0.45);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 999;
}

.modal {
  width: 420px;
  max-width: 90vw;
  background: #ffffff;
  border-radius: 18px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.35),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  position: relative;
  padding: 24px 24px 20px;
  box-sizing: border-box;
}

.modal-header {
  font-size: 20px;
  font-weight: 700;
  color: #111827;
  margin-bottom: 16px;
  padding-right: 24px;
}

.close-btn {
  position: absolute;
  top: 14px;
  right: 14px;
  width: 28px;
  height: 28px;
  border-radius: 999px;
  border: none;
  background: rgba(148, 163, 184, 0.16);
  color: #4b5563;
  font-size: 16px;
  font-weight: 700;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition:
    background 0.15s ease,
    transform 0.1s ease,
    box-shadow 0.15s ease,
    color 0.15s ease;
}

.close-btn:hover {
  background: rgba(148, 163, 184, 0.3);
  color: #111827;
  box-shadow: 0 4px 10px rgba(15, 23, 42, 0.18);
  transform: translateY(-0.5px);
}

.close-btn:active {
  transform: translateY(0);
  box-shadow: none;
}

.modal-body {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.modal-label {
  font-size: 13px;
  font-weight: 600;
  color: #4b5563;
  margin-bottom: 4px;
}

.modal-input,
.modal-textarea {
  width: 100%;
  box-sizing: border-box;
  padding: 8px 10px;
  border-radius: 10px;
  border: 1px solid #d1d5db;
  font-size: 14px;
  outline: none;
  transition:
    border-color 0.15s ease,
    box-shadow 0.15s ease,
    background 0.15s ease;
}

.modal-input:focus,
.modal-textarea:focus {
  border-color: #4a90e2;
  box-shadow: 0 0 0 1px rgba(74, 144, 226, 0.35);
  background: #f9fbff;
}

.modal-textarea {
  min-height: 100px;
  resize: vertical;
}

.modal-footer {
  margin-top: 16px;
  display: flex;
  justify-content: flex-end;
  gap: 8px;
}

.modal-submit-btn {
  padding: 8px 18px;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  font-size: 14px;
  font-weight: 600;
  background: linear-gradient(135deg, #4a90e2, #72b4ff);
  color: #ffffff;
  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);
  transition:
    background 0.15s ease,
    box-shadow 0.15s ease,
    transform 0.1s ease;
}

.modal-submit-btn:hover {
  background: linear-gradient(135deg, #3a7bd5, #5fa5ff);
  box-shadow: 0 6px 14px rgba(74, 144, 226, 0.45);
  transform: translateY(-1px);
}

.modal-submit-btn:active {
  transform: translateY(0);
  box-shadow: 0 3px 7px rgba(74, 144, 226, 0.35);
}
```
  
  

```tsx
home/project/App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { useAtom } from 'jotai'
import { blogFetchAtom } from './atoms/blog'

function App() {
  const [isLoading, startFetch] = useAtom(blogFetchAtom)

  useEffect(() => {
    startFetch()
  }, [startFetch])

  if (isLoading) {
    return (
      <div className="App">
        <Header />
        <div className="main">
          Blog is loading
        </div>
        <BlogForm />
      </div>
    )
  }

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
  
  

```ts
home/project/atoms/blog.ts
import { atom } from 'jotai'

type Blog = {
  title: string
  detail: string
}

export const blogAtom = atom<Blog[]>([
  { title: 'Morning', detail: 'Morning My Friends' },
  { title: 'Travel', detail: 'I love traveling!' },
])

export const selectedBlogIndexAtom = atom<number>(0)

export const formVisibleAtom = atom<boolean>(false)

export const blogFetchAtom = atom(
  false,
  async (get, set) => {
    if (get(blogFetchAtom)) return

    set(blogFetchAtom, true)
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      if (Array.isArray(data.blogs)) {
        set(blogAtom, data.blogs)
        set(selectedBlogIndexAtom, 0)
      }
    } catch (e) {
      console.error(e)
    } finally {
      set(blogFetchAtom, false)
    }
  }
)
```
  
  

```tsx
home/project/components/Blog.tsx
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
home/project/components/BlogForm.tsx
import React, { useState } from 'react'
import { useAtom } from 'jotai'
import { blogAtom, formVisibleAtom } from '../atoms/blog'

const BlogForm: React.FC = () => {
  const [blogs, setBlogs] = useAtom(blogAtom)
  const [formVisible, setFormVisible] = useAtom(formVisibleAtom)

  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  const handleClose = () => {
    setFormVisible(false)
  }

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (!title.trim() || !detail.trim()) return

    setBlogs([...blogs, { title: title.trim(), detail: detail.trim() }])
    setTitle('')
    setDetail('')
    setFormVisible(false)
  }

  if (!formVisible) {
    return null
  }

  return (
    <div className="modal-overlay">
      <div className="modal">
        <button className="close-btn" onClick={handleClose}>
          x
        </button>
        <div className="modal-header">Create Blog</div>
        <form onSubmit={handleSubmit}>
          <div className="modal-body">
            <div>
              <label className="modal-label" htmlFor="blog-title">
                Title
              </label>
              <input
                id="blog-title"
                className="modal-input"
                type="text"
                value={title}
                onChange={(e) => setTitle(e.target.value)}
                placeholder="Enter blog title"
              />
            </div>
            <div>
              <label className="modal-label" htmlFor="blog-detail">
                Detail
              </label>
              <textarea
                id="blog-detail"
                className="modal-textarea"
                value={detail}
                onChange={(e) => setDetail(e.target.value)}
                placeholder="Write something interesting..."
              />
            </div>
          </div>
          <div className="modal-footer">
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
home/project/components/BlogList.tsx
import React from 'react'

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
  selectedIndex: number
  onSelect: (index: number) => void
}

const BlogList: React.FC<BlogListProps> = ({
  blogs,
  selectedIndex,
  onSelect,
}) => {
  return (
    <div className="blog-list-inner">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${selectedIndex === index ? 'selected' : ''}`}
          onClick={() => onSelect(index)}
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
home/project/components/Header.tsx
import React from 'react'
import { useAtom } from 'jotai'
import { formVisibleAtom, blogFetchAtom } from '../atoms/blog'

const Header: React.FC = () => {
  const [, setFormVisible] = useAtom(formVisibleAtom)
  const [isLoading] = useAtom(blogFetchAtom)

  const handleAddBlogClick = () => {
    setFormVisible(true)
  }

  return (
    <header className="header">
      <div>Hello Blog</div>
      <div className="header-right">
        <button
          className="add-blog-btn"
          onClick={handleAddBlogClick}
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
home/project/components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { useAtom } from 'jotai'
import { blogAtom, selectedBlogIndexAtom } from '../atoms/blog'

const Main: React.FC = () => {
  const [blogs] = useAtom(blogAtom)
  const [selectedIndex, setSelectedIndex] = useAtom(selectedBlogIndexAtom)
  const selectedBlog = blogs[selectedIndex] ?? blogs[0]

  return (
    <main className="main">
      <div className="blog-list">
        <BlogList
          blogs={blogs}
          selectedIndex={selectedIndex}
          onSelect={setSelectedIndex}
        />
      </div>
      <div className="main-content">
        <Blog title={selectedBlog.title} detail={selectedBlog.detail} />
      </div>
    </main>
  )
}

export default Main
```
  
  

```tsx
home/project/index.tsx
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
  1) [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ──────────────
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
    Error Context: test-results/task-5-Check-API-fetching-logic-Check-Loading-chromium/error-context.md
  1 failed
    [chromium] › test/task-5.spec.js:31:3 › Check API fetching logic › Check Loading ───────────────
  3 did not run
  10 passed (6.8s)


			  
			  
