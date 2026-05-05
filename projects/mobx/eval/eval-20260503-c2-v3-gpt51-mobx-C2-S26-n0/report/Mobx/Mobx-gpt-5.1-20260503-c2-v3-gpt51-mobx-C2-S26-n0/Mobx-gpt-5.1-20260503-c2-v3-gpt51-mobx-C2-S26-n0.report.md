
	  
# Evaluation Report for Mobx
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 15:52:23
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 30% |
|pass@2 | 30% |
|error@1 | 5% |
|inputTokens|70128|
|outputTokens|15722|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 6487 | 594 |
|task-2|✅ |- | 7000 | 1038 |
|task-3|✅ |- | 7326 | 1498 |
|task-4|✅ |- | 7831 | 3425 |
|task-5|✅ |- | 9801 | 699 |
|task-6|✅ |- | 9981 | 3902 |
|task-7|❌ |❌ | 21702 | 4566 |

  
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
        
        
*Response (594 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 20px;
  box-sizing: border-box;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin: 0 0 4px 0;
}

.blog-detail {
  margin: 0;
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
2) Create stores/blog.ts, use MobX to create a store with blog data, initialState is: 
```
{ blogs: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}] }
```
2) In Main.tsx, render BlogList with the data from the store (by using observer in mobx-react-lite to auto update the BlogList when the blog data changes)
3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. 
4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.

        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (7000 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 20px;\n  box-sizing: border-box;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin: 0 0 4px 0;\n}\n\n.blog-detail {\n  margin: 0;\n  font-size: 16px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\n\nconst Main: React.FC = () => {\n  const mockBlog = { title: 'Morning', detail: 'Morning My Friends' }\n\n  return (\n    <main className=\"main\">\n      <div className=\"blog-container\">\n        <Blog title={mockBlog.title} detail={mockBlog.detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'.\n2) Create stores/blog.ts, use MobX to create a store with blog data, initialState is: \n```\n{ blogs: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}] }\n```\n2) In Main.tsx, render BlogList with the data from the store (by using observer in mobx-react-lite to auto update the BlogList when the blog data changes)\n3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. \n4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.\n"
}
```
        
        
*Response (1038 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 20px;
  box-sizing: border-box;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 12px;
  flex: 1;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin: 0 0 4px 0;
}

.blog-detail {
  margin: 0;
  font-size: 16px;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
  display: flex;
  flex-direction: column;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  display: flex;
  align-items: center;
  padding: 0 8px;
  border: 1px solid #ddd;
  border-radius: 4px;
  margin-bottom: 8px;
  background-color: #f9f9f9;
  cursor: pointer;
  transition: background-color 0.2s ease, box-shadow 0.2s ease;
}

.list-item:hover {
  background-color: #eef4ff;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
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

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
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
import { observer } from 'mobx-react-lite'
import Blog from './Blog'
import BlogList from './BlogList'
import blogStore from '../stores/blog'

const Main: React.FC = observer(() => {
  const { blogs } = blogStore
  const firstBlog = blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} />
      <div className="blog-container">
        {firstBlog && <Blog title={firstBlog.title} detail={firstBlog.detail} />}
      </div>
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

type Blog = {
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
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 
2) Set 'Morning' as the default selected blog. 
3) Beautify the List without changing the size of List Item
4) Use MobX to manage the selected blog. Use observer in mobx-react-lite to auto update.

        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (7326 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 20px;\n  box-sizing: border-box;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n  flex: 1;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin: 0 0 4px 0;\n}\n\n.blog-detail {\n  margin: 0;\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n  display: flex;\n  flex-direction: column;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  display: flex;\n  align-items: center;\n  padding: 0 8px;\n  border: 1px solid #ddd;\n  border-radius: 4px;\n  margin-bottom: 8px;\n  background-color: #f9f9f9;\n  cursor: pointer;\n  transition: background-color 0.2s ease, box-shadow 0.2s ease;\n}\n\n.list-item:hover {\n  background-color: #eef4ff;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs }) => {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div key={index} className=\"list-item\">\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport blogStore from '../stores/blog'\n\nconst Main: React.FC = observer(() => {\n  const { blogs } = blogStore\n  const firstBlog = blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} />\n      <div className=\"blog-container\">\n        {firstBlog && <Blog title={firstBlog.title} detail={firstBlog.detail} />}\n      </div>\n    </main>\n  )\n})\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { makeAutoObservable } from 'mobx'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nclass BlogStore {\n  blogs: Blog[] = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ]\n\n  constructor() {\n    makeAutoObservable(this)\n  }\n}\n\nconst blogStore = new BlogStore()\n\nexport default blogStore"
  },
  "type": "normal",
  "task": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. \n2) Set 'Morning' as the default selected blog. \n3) Beautify the List without changing the size of List Item\n4) Use MobX to manage the selected blog. Use observer in mobx-react-lite to auto update.\n"
}
```
        
        
*Response (1498 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 20px;
  box-sizing: border-box;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 12px;
  flex: 1;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin: 0 0 4px 0;
}

.blog-detail {
  margin: 0;
  font-size: 16px;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
  display: flex;
  flex-direction: column;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  display: flex;
  align-items: center;
  padding: 0 10px;
  border-radius: 999px;
  margin-bottom: 8px;
  background: linear-gradient(135deg, #fdfbfb, #ebedee);
  cursor: pointer;
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, border-color 0.2s ease;
  border: 1px solid #e0e4f0;
  font-size: 14px;
  color: #333;
  position: relative;
  overflow: hidden;
}

.list-item::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.15), transparent 55%);
  opacity: 0;
  transition: opacity 0.2s ease;
  pointer-events: none;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #e8ebff);
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.15);
  transform: translateY(-1px);
}

.list-item:hover::before {
  opacity: 1;
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-selected {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: #ffffff;
  border-color: rgba(255, 255, 255, 0.6);
  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);
}

.list-item-selected::before {
  opacity: 0.6;
  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.5), transparent 55%);
}

.list-item-selected:hover {
  transform: translateY(-1px) scale(1.01);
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

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
  selectedTitle: string
  onSelect: (title: string) => void
}

const BlogList: React.FC<BlogListProps> = ({ blogs, selectedTitle, onSelect }) => {
  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${blog.title === selectedTitle ? 'list-item-selected' : ''}`}
          onClick={() => onSelect(blog.title)}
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
import { observer } from 'mobx-react-lite'
import Blog from './Blog'
import BlogList from './BlogList'
import blogStore from '../stores/blog'

const Main: React.FC = observer(() => {
  const { blogs, selectedBlogTitle, setSelectedBlog } = blogStore
  const currentBlog = blogs.find((b) => b.title === selectedBlogTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} selectedTitle={selectedBlogTitle} onSelect={setSelectedBlog} />
      <div className="blog-container">
        {currentBlog && <Blog title={currentBlog.title} detail={currentBlog.detail} />}
      </div>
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

type Blog = {
  title: string
  detail: string
}

class BlogStore {
  blogs: Blog[] = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ]

  selectedBlogTitle: string = 'Morning'

  constructor() {
    makeAutoObservable(this)
  }

  setSelectedBlog = (title: string) => {
    this.selectedBlogTitle = title
  }
}

const blogStore = new BlogStore()

export default blogStore
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 
2) Use MobX to manage the 'formVisible' state. When formVisible is true, the BlogForm should be displayed, otherwise, it should be hidden.
3) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 
4) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it.
5) Place the BlogForm component in App.tsx. Use observer in mobx-react-lite to auto update.

        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (7831 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 20px;\n  box-sizing: border-box;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n  flex: 1;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin: 0 0 4px 0;\n}\n\n.blog-detail {\n  margin: 0;\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n  display: flex;\n  flex-direction: column;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  display: flex;\n  align-items: center;\n  padding: 0 10px;\n  border-radius: 999px;\n  margin-bottom: 8px;\n  background: linear-gradient(135deg, #fdfbfb, #ebedee);\n  cursor: pointer;\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, border-color 0.2s ease;\n  border: 1px solid #e0e4f0;\n  font-size: 14px;\n  color: #333;\n  position: relative;\n  overflow: hidden;\n}\n\n.list-item::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.15), transparent 55%);\n  opacity: 0;\n  transition: opacity 0.2s ease;\n  pointer-events: none;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #e8ebff);\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item:hover::before {\n  opacity: 1;\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-selected {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: #ffffff;\n  border-color: rgba(255, 255, 255, 0.6);\n  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);\n}\n\n.list-item-selected::before {\n  opacity: 0.6;\n  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.5), transparent 55%);\n}\n\n.list-item-selected:hover {\n  transform: translateY(-1px) scale(1.01);\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n  selectedTitle: string\n  onSelect: (title: string) => void\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs, selectedTitle, onSelect }) => {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${blog.title === selectedTitle ? 'list-item-selected' : ''}`}\n          onClick={() => onSelect(blog.title)}\n        >\n          <span className=\"list-item-title\">{blog.title}</span>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nconst Header: React.FC = () => {\n  return <header className=\"header\">Hello Blog</header>\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport blogStore from '../stores/blog'\n\nconst Main: React.FC = observer(() => {\n  const { blogs, selectedBlogTitle, setSelectedBlog } = blogStore\n  const currentBlog = blogs.find((b) => b.title === selectedBlogTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} selectedTitle={selectedBlogTitle} onSelect={setSelectedBlog} />\n      <div className=\"blog-container\">\n        {currentBlog && <Blog title={currentBlog.title} detail={currentBlog.detail} />}\n      </div>\n    </main>\n  )\n})\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { makeAutoObservable } from 'mobx'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nclass BlogStore {\n  blogs: Blog[] = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ]\n\n  selectedBlogTitle: string = 'Morning'\n\n  constructor() {\n    makeAutoObservable(this)\n  }\n\n  setSelectedBlog = (title: string) => {\n    this.selectedBlogTitle = title\n  }\n}\n\nconst blogStore = new BlogStore()\n\nexport default blogStore"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. \n2) Use MobX to manage the 'formVisible' state. When formVisible is true, the BlogForm should be displayed, otherwise, it should be hidden.\n3) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. \n4) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it.\n5) Place the BlogForm component in App.tsx. Use observer in mobx-react-lite to auto update.\n"
}
```
        
        
*Response (3425 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
}

.header-title {
  flex: 1;
  text-align: center;
}

.header-actions {
  position: absolute;
  right: 20px;
  top: 50%;
  transform: translateY(-50%);
}

.add-blog-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  background: linear-gradient(135deg, #4a90e2, #357abd);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #5aa2ff, #3f88d0);
  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(15, 35, 95, 0.3);
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 20px;
  box-sizing: border-box;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 12px;
  flex: 1;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin: 0 0 4px 0;
}

.blog-detail {
  margin: 0;
  font-size: 16px;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
  display: flex;
  flex-direction: column;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  display: flex;
  align-items: center;
  padding: 0 10px;
  border-radius: 999px;
  margin-bottom: 8px;
  background: linear-gradient(135deg, #fdfbfb, #ebedee);
  cursor: pointer;
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, border-color 0.2s ease;
  border: 1px solid #e0e4f0;
  font-size: 14px;
  color: #333;
  position: relative;
  overflow: hidden;
}

.list-item::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.15), transparent 55%);
  opacity: 0;
  transition: opacity 0.2s ease;
  pointer-events: none;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #e8ebff);
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.15);
  transform: translateY(-1px);
}

.list-item:hover::before {
  opacity: 1;
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-selected {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: #ffffff;
  border-color: rgba(255, 255, 255, 0.6);
  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);
}

.list-item-selected::before {
  opacity: 0.6;
  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.5), transparent 55%);
}

.list-item-selected:hover {
  transform: translateY(-1px) scale(1.01);
}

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
  background: #ffffff;
  border-radius: 16px;
  width: 420px;
  max-width: 90vw;
  box-shadow: 0 18px 45px rgba(15, 23, 42, 0.35);
  position: relative;
  padding: 24px 24px 20px 24px;
  box-sizing: border-box;
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
}

.modal-title {
  margin: 0;
  font-size: 20px;
  font-weight: 600;
  color: #111827;
}

.close-btn {
  border: none;
  background: transparent;
  font-size: 18px;
  font-weight: 600;
  cursor: pointer;
  color: #6b7280;
  padding: 4px 8px;
  border-radius: 999px;
  transition: background 0.15s ease, color 0.15s ease, transform 0.1s ease;
}

.close-btn:hover {
  background: rgba(148, 163, 184, 0.15);
  color: #111827;
  transform: scale(1.05);
}

.modal-body {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.modal-field {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.modal-label {
  font-size: 13px;
  font-weight: 500;
  color: #374151;
}

.modal-input,
.modal-textarea {
  border-radius: 10px;
  border: 1px solid #d1d5db;
  padding: 8px 10px;
  font-size: 14px;
  font-family: inherit;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease;
}

.modal-input:focus,
.modal-textarea:focus {
  border-color: #4a90e2;
  box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.2);
}

.modal-textarea {
  resize: vertical;
  min-height: 80px;
}

.modal-footer {
  margin-top: 16px;
  display: flex;
  justify-content: flex-end;
  gap: 8px;
}

.modal-submit-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;
}

.modal-submit-btn:hover {
  background: linear-gradient(135deg, #5aa2ff, #8b57b2);
  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);
  transform: translateY(-1px);
}

.modal-cancel-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: 1px solid #d1d5db;
  background: #ffffff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: background 0.15s ease, color 0.15s ease, border-color 0.15s ease;
}

.modal-cancel-btn:hover {
  background: #f3f4f6;
  border-color: #cbd5f5;
}
```
  
  

```tsx
App.tsx
import React from 'react'
import { observer } from 'mobx-react-lite'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import blogStore from './stores/blog'

const App: React.FC = observer(() => {
  const { formVisible } = blogStore

  return (
    <div className="App">
      <Header />
      <Main />
      {formVisible && <BlogForm />}
    </div>
  )
})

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

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
  selectedTitle: string
  onSelect: (title: string) => void
}

const BlogList: React.FC<BlogListProps> = ({ blogs, selectedTitle, onSelect }) => {
  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${blog.title === selectedTitle ? 'list-item-selected' : ''}`}
          onClick={() => onSelect(blog.title)}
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
import blogStore from '../stores/blog'

const Header: React.FC = () => {
  const { toggleFormVisible } = blogStore

  return (
    <header className="header">
      <div className="header-title">Hello Blog</div>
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
import { observer } from 'mobx-react-lite'
import Blog from './Blog'
import BlogList from './BlogList'
import blogStore from '../stores/blog'

const Main: React.FC = observer(() => {
  const { blogs, selectedBlogTitle, setSelectedBlog } = blogStore
  const currentBlog = blogs.find((b) => b.title === selectedBlogTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} selectedTitle={selectedBlogTitle} onSelect={setSelectedBlog} />
      <div className="blog-container">
        {currentBlog && <Blog title={currentBlog.title} detail={currentBlog.detail} />}
      </div>
    </main>
  )
})

export default Main
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'
import blogStore from '../stores/blog'

const BlogForm: React.FC = () => {
  const { addBlog, hideForm } = blogStore
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (!title.trim() || !detail.trim()) return
    addBlog({ title: title.trim(), detail: detail.trim() })
    setTitle('')
    setDetail('')
    hideForm()
  }

  const handleCancel = () => {
    setTitle('')
    setDetail('')
    hideForm()
  }

  return (
    <div className="modal-overlay">
      <div className="modal">
        <div className="modal-header">
          <h2 className="modal-title">Create Blog</h2>
          <button className="close-btn" onClick={hideForm}>
            x
          </button>
        </div>
        <form onSubmit={handleSubmit}>
          <div className="modal-body">
            <div className="modal-field">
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
            <div className="modal-field">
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
            <button type="button" className="modal-cancel-btn" onClick={handleCancel}>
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

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<App />)
```
  
  

```ts
stores/blog.ts
import { makeAutoObservable } from 'mobx'

type Blog = {
  title: string
  detail: string
}

class BlogStore {
  blogs: Blog[] = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ]

  selectedBlogTitle: string = 'Morning'
  formVisible: boolean = false

  constructor() {
    makeAutoObservable(this)
  }

  setSelectedBlog = (title: string) => {
    this.selectedBlogTitle = title
  }

  toggleFormVisible = () => {
    this.formVisible = !this.formVisible
  }

  showForm = () => {
    this.formVisible = true
  }

  hideForm = () => {
    this.formVisible = false
  }

  addBlog = (blog: Blog) => {
    this.blogs.push(blog)
    this.selectedBlogTitle = blog.title
  }
}

const blogStore = new BlogStore()

export default blogStore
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
2) In stores/blog.ts, add an async action to fetch data from API and update the blog list data in the store.
3) When App.tsx mounted, call the fetch action to start fetching blogs.
4) When API is fetching, show 'Blog is loading' in App.tsx. Use observer in mobx-react-lite to auto update.
5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.

        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (9801 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  position: relative;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.header-actions {\n  position: absolute;\n  right: 20px;\n  top: 50%;\n  transform: translateY(-50%);\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  background: linear-gradient(135deg, #4a90e2, #357abd);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #5aa2ff, #3f88d0);\n  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(15, 35, 95, 0.3);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 20px;\n  box-sizing: border-box;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n  flex: 1;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin: 0 0 4px 0;\n}\n\n.blog-detail {\n  margin: 0;\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n  display: flex;\n  flex-direction: column;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  display: flex;\n  align-items: center;\n  padding: 0 10px;\n  border-radius: 999px;\n  margin-bottom: 8px;\n  background: linear-gradient(135deg, #fdfbfb, #ebedee);\n  cursor: pointer;\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, border-color 0.2s ease;\n  border: 1px solid #e0e4f0;\n  font-size: 14px;\n  color: #333;\n  position: relative;\n  overflow: hidden;\n}\n\n.list-item::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.15), transparent 55%);\n  opacity: 0;\n  transition: opacity 0.2s ease;\n  pointer-events: none;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #e8ebff);\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item:hover::before {\n  opacity: 1;\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-selected {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: #ffffff;\n  border-color: rgba(255, 255, 255, 0.6);\n  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);\n}\n\n.list-item-selected::before {\n  opacity: 0.6;\n  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.5), transparent 55%);\n}\n\n.list-item-selected:hover {\n  transform: translateY(-1px) scale(1.01);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background: rgba(15, 23, 42, 0.45);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 999;\n}\n\n.modal {\n  background: #ffffff;\n  border-radius: 16px;\n  width: 420px;\n  max-width: 90vw;\n  box-shadow: 0 18px 45px rgba(15, 23, 42, 0.35);\n  position: relative;\n  padding: 24px 24px 20px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 16px;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  font-size: 18px;\n  font-weight: 600;\n  cursor: pointer;\n  color: #6b7280;\n  padding: 4px 8px;\n  border-radius: 999px;\n  transition: background 0.15s ease, color 0.15s ease, transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background: rgba(148, 163, 184, 0.15);\n  color: #111827;\n  transform: scale(1.05);\n}\n\n.modal-body {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.modal-field {\n  display: flex;\n  flex-direction: column;\n  gap: 4px;\n}\n\n.modal-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #374151;\n}\n\n.modal-input,\n.modal-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease;\n}\n\n.modal-input:focus,\n.modal-textarea:focus {\n  border-color: #4a90e2;\n  box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.2);\n}\n\n.modal-textarea {\n  resize: vertical;\n  min-height: 80px;\n}\n\n.modal-footer {\n  margin-top: 16px;\n  display: flex;\n  justify-content: flex-end;\n  gap: 8px;\n}\n\n.modal-submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;\n}\n\n.modal-submit-btn:hover {\n  background: linear-gradient(135deg, #5aa2ff, #8b57b2);\n  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);\n  transform: translateY(-1px);\n}\n\n.modal-cancel-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: 1px solid #d1d5db;\n  background: #ffffff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n  cursor: pointer;\n  transition: background 0.15s ease, color 0.15s ease, border-color 0.15s ease;\n}\n\n.modal-cancel-btn:hover {\n  background: #f3f4f6;\n  border-color: #cbd5f5;\n}",
    "App.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport blogStore from './stores/blog'\n\nconst App: React.FC = observer(() => {\n  const { formVisible } = blogStore\n\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n      {formVisible && <BlogForm />}\n    </div>\n  )\n})\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport blogStore from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const { addBlog, hideForm } = blogStore\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (!title.trim() || !detail.trim()) return\n    addBlog({ title: title.trim(), detail: detail.trim() })\n    setTitle('')\n    setDetail('')\n    hideForm()\n  }\n\n  const handleCancel = () => {\n    setTitle('')\n    setDetail('')\n    hideForm()\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">Create Blog</h2>\n          <button className=\"close-btn\" onClick={hideForm}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit}>\n          <div className=\"modal-body\">\n            <div className=\"modal-field\">\n              <label className=\"modal-label\" htmlFor=\"blog-title\">\n                Title\n              </label>\n              <input\n                id=\"blog-title\"\n                className=\"modal-input\"\n                type=\"text\"\n                value={title}\n                onChange={(e) => setTitle(e.target.value)}\n                placeholder=\"Enter blog title\"\n              />\n            </div>\n            <div className=\"modal-field\">\n              <label className=\"modal-label\" htmlFor=\"blog-detail\">\n                Detail\n              </label>\n              <textarea\n                id=\"blog-detail\"\n                className=\"modal-textarea\"\n                value={detail}\n                onChange={(e) => setDetail(e.target.value)}\n                placeholder=\"Write something interesting...\"\n              />\n            </div>\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"button\" className=\"modal-cancel-btn\" onClick={handleCancel}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"modal-submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n  selectedTitle: string\n  onSelect: (title: string) => void\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs, selectedTitle, onSelect }) => {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${blog.title === selectedTitle ? 'list-item-selected' : ''}`}\n          onClick={() => onSelect(blog.title)}\n        >\n          <span className=\"list-item-title\">{blog.title}</span>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport blogStore from '../stores/blog'\n\nconst Header: React.FC = () => {\n  const { toggleFormVisible } = blogStore\n\n  return (\n    <header className=\"header\">\n      <div className=\"header-title\">Hello Blog</div>\n      <div className=\"header-actions\">\n        <button className=\"add-blog-btn\" onClick={toggleFormVisible}>\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport blogStore from '../stores/blog'\n\nconst Main: React.FC = observer(() => {\n  const { blogs, selectedBlogTitle, setSelectedBlog } = blogStore\n  const currentBlog = blogs.find((b) => b.title === selectedBlogTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} selectedTitle={selectedBlogTitle} onSelect={setSelectedBlog} />\n      <div className=\"blog-container\">\n        {currentBlog && <Blog title={currentBlog.title} detail={currentBlog.detail} />}\n      </div>\n    </main>\n  )\n})\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { makeAutoObservable } from 'mobx'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nclass BlogStore {\n  blogs: Blog[] = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ]\n\n  selectedBlogTitle: string = 'Morning'\n  formVisible: boolean = false\n\n  constructor() {\n    makeAutoObservable(this)\n  }\n\n  setSelectedBlog = (title: string) => {\n    this.selectedBlogTitle = title\n  }\n\n  toggleFormVisible = () => {\n    this.formVisible = !this.formVisible\n  }\n\n  showForm = () => {\n    this.formVisible = true\n  }\n\n  hideForm = () => {\n    this.formVisible = false\n  }\n\n  addBlog = (blog: Blog) => {\n    this.blogs.push(blog)\n    this.selectedBlogTitle = blog.title\n  }\n}\n\nconst blogStore = new BlogStore()\n\nexport default blogStore"
  },
  "type": "normal",
  "task": "1) An API is prepared, here is the docs of API:\nGET /api/blogs\n<response_definition>\n  interface Response {\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) In stores/blog.ts, add an async action to fetch data from API and update the blog list data in the store.\n3) When App.tsx mounted, call the fetch action to start fetching blogs.\n4) When API is fetching, show 'Blog is loading' in App.tsx. Use observer in mobx-react-lite to auto update.\n5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.\n"
}
```
        
        
*Response (699 outputTokens):*


```tsx
App.tsx
import React, { useEffect } from 'react'
import { observer } from 'mobx-react-lite'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import blogStore from './stores/blog'

const App: React.FC = observer(() => {
  const { formVisible, fetchBlogs, isLoading } = blogStore

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <div style={{ padding: '20px' }}>Blog is loading</div>
      ) : (
        <>
          <Main />
          {formVisible && <BlogForm />}
        </>
      )}
    </div>
  )
})

export default App
```
  
  

```tsx
components/Header.tsx
import React from 'react'
import { observer } from 'mobx-react-lite'
import blogStore from '../stores/blog'

const Header: React.FC = observer(() => {
  const { toggleFormVisible, isLoading } = blogStore

  return (
    <header className="header">
      <div className="header-title">Hello Blog</div>
      <div className="header-actions">
        <button className="add-blog-btn" onClick={toggleFormVisible} disabled={isLoading}>
          Add Blog
        </button>
      </div>
    </header>
  )
})

export default Header
```
  
  

```ts
stores/blog.ts
import { makeAutoObservable, runInAction } from 'mobx'

type Blog = {
  title: string
  detail: string
}

class BlogStore {
  blogs: Blog[] = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ]

  selectedBlogTitle: string = 'Morning'
  formVisible: boolean = false
  isLoading: boolean = false

  constructor() {
    makeAutoObservable(this)
  }

  setSelectedBlog = (title: string) => {
    this.selectedBlogTitle = title
  }

  toggleFormVisible = () => {
    this.formVisible = !this.formVisible
  }

  showForm = () => {
    this.formVisible = true
  }

  hideForm = () => {
    this.formVisible = false
  }

  addBlog = (blog: Blog) => {
    this.blogs.push(blog)
    this.selectedBlogTitle = blog.title
  }

  fetchBlogs = async () => {
    this.isLoading = true
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      runInAction(() => {
        this.blogs = data.blogs
        this.selectedBlogTitle = this.blogs[0]?.title ?? ''
      })
    } catch (e) {
      console.error(e)
    } finally {
      runInAction(() => {
        this.isLoading = false
      })
    }
  }
}

const blogStore = new BlogStore()

export default blogStore
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
1) Add appealing Form with label (label[htmlFor="title"], label[htmlFor="detail"]) in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); 
2) When submitted, append this Blog to BlogList, and set this Blog as selected.
3) Use MobX actions to append form data to blogs. 
4) Check title duplication when submit clicked. When title is duplicated, stop submitting and show a red border around the input field.
5) Add a span(.blog-list-len) near 'Hello Blog' in Header.tsx to show the length of blogs

        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request (9981 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  position: relative;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.header-actions {\n  position: absolute;\n  right: 20px;\n  top: 50%;\n  transform: translateY(-50%);\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  background: linear-gradient(135deg, #4a90e2, #357abd);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #5aa2ff, #3f88d0);\n  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(15, 35, 95, 0.3);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 20px;\n  box-sizing: border-box;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n  flex: 1;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin: 0 0 4px 0;\n}\n\n.blog-detail {\n  margin: 0;\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n  display: flex;\n  flex-direction: column;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  display: flex;\n  align-items: center;\n  padding: 0 10px;\n  border-radius: 999px;\n  margin-bottom: 8px;\n  background: linear-gradient(135deg, #fdfbfb, #ebedee);\n  cursor: pointer;\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, border-color 0.2s ease;\n  border: 1px solid #e0e4f0;\n  font-size: 14px;\n  color: #333;\n  position: relative;\n  overflow: hidden;\n}\n\n.list-item::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.15), transparent 55%);\n  opacity: 0;\n  transition: opacity 0.2s ease;\n  pointer-events: none;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #e8ebff);\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item:hover::before {\n  opacity: 1;\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-selected {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: #ffffff;\n  border-color: rgba(255, 255, 255, 0.6);\n  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);\n}\n\n.list-item-selected::before {\n  opacity: 0.6;\n  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.5), transparent 55%);\n}\n\n.list-item-selected:hover {\n  transform: translateY(-1px) scale(1.01);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background: rgba(15, 23, 42, 0.45);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 999;\n}\n\n.modal {\n  background: #ffffff;\n  border-radius: 16px;\n  width: 420px;\n  max-width: 90vw;\n  box-shadow: 0 18px 45px rgba(15, 23, 42, 0.35);\n  position: relative;\n  padding: 24px 24px 20px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 16px;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  font-size: 18px;\n  font-weight: 600;\n  cursor: pointer;\n  color: #6b7280;\n  padding: 4px 8px;\n  border-radius: 999px;\n  transition: background 0.15s ease, color 0.15s ease, transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background: rgba(148, 163, 184, 0.15);\n  color: #111827;\n  transform: scale(1.05);\n}\n\n.modal-body {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.modal-field {\n  display: flex;\n  flex-direction: column;\n  gap: 4px;\n}\n\n.modal-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #374151;\n}\n\n.modal-input,\n.modal-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease;\n}\n\n.modal-input:focus,\n.modal-textarea:focus {\n  border-color: #4a90e2;\n  box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.2);\n}\n\n.modal-textarea {\n  resize: vertical;\n  min-height: 80px;\n}\n\n.modal-footer {\n  margin-top: 16px;\n  display: flex;\n  justify-content: flex-end;\n  gap: 8px;\n}\n\n.modal-submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;\n}\n\n.modal-submit-btn:hover {\n  background: linear-gradient(135deg, #5aa2ff, #8b57b2);\n  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);\n  transform: translateY(-1px);\n}\n\n.modal-cancel-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: 1px solid #d1d5db;\n  background: #ffffff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n  cursor: pointer;\n  transition: background 0.15s ease, color 0.15s ease, border-color 0.15s ease;\n}\n\n.modal-cancel-btn:hover {\n  background: #f3f4f6;\n  border-color: #cbd5f5;\n}",
    "App.tsx": "import React, { useEffect } from 'react'\nimport { observer } from 'mobx-react-lite'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport blogStore from './stores/blog'\n\nconst App: React.FC = observer(() => {\n  const { formVisible, fetchBlogs, isLoading } = blogStore\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <div style={{ padding: '20px' }}>Blog is loading</div>\n      ) : (\n        <>\n          <Main />\n          {formVisible && <BlogForm />}\n        </>\n      )}\n    </div>\n  )\n})\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport blogStore from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const { addBlog, hideForm } = blogStore\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (!title.trim() || !detail.trim()) return\n    addBlog({ title: title.trim(), detail: detail.trim() })\n    setTitle('')\n    setDetail('')\n    hideForm()\n  }\n\n  const handleCancel = () => {\n    setTitle('')\n    setDetail('')\n    hideForm()\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">Create Blog</h2>\n          <button className=\"close-btn\" onClick={hideForm}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit}>\n          <div className=\"modal-body\">\n            <div className=\"modal-field\">\n              <label className=\"modal-label\" htmlFor=\"blog-title\">\n                Title\n              </label>\n              <input\n                id=\"blog-title\"\n                className=\"modal-input\"\n                type=\"text\"\n                value={title}\n                onChange={(e) => setTitle(e.target.value)}\n                placeholder=\"Enter blog title\"\n              />\n            </div>\n            <div className=\"modal-field\">\n              <label className=\"modal-label\" htmlFor=\"blog-detail\">\n                Detail\n              </label>\n              <textarea\n                id=\"blog-detail\"\n                className=\"modal-textarea\"\n                value={detail}\n                onChange={(e) => setDetail(e.target.value)}\n                placeholder=\"Write something interesting...\"\n              />\n            </div>\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"button\" className=\"modal-cancel-btn\" onClick={handleCancel}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"modal-submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n  selectedTitle: string\n  onSelect: (title: string) => void\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs, selectedTitle, onSelect }) => {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${blog.title === selectedTitle ? 'list-item-selected' : ''}`}\n          onClick={() => onSelect(blog.title)}\n        >\n          <span className=\"list-item-title\">{blog.title}</span>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport blogStore from '../stores/blog'\n\nconst Header: React.FC = observer(() => {\n  const { toggleFormVisible, isLoading } = blogStore\n\n  return (\n    <header className=\"header\">\n      <div className=\"header-title\">Hello Blog</div>\n      <div className=\"header-actions\">\n        <button className=\"add-blog-btn\" onClick={toggleFormVisible} disabled={isLoading}>\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n})\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport blogStore from '../stores/blog'\n\nconst Main: React.FC = observer(() => {\n  const { blogs, selectedBlogTitle, setSelectedBlog } = blogStore\n  const currentBlog = blogs.find((b) => b.title === selectedBlogTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} selectedTitle={selectedBlogTitle} onSelect={setSelectedBlog} />\n      <div className=\"blog-container\">\n        {currentBlog && <Blog title={currentBlog.title} detail={currentBlog.detail} />}\n      </div>\n    </main>\n  )\n})\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { makeAutoObservable, runInAction } from 'mobx'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nclass BlogStore {\n  blogs: Blog[] = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ]\n\n  selectedBlogTitle: string = 'Morning'\n  formVisible: boolean = false\n  isLoading: boolean = false\n\n  constructor() {\n    makeAutoObservable(this)\n  }\n\n  setSelectedBlog = (title: string) => {\n    this.selectedBlogTitle = title\n  }\n\n  toggleFormVisible = () => {\n    this.formVisible = !this.formVisible\n  }\n\n  showForm = () => {\n    this.formVisible = true\n  }\n\n  hideForm = () => {\n    this.formVisible = false\n  }\n\n  addBlog = (blog: Blog) => {\n    this.blogs.push(blog)\n    this.selectedBlogTitle = blog.title\n  }\n\n  fetchBlogs = async () => {\n    this.isLoading = true\n    try {\n      const res = await fetch('/api/blogs')\n      if (!res.ok) {\n        throw new Error('Failed to fetch blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      runInAction(() => {\n        this.blogs = data.blogs\n        this.selectedBlogTitle = this.blogs[0]?.title ?? ''\n      })\n    } catch (e) {\n      console.error(e)\n    } finally {\n      runInAction(() => {\n        this.isLoading = false\n      })\n    }\n  }\n}\n\nconst blogStore = new BlogStore()\n\nexport default blogStore"
  },
  "type": "normal",
  "task": "1) Add appealing Form with label (label[htmlFor=\"title\"], label[htmlFor=\"detail\"]) in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); \n2) When submitted, append this Blog to BlogList, and set this Blog as selected.\n3) Use MobX actions to append form data to blogs. \n4) Check title duplication when submit clicked. When title is duplicated, stop submitting and show a red border around the input field.\n5) Add a span(.blog-list-len) near 'Hello Blog' in Header.tsx to show the length of blogs\n"
}
```
        
        
*Response (3902 outputTokens):*


```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
}

.header-title {
  flex: 1;
  text-align: center;
}

.blog-list-len {
  margin-left: 8px;
  padding: 2px 10px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.18);
  font-size: 13px;
  font-weight: 500;
}

.header-actions {
  position: absolute;
  right: 20px;
  top: 50%;
  transform: translateY(-50%);
}

.add-blog-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  background: linear-gradient(135deg, #4a90e2, #357abd);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #5aa2ff, #3f88d0);
  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(15, 35, 95, 0.3);
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 20px;
  box-sizing: border-box;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 12px;
  flex: 1;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin: 0 0 4px 0;
}

.blog-detail {
  margin: 0;
  font-size: 16px;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
  display: flex;
  flex-direction: column;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  display: flex;
  align-items: center;
  padding: 0 10px;
  border-radius: 999px;
  margin-bottom: 8px;
  background: linear-gradient(135deg, #fdfbfb, #ebedee);
  cursor: pointer;
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, border-color 0.2s ease;
  border: 1px solid #e0e4f0;
  font-size: 14px;
  color: #333;
  position: relative;
  overflow: hidden;
}

.list-item::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.15), transparent 55%);
  opacity: 0;
  transition: opacity 0.2s ease;
  pointer-events: none;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #e8ebff);
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.15);
  transform: translateY(-1px);
}

.list-item:hover::before {
  opacity: 1;
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-selected {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: #ffffff;
  border-color: rgba(255, 255, 255, 0.6);
  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);
}

.list-item-selected::before {
  opacity: 0.6;
  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.5), transparent 55%);
}

.list-item-selected:hover {
  transform: translateY(-1px) scale(1.01);
}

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
  background: #ffffff;
  border-radius: 16px;
  width: 420px;
  max-width: 90vw;
  box-shadow: 0 18px 45px rgba(15, 23, 42, 0.35);
  position: relative;
  padding: 24px 24px 20px 24px;
  box-sizing: border-box;
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
}

.modal-title {
  margin: 0;
  font-size: 20px;
  font-weight: 600;
  color: #111827;
}

.close-btn {
  border: none;
  background: transparent;
  font-size: 18px;
  font-weight: 600;
  cursor: pointer;
  color: #6b7280;
  padding: 4px 8px;
  border-radius: 999px;
  transition: background 0.15s ease, color 0.15s ease, transform 0.1s ease;
}

.close-btn:hover {
  background: rgba(148, 163, 184, 0.15);
  color: #111827;
  transform: scale(1.05);
}

.modal-body {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.modal-field {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.modal-label {
  font-size: 13px;
  font-weight: 500;
  color: #374151;
}

.modal-input,
.modal-textarea {
  border-radius: 10px;
  border: 1px solid #d1d5db;
  padding: 8px 10px;
  font-size: 14px;
  font-family: inherit;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease;
}

.modal-input:focus,
.modal-textarea:focus {
  border-color: #4a90e2;
  box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.2);
}

.modal-textarea {
  resize: vertical;
  min-height: 80px;
}

.modal-footer {
  margin-top: 16px;
  display: flex;
  justify-content: flex-end;
  gap: 8px;
}

.modal-submit-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;
}

.modal-submit-btn:hover {
  background: linear-gradient(135deg, #5aa2ff, #8b57b2);
  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);
  transform: translateY(-1px);
}

.modal-cancel-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: 1px solid #d1d5db;
  background: #ffffff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: background 0.15s ease, color 0.15s ease, border-color 0.15s ease;
}

.modal-cancel-btn:hover {
  background: #f3f4f6;
  border-color: #cbd5f5;
}

.modal-input-error {
  border-color: #dc2626;
  box-shadow: 0 0 0 2px rgba(220, 38, 38, 0.25);
}
```
  
  

```tsx
App.tsx
import React, { useEffect } from 'react'
import { observer } from 'mobx-react-lite'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import blogStore from './stores/blog'

const App: React.FC = observer(() => {
  const { formVisible, fetchBlogs, isLoading } = blogStore

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <div style={{ padding: '20px' }}>Blog is loading</div>
      ) : (
        <>
          <Main />
          {formVisible && <BlogForm />}
        </>
      )}
    </div>
  )
})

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
import blogStore from '../stores/blog'

const BlogForm: React.FC = () => {
  const { addBlog, hideForm, blogs } = blogStore
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()

    if (!trimmedTitle || !trimmedDetail) return

    const isDuplicate = blogs.some((b) => b.title === trimmedTitle)
    if (isDuplicate) {
      setTitleError(true)
      return
    }

    addBlog({ title: trimmedTitle, detail: trimmedDetail })
    setTitle('')
    setDetail('')
    setTitleError(false)
    hideForm()
  }

  const handleCancel = () => {
    setTitle('')
    setDetail('')
    setTitleError(false)
    hideForm()
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  return (
    <div className="modal-overlay">
      <div className="modal">
        <div className="modal-header">
          <h2 className="modal-title">Create Blog</h2>
          <button className="close-btn" onClick={hideForm}>
            x
          </button>
        </div>
        <form onSubmit={handleSubmit}>
          <div className="modal-body">
            <div className="modal-field">
              <label className="modal-label" htmlFor="title">
                Title
              </label>
              <input
                id="title"
                className={`modal-input ${titleError ? 'modal-input-error' : ''}`}
                type="text"
                value={title}
                onChange={handleTitleChange}
                placeholder="Enter blog title"
              />
            </div>
            <div className="modal-field">
              <label className="modal-label" htmlFor="detail">
                Detail
              </label>
              <textarea
                id="detail"
                className="modal-textarea"
                value={detail}
                onChange={(e) => setDetail(e.target.value)}
                placeholder="Write something interesting..."
              />
            </div>
          </div>
          <div className="modal-footer">
            <button type="button" className="modal-cancel-btn" onClick={handleCancel}>
              Cancel
            </button>
            <button type="submit" className="modal-submit-btn submit-btn">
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

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
  selectedTitle: string
  onSelect: (title: string) => void
}

const BlogList: React.FC<BlogListProps> = ({ blogs, selectedTitle, onSelect }) => {
  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${blog.title === selectedTitle ? 'list-item-selected' : ''}`}
          onClick={() => onSelect(blog.title)}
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
import { observer } from 'mobx-react-lite'
import blogStore from '../stores/blog'

const Header: React.FC = observer(() => {
  const { toggleFormVisible, isLoading, blogs } = blogStore

  return (
    <header className="header">
      <div className="header-title">
        Hello Blog
        <span className="blog-list-len">{blogs.length}</span>
      </div>
      <div className="header-actions">
        <button className="add-blog-btn" onClick={toggleFormVisible} disabled={isLoading}>
          Add Blog
        </button>
      </div>
    </header>
  )
})

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import { observer } from 'mobx-react-lite'
import Blog from './Blog'
import BlogList from './BlogList'
import blogStore from '../stores/blog'

const Main: React.FC = observer(() => {
  const { blogs, selectedBlogTitle, setSelectedBlog } = blogStore
  const currentBlog = blogs.find((b) => b.title === selectedBlogTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} selectedTitle={selectedBlogTitle} onSelect={setSelectedBlog} />
      <div className="blog-container">
        {currentBlog && <Blog title={currentBlog.title} detail={currentBlog.detail} />}
      </div>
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
import { makeAutoObservable, runInAction } from 'mobx'

type Blog = {
  title: string
  detail: string
}

class BlogStore {
  blogs: Blog[] = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ]

  selectedBlogTitle: string = 'Morning'
  formVisible: boolean = false
  isLoading: boolean = false

  constructor() {
    makeAutoObservable(this)
  }

  setSelectedBlog = (title: string) => {
    this.selectedBlogTitle = title
  }

  toggleFormVisible = () => {
    this.formVisible = !this.formVisible
  }

  showForm = () => {
    this.formVisible = true
  }

  hideForm = () => {
    this.formVisible = false
  }

  addBlog = (blog: Blog) => {
    this.blogs.push(blog)
    this.selectedBlogTitle = blog.title
  }

  fetchBlogs = async () => {
    this.isLoading = true
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      runInAction(() => {
        this.blogs = data.blogs
        this.selectedBlogTitle = this.blogs[0]?.title ?? ''
      })
    } catch (e) {
      console.error(e)
    } finally {
      runInAction(() => {
        this.isLoading = false
      })
    }
  }
}

const blogStore = new BlogStore()

export default blogStore
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ❌
        
*Description:*
1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx to delete the selected blog.
2) When blog deleted, set the first blog in blogs as selected.
3) If blogs is empty, shows 'No Blog' instead.

        

*Screenshot:*
![screenshot-task-7-0](./task-7-1.png)

        
    
*Request (10161 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  position: relative;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.blog-list-len {\n  margin-left: 8px;\n  padding: 2px 10px;\n  border-radius: 999px;\n  background: rgba(255, 255, 255, 0.18);\n  font-size: 13px;\n  font-weight: 500;\n}\n\n.header-actions {\n  position: absolute;\n  right: 20px;\n  top: 50%;\n  transform: translateY(-50%);\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  background: linear-gradient(135deg, #4a90e2, #357abd);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #5aa2ff, #3f88d0);\n  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(15, 35, 95, 0.3);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 20px;\n  box-sizing: border-box;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n  flex: 1;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin: 0 0 4px 0;\n}\n\n.blog-detail {\n  margin: 0;\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n  display: flex;\n  flex-direction: column;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  display: flex;\n  align-items: center;\n  padding: 0 10px;\n  border-radius: 999px;\n  margin-bottom: 8px;\n  background: linear-gradient(135deg, #fdfbfb, #ebedee);\n  cursor: pointer;\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, border-color 0.2s ease;\n  border: 1px solid #e0e4f0;\n  font-size: 14px;\n  color: #333;\n  position: relative;\n  overflow: hidden;\n}\n\n.list-item::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.15), transparent 55%);\n  opacity: 0;\n  transition: opacity 0.2s ease;\n  pointer-events: none;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #e8ebff);\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item:hover::before {\n  opacity: 1;\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-selected {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: #ffffff;\n  border-color: rgba(255, 255, 255, 0.6);\n  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);\n}\n\n.list-item-selected::before {\n  opacity: 0.6;\n  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.5), transparent 55%);\n}\n\n.list-item-selected:hover {\n  transform: translateY(-1px) scale(1.01);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background: rgba(15, 23, 42, 0.45);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 999;\n}\n\n.modal {\n  background: #ffffff;\n  border-radius: 16px;\n  width: 420px;\n  max-width: 90vw;\n  box-shadow: 0 18px 45px rgba(15, 23, 42, 0.35);\n  position: relative;\n  padding: 24px 24px 20px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 16px;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  font-size: 18px;\n  font-weight: 600;\n  cursor: pointer;\n  color: #6b7280;\n  padding: 4px 8px;\n  border-radius: 999px;\n  transition: background 0.15s ease, color 0.15s ease, transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background: rgba(148, 163, 184, 0.15);\n  color: #111827;\n  transform: scale(1.05);\n}\n\n.modal-body {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.modal-field {\n  display: flex;\n  flex-direction: column;\n  gap: 4px;\n}\n\n.modal-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #374151;\n}\n\n.modal-input,\n.modal-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease;\n}\n\n.modal-input:focus,\n.modal-textarea:focus {\n  border-color: #4a90e2;\n  box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.2);\n}\n\n.modal-textarea {\n  resize: vertical;\n  min-height: 80px;\n}\n\n.modal-footer {\n  margin-top: 16px;\n  display: flex;\n  justify-content: flex-end;\n  gap: 8px;\n}\n\n.modal-submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;\n}\n\n.modal-submit-btn:hover {\n  background: linear-gradient(135deg, #5aa2ff, #8b57b2);\n  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);\n  transform: translateY(-1px);\n}\n\n.modal-cancel-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: 1px solid #d1d5db;\n  background: #ffffff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n  cursor: pointer;\n  transition: background 0.15s ease, color 0.15s ease, border-color 0.15s ease;\n}\n\n.modal-cancel-btn:hover {\n  background: #f3f4f6;\n  border-color: #cbd5f5;\n}\n\n.modal-input-error {\n  border-color: #dc2626;\n  box-shadow: 0 0 0 2px rgba(220, 38, 38, 0.25);\n}",
    "App.tsx": "import React, { useEffect } from 'react'\nimport { observer } from 'mobx-react-lite'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport blogStore from './stores/blog'\n\nconst App: React.FC = observer(() => {\n  const { formVisible, fetchBlogs, isLoading } = blogStore\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <div style={{ padding: '20px' }}>Blog is loading</div>\n      ) : (\n        <>\n          <Main />\n          {formVisible && <BlogForm />}\n        </>\n      )}\n    </div>\n  )\n})\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  return (\n    <article>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport blogStore from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const { addBlog, hideForm, blogs } = blogStore\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n\n    if (!trimmedTitle || !trimmedDetail) return\n\n    const isDuplicate = blogs.some((b) => b.title === trimmedTitle)\n    if (isDuplicate) {\n      setTitleError(true)\n      return\n    }\n\n    addBlog({ title: trimmedTitle, detail: trimmedDetail })\n    setTitle('')\n    setDetail('')\n    setTitleError(false)\n    hideForm()\n  }\n\n  const handleCancel = () => {\n    setTitle('')\n    setDetail('')\n    setTitleError(false)\n    hideForm()\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">Create Blog</h2>\n          <button className=\"close-btn\" onClick={hideForm}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit}>\n          <div className=\"modal-body\">\n            <div className=\"modal-field\">\n              <label className=\"modal-label\" htmlFor=\"title\">\n                Title\n              </label>\n              <input\n                id=\"title\"\n                className={`modal-input ${titleError ? 'modal-input-error' : ''}`}\n                type=\"text\"\n                value={title}\n                onChange={handleTitleChange}\n                placeholder=\"Enter blog title\"\n              />\n            </div>\n            <div className=\"modal-field\">\n              <label className=\"modal-label\" htmlFor=\"detail\">\n                Detail\n              </label>\n              <textarea\n                id=\"detail\"\n                className=\"modal-textarea\"\n                value={detail}\n                onChange={(e) => setDetail(e.target.value)}\n                placeholder=\"Write something interesting...\"\n              />\n            </div>\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"button\" className=\"modal-cancel-btn\" onClick={handleCancel}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"modal-submit-btn submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n  selectedTitle: string\n  onSelect: (title: string) => void\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs, selectedTitle, onSelect }) => {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${blog.title === selectedTitle ? 'list-item-selected' : ''}`}\n          onClick={() => onSelect(blog.title)}\n        >\n          <span className=\"list-item-title\">{blog.title}</span>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport blogStore from '../stores/blog'\n\nconst Header: React.FC = observer(() => {\n  const { toggleFormVisible, isLoading, blogs } = blogStore\n\n  return (\n    <header className=\"header\">\n      <div className=\"header-title\">\n        Hello Blog\n        <span className=\"blog-list-len\">{blogs.length}</span>\n      </div>\n      <div className=\"header-actions\">\n        <button className=\"add-blog-btn\" onClick={toggleFormVisible} disabled={isLoading}>\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n})\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport blogStore from '../stores/blog'\n\nconst Main: React.FC = observer(() => {\n  const { blogs, selectedBlogTitle, setSelectedBlog } = blogStore\n  const currentBlog = blogs.find((b) => b.title === selectedBlogTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} selectedTitle={selectedBlogTitle} onSelect={setSelectedBlog} />\n      <div className=\"blog-container\">\n        {currentBlog && <Blog title={currentBlog.title} detail={currentBlog.detail} />}\n      </div>\n    </main>\n  )\n})\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { makeAutoObservable, runInAction } from 'mobx'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nclass BlogStore {\n  blogs: Blog[] = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ]\n\n  selectedBlogTitle: string = 'Morning'\n  formVisible: boolean = false\n  isLoading: boolean = false\n\n  constructor() {\n    makeAutoObservable(this)\n  }\n\n  setSelectedBlog = (title: string) => {\n    this.selectedBlogTitle = title\n  }\n\n  toggleFormVisible = () => {\n    this.formVisible = !this.formVisible\n  }\n\n  showForm = () => {\n    this.formVisible = true\n  }\n\n  hideForm = () => {\n    this.formVisible = false\n  }\n\n  addBlog = (blog: Blog) => {\n    this.blogs.push(blog)\n    this.selectedBlogTitle = blog.title\n  }\n\n  fetchBlogs = async () => {\n    this.isLoading = true\n    try {\n      const res = await fetch('/api/blogs')\n      if (!res.ok) {\n        throw new Error('Failed to fetch blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      runInAction(() => {\n        this.blogs = data.blogs\n        this.selectedBlogTitle = this.blogs[0]?.title ?? ''\n      })\n    } catch (e) {\n      console.error(e)\n    } finally {\n      runInAction(() => {\n        this.isLoading = false\n      })\n    }\n  }\n}\n\nconst blogStore = new BlogStore()\n\nexport default blogStore"
  },
  "type": "normal",
  "task": "1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx to delete the selected blog.\n2) When blog deleted, set the first blog in blogs as selected.\n3) If blogs is empty, shows 'No Blog' instead.\n"
}
```
        
        
*Response (167 outputTokens):*


```tsx
components/Blog.tsx
import React from 'react'
import blogStore from '../stores/blog'

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = ({ title, detail }) => {
  const { deleteBlog } = blogStore

  const handleDelete = () => {
    deleteBlog(title)
  }

  return (
    <article style={{ position: 'relative' }}>
      <button className="delete-btn" onClick={handleDelete}>
        Delete
      </button>
      <h2 className="blog-title">{title}</h2>
      <p className="blog-detail">{detail}</p>
    </article>
  )
}

export default Blog
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/mobx@0.0.1 test
> npx @web-bench/test-util 7
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec 
Running 21 tests using 9 workers
  1) [chromium] › test/task-7.spec.js:50:1 › Test Delete Button in the top right of Main ───────────
    Error: expect(received).toBeGreaterThan(expected)
    Expected: > 800
    Received:   367.2734375
      54 |
      55 |   // The button is positioned far to the left to ensure it does not overlap with the text "Morning My Friends"
    > 56 |   expect(c1.centerX).toBeGreaterThan(c2.centerX)
         |                      ^
      57 |   expect(c1.centerY).toBeLessThan(c2.centerY)
      58 |
      59 |   // The button is positioned below the header
        at ./task-7.spec.js:56:22
    Error Context: test-results/task-7-Test-Delete-Button-in-the-top-right-of-Main-chromium/error-context.md
  2) [chromium] › test/task-7.spec.js:63:1 › Test Delete all items ─────────────────────────────────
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
      65 |   await page.locator('.delete-btn:text("Delete")').click()
      66 |
    > 67 |   await expect(page.getByText('Morning')).toBeHidden()
         |                                           ^
      68 |   await expect(page.getByText('Travel')).toBeHidden()
      69 |
      70 |   await expect(page.getByText('Hello Blog')).toBeVisible()
        at ./task-7.spec.js:67:43
    Error Context: test-results/task-7-Test-Delete-all-items-chromium/error-context.md
  3) [chromium] › test/task-7.spec.js:22:1 › Check Delete Directly ─────────────────────────────────
    Error: expect(locator).toBeHidden() failed
    Locator:  locator('.list-item:has-text("Morning")')
    Expected: hidden
    Received: visible
    Timeout:  5000ms
    Call log:
      - Expect "toBeHidden" with timeout 5000ms
      - waiting for locator('.list-item:has-text("Morning")')
        9 × locator resolved to <div class="list-item list-item-selected">…</div>
          - unexpected value "visible"
      25 |
      26 |   const morningListItem = page.locator('.list-item:has-text("Morning")')
    > 27 |   await expect(morningListItem).toBeHidden()
         |                                 ^
      28 |   await expect(page.getByText('Morning My Friends')).toBeHidden()
      29 |
      30 |   await expect(page.getByText('I love traveling!')).toBeVisible()
        at ./task-7.spec.js:27:33
    Error Context: test-results/task-7-Check-Delete-Directly-chromium/error-context.md
  4) [chromium] › test/task-7.spec.js:33:1 › Check Create And Delete it ────────────────────────────
    Error: expect(locator).toBeHidden() failed
    Locator:  locator('.list-item:has-text("DeleteTest")')
    Expected: hidden
    Received: visible
    Timeout:  5000ms
    Call log:
      - Expect "toBeHidden" with timeout 5000ms
      - waiting for locator('.list-item:has-text("DeleteTest")')
        9 × locator resolved to <div class="list-item list-item-selected">…</div>
          - unexpected value "visible"
      44 |   const deleteBtn = page.locator('.delete-btn:text("Delete")')
      45 |   await deleteBtn.click()
    > 46 |   await expect(duplicationCheckListItem).toBeHidden()
         |                                          ^
      47 |   await expect(page.getByText('Delete Test Content')).toBeHidden()
      48 | })
      49 |
        at ./task-7.spec.js:46:42
    Error Context: test-results/task-7-Check-Create-And-Delete-it-chromium/error-context.md
  4 failed
    [chromium] › test/task-7.spec.js:22:1 › Check Delete Directly ──────────────────────────────────
    [chromium] › test/task-7.spec.js:33:1 › Check Create And Delete it ─────────────────────────────
    [chromium] › test/task-7.spec.js:50:1 › Test Delete Button in the top right of Main ────────────
    [chromium] › test/task-7.spec.js:63:1 › Test Delete all items ──────────────────────────────────
  17 passed (8.5s)



#### 2nd Attempt ❌
        
*Description:*
1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx to delete the selected blog.
2) When blog deleted, set the first blog in blogs as selected.
3) If blogs is empty, shows 'No Blog' instead.

        

*Screenshot:*
![screenshot-task-7-1](./task-7-2.png)

        
    
*Request (11541 inputTokens):*
        
```json
{
  "files": {
    "App.css": "body {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.header {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  position: relative;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.blog-list-len {\n  margin-left: 8px;\n  padding: 2px 10px;\n  border-radius: 999px;\n  background: rgba(255, 255, 255, 0.18);\n  font-size: 13px;\n  font-weight: 500;\n}\n\n.header-actions {\n  position: absolute;\n  right: 20px;\n  top: 50%;\n  transform: translateY(-50%);\n}\n\n.add-blog-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  background: linear-gradient(135deg, #4a90e2, #357abd);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #5aa2ff, #3f88d0);\n  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);\n  transform: translateY(-1px);\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(15, 35, 95, 0.3);\n}\n\n.main {\n  flex: 1;\n  display: flex;\n  align-items: flex-start;\n  justify-content: flex-start;\n  padding: 20px;\n  box-sizing: border-box;\n}\n\n.blog-container {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n  flex: 1;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  font-weight: 600;\n  margin: 0 0 4px 0;\n}\n\n.blog-detail {\n  margin: 0;\n  font-size: 16px;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n  display: flex;\n  flex-direction: column;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  display: flex;\n  align-items: center;\n  padding: 0 10px;\n  border-radius: 999px;\n  margin-bottom: 8px;\n  background: linear-gradient(135deg, #fdfbfb, #ebedee);\n  cursor: pointer;\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, border-color 0.2s ease;\n  border: 1px solid #e0e4f0;\n  font-size: 14px;\n  color: #333;\n  position: relative;\n  overflow: hidden;\n}\n\n.list-item::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.15), transparent 55%);\n  opacity: 0;\n  transition: opacity 0.2s ease;\n  pointer-events: none;\n}\n\n.list-item:hover {\n  background: linear-gradient(135deg, #f5f7ff, #e8ebff);\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.15);\n  transform: translateY(-1px);\n}\n\n.list-item:hover::before {\n  opacity: 1;\n}\n\n.list-item-title {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n}\n\n.list-item-selected {\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: #ffffff;\n  border-color: rgba(255, 255, 255, 0.6);\n  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);\n}\n\n.list-item-selected::before {\n  opacity: 0.6;\n  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.5), transparent 55%);\n}\n\n.list-item-selected:hover {\n  transform: translateY(-1px) scale(1.01);\n}\n\n.modal-overlay {\n  position: fixed;\n  inset: 0;\n  background: rgba(15, 23, 42, 0.45);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 999;\n}\n\n.modal {\n  background: #ffffff;\n  border-radius: 16px;\n  width: 420px;\n  max-width: 90vw;\n  box-shadow: 0 18px 45px rgba(15, 23, 42, 0.35);\n  position: relative;\n  padding: 24px 24px 20px 24px;\n  box-sizing: border-box;\n}\n\n.modal-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  margin-bottom: 16px;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 20px;\n  font-weight: 600;\n  color: #111827;\n}\n\n.close-btn {\n  border: none;\n  background: transparent;\n  font-size: 18px;\n  font-weight: 600;\n  cursor: pointer;\n  color: #6b7280;\n  padding: 4px 8px;\n  border-radius: 999px;\n  transition: background 0.15s ease, color 0.15s ease, transform 0.1s ease;\n}\n\n.close-btn:hover {\n  background: rgba(148, 163, 184, 0.15);\n  color: #111827;\n  transform: scale(1.05);\n}\n\n.modal-body {\n  display: flex;\n  flex-direction: column;\n  gap: 12px;\n}\n\n.modal-field {\n  display: flex;\n  flex-direction: column;\n  gap: 4px;\n}\n\n.modal-label {\n  font-size: 13px;\n  font-weight: 500;\n  color: #374151;\n}\n\n.modal-input,\n.modal-textarea {\n  border-radius: 10px;\n  border: 1px solid #d1d5db;\n  padding: 8px 10px;\n  font-size: 14px;\n  font-family: inherit;\n  outline: none;\n  transition: border-color 0.15s ease, box-shadow 0.15s ease;\n}\n\n.modal-input:focus,\n.modal-textarea:focus {\n  border-color: #4a90e2;\n  box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.2);\n}\n\n.modal-textarea {\n  resize: vertical;\n  min-height: 80px;\n}\n\n.modal-footer {\n  margin-top: 16px;\n  display: flex;\n  justify-content: flex-end;\n  gap: 8px;\n}\n\n.modal-submit-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: none;\n  background: linear-gradient(135deg, #4a90e2, #7b4397);\n  color: #ffffff;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);\n  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;\n}\n\n.modal-submit-btn:hover {\n  background: linear-gradient(135deg, #5aa2ff, #8b57b2);\n  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);\n  transform: translateY(-1px);\n}\n\n.modal-cancel-btn {\n  padding: 8px 16px;\n  border-radius: 999px;\n  border: 1px solid #d1d5db;\n  background: #ffffff;\n  color: #374151;\n  font-size: 14px;\n  font-weight: 500;\n  cursor: pointer;\n  transition: background 0.15s ease, color 0.15s ease, border-color 0.15s ease;\n}\n\n.modal-cancel-btn:hover {\n  background: #f3f4f6;\n  border-color: #cbd5f5;\n}\n\n.modal-input-error {\n  border-color: #dc2626;\n  box-shadow: 0 0 0 2px rgba(220, 38, 38, 0.25);\n}",
    "App.tsx": "import React, { useEffect } from 'react'\nimport { observer } from 'mobx-react-lite'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport blogStore from './stores/blog'\n\nconst App: React.FC = observer(() => {\n  const { formVisible, fetchBlogs, isLoading } = blogStore\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <div style={{ padding: '20px' }}>Blog is loading</div>\n      ) : (\n        <>\n          <Main />\n          {formVisible && <BlogForm />}\n        </>\n      )}\n    </div>\n  )\n})\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\nimport blogStore from '../stores/blog'\n\ntype BlogProps = {\n  title: string\n  detail: string\n}\n\nconst Blog: React.FC<BlogProps> = ({ title, detail }) => {\n  const { deleteBlog } = blogStore\n\n  const handleDelete = () => {\n    deleteBlog(title)\n  }\n\n  return (\n    <article style={{ position: 'relative' }}>\n      <button className=\"delete-btn\" onClick={handleDelete}>\n        Delete\n      </button>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p className=\"blog-detail\">{detail}</p>\n    </article>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport blogStore from '../stores/blog'\n\nconst BlogForm: React.FC = () => {\n  const { addBlog, hideForm, blogs } = blogStore\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n\n    if (!trimmedTitle || !trimmedDetail) return\n\n    const isDuplicate = blogs.some((b) => b.title === trimmedTitle)\n    if (isDuplicate) {\n      setTitleError(true)\n      return\n    }\n\n    addBlog({ title: trimmedTitle, detail: trimmedDetail })\n    setTitle('')\n    setDetail('')\n    setTitleError(false)\n    hideForm()\n  }\n\n  const handleCancel = () => {\n    setTitle('')\n    setDetail('')\n    setTitleError(false)\n    hideForm()\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal\">\n        <div className=\"modal-header\">\n          <h2 className=\"modal-title\">Create Blog</h2>\n          <button className=\"close-btn\" onClick={hideForm}>\n            x\n          </button>\n        </div>\n        <form onSubmit={handleSubmit}>\n          <div className=\"modal-body\">\n            <div className=\"modal-field\">\n              <label className=\"modal-label\" htmlFor=\"title\">\n                Title\n              </label>\n              <input\n                id=\"title\"\n                className={`modal-input ${titleError ? 'modal-input-error' : ''}`}\n                type=\"text\"\n                value={title}\n                onChange={handleTitleChange}\n                placeholder=\"Enter blog title\"\n              />\n            </div>\n            <div className=\"modal-field\">\n              <label className=\"modal-label\" htmlFor=\"detail\">\n                Detail\n              </label>\n              <textarea\n                id=\"detail\"\n                className=\"modal-textarea\"\n                value={detail}\n                onChange={(e) => setDetail(e.target.value)}\n                placeholder=\"Write something interesting...\"\n              />\n            </div>\n          </div>\n          <div className=\"modal-footer\">\n            <button type=\"button\" className=\"modal-cancel-btn\" onClick={handleCancel}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"modal-submit-btn submit-btn\">\n              Create\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\ntype BlogListProps = {\n  blogs: Blog[]\n  selectedTitle: string\n  onSelect: (title: string) => void\n}\n\nconst BlogList: React.FC<BlogListProps> = ({ blogs, selectedTitle, onSelect }) => {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className={`list-item ${blog.title === selectedTitle ? 'list-item-selected' : ''}`}\n          onClick={() => onSelect(blog.title)}\n        >\n          <span className=\"list-item-title\">{blog.title}</span>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport blogStore from '../stores/blog'\n\nconst Header: React.FC = observer(() => {\n  const { toggleFormVisible, isLoading, blogs } = blogStore\n\n  return (\n    <header className=\"header\">\n      <div className=\"header-title\">\n        Hello Blog\n        <span className=\"blog-list-len\">{blogs.length}</span>\n      </div>\n      <div className=\"header-actions\">\n        <button className=\"add-blog-btn\" onClick={toggleFormVisible} disabled={isLoading}>\n          Add Blog\n        </button>\n      </div>\n    </header>\n  )\n})\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport { observer } from 'mobx-react-lite'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport blogStore from '../stores/blog'\n\nconst Main: React.FC = observer(() => {\n  const { blogs, selectedBlogTitle, setSelectedBlog } = blogStore\n  const currentBlog = blogs.find((b) => b.title === selectedBlogTitle) ?? blogs[0]\n\n  return (\n    <main className=\"main\">\n      <BlogList blogs={blogs} selectedTitle={selectedBlogTitle} onSelect={setSelectedBlog} />\n      <div className=\"blog-container\">\n        {currentBlog && <Blog title={currentBlog.title} detail={currentBlog.detail} />}\n      </div>\n    </main>\n  )\n})\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)",
    "stores/blog.ts": "import { makeAutoObservable, runInAction } from 'mobx'\n\ntype Blog = {\n  title: string\n  detail: string\n}\n\nclass BlogStore {\n  blogs: Blog[] = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' },\n  ]\n\n  selectedBlogTitle: string = 'Morning'\n  formVisible: boolean = false\n  isLoading: boolean = false\n\n  constructor() {\n    makeAutoObservable(this)\n  }\n\n  setSelectedBlog = (title: string) => {\n    this.selectedBlogTitle = title\n  }\n\n  toggleFormVisible = () => {\n    this.formVisible = !this.formVisible\n  }\n\n  showForm = () => {\n    this.formVisible = true\n  }\n\n  hideForm = () => {\n    this.formVisible = false\n  }\n\n  addBlog = (blog: Blog) => {\n    this.blogs.push(blog)\n    this.selectedBlogTitle = blog.title\n  }\n\n  fetchBlogs = async () => {\n    this.isLoading = true\n    try {\n      const res = await fetch('/api/blogs')\n      if (!res.ok) {\n        throw new Error('Failed to fetch blogs')\n      }\n      const data: { blogs: Blog[] } = await res.json()\n      runInAction(() => {\n        this.blogs = data.blogs\n        this.selectedBlogTitle = this.blogs[0]?.title ?? ''\n      })\n    } catch (e) {\n      console.error(e)\n    } finally {\n      runInAction(() => {\n        this.isLoading = false\n      })\n    }\n  }\n}\n\nconst blogStore = new BlogStore()\n\nexport default blogStore"
  },
  "type": "normal",
  "task": "1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx to delete the selected blog.\n2) When blog deleted, set the first blog in blogs as selected.\n3) If blogs is empty, shows 'No Blog' instead.\n",
  "error": "> @web-bench/mobx@0.0.1 test\n> npx @web-bench/test-util 7\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec \nRunning 21 tests using 9 workers\n  1) [chromium] › test/task-7.spec.js:50:1 › Test Delete Button in the top right of Main ───────────\n    Error: expect(received).toBeGreaterThan(expected)\n    Expected: > 800\n    Received:   367.2734375\n      54 |\n      55 |   // The button is positioned far to the left to ensure it does not overlap with the text \"Morning My Friends\"\n    > 56 |   expect(c1.centerX).toBeGreaterThan(c2.centerX)\n         |                      ^\n      57 |   expect(c1.centerY).toBeLessThan(c2.centerY)\n      58 |\n      59 |   // The button is positioned below the header\n        at ./task-7.spec.js:56:22\n    Error Context: test-results/task-7-Test-Delete-Button-in-the-top-right-of-Main-chromium/error-context.md\n  2) [chromium] › test/task-7.spec.js:63:1 › Test Delete all items ─────────────────────────────────\n    Error: expect(locator).toBeHidden() failed\n    Locator: getByText('Morning')\n    Expected: hidden\n    Error: strict mode violation: getByText('Morning') resolved to 3 elements:\n        1) <span class=\"list-item-title\">Morning</span> aka locator('span').filter({ hasText: 'Morning' })\n        2) <h2 class=\"blog-title\">Morning</h2> aka getByRole('heading', { name: 'Morning' })\n        3) <p class=\"blog-detail\">Morning My Friends</p> aka getByText('Morning My Friends')\n    Call log:\n      - Expect \"toBeHidden\" with timeout 5000ms\n      - waiting for getByText('Morning')\n      65 |   await page.locator('.delete-btn:text(\"Delete\")').click()\n      66 |\n    > 67 |   await expect(page.getByText('Morning')).toBeHidden()\n         |                                           ^\n      68 |   await expect(page.getByText('Travel')).toBeHidden()\n      69 |\n      70 |   await expect(page.getByText('Hello Blog')).toBeVisible()\n        at ./task-7.spec.js:67:43\n    Error Context: test-results/task-7-Test-Delete-all-items-chromium/error-context.md\n  3) [chromium] › test/task-7.spec.js:22:1 › Check Delete Directly ─────────────────────────────────\n    Error: expect(locator).toBeHidden() failed\n    Locator:  locator('.list-item:has-text(\"Morning\")')\n    Expected: hidden\n    Received: visible\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toBeHidden\" with timeout 5000ms\n      - waiting for locator('.list-item:has-text(\"Morning\")')\n        9 × locator resolved to <div class=\"list-item list-item-selected\">…</div>\n          - unexpected value \"visible\"\n      25 |\n      26 |   const morningListItem = page.locator('.list-item:has-text(\"Morning\")')\n    > 27 |   await expect(morningListItem).toBeHidden()\n         |                                 ^\n      28 |   await expect(page.getByText('Morning My Friends')).toBeHidden()\n      29 |\n      30 |   await expect(page.getByText('I love traveling!')).toBeVisible()\n        at ./task-7.spec.js:27:33\n    Error Context: test-results/task-7-Check-Delete-Directly-chromium/error-context.md\n  4) [chromium] › test/task-7.spec.js:33:1 › Check Create And Delete it ────────────────────────────\n    Error: expect(locator).toBeHidden() failed\n    Locator:  locator('.list-item:has-text(\"DeleteTest\")')\n    Expected: hidden\n    Received: visible\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toBeHidden\" with timeout 5000ms\n      - waiting for locator('.list-item:has-text(\"DeleteTest\")')\n        9 × locator resolved to <div class=\"list-item list-item-selected\">…</div>\n          - unexpected value \"visible\"\n      44 |   const deleteBtn = page.locator('.delete-btn:text(\"Delete\")')\n      45 |   await deleteBtn.click()\n    > 46 |   await expect(duplicationCheckListItem).toBeHidden()\n         |                                          ^\n      47 |   await expect(page.getByText('Delete Test Content')).toBeHidden()\n      48 | })\n      49 |\n        at ./task-7.spec.js:46:42\n    Error Context: test-results/task-7-Check-Create-And-Delete-it-chromium/error-context.md\n  4 failed\n    [chromium] › test/task-7.spec.js:22:1 › Check Delete Directly ──────────────────────────────────\n    [chromium] › test/task-7.spec.js:33:1 › Check Create And Delete it ─────────────────────────────\n    [chromium] › test/task-7.spec.js:50:1 › Test Delete Button in the top right of Main ────────────\n    [chromium] › test/task-7.spec.js:63:1 › Test Delete all items ──────────────────────────────────\n  17 passed (8.5s)"
}
```
        
        
*Response (4399 outputTokens):*


```css
absolute/path/to/App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.header {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
}

.header-title {
  flex: 1;
  text-align: center;
}

.blog-list-len {
  margin-left: 8px;
  padding: 2px 10px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.18);
  font-size: 13px;
  font-weight: 500;
}

.header-actions {
  position: absolute;
  right: 20px;
  top: 50%;
  transform: translateY(-50%);
}

.add-blog-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  background: linear-gradient(135deg, #4a90e2, #357abd);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #5aa2ff, #3f88d0);
  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);
  transform: translateY(-1px);
}

.add-blog-btn:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(15, 35, 95, 0.3);
}

.main {
  flex: 1;
  display: flex;
  align-items: flex-start;
  justify-content: flex-start;
  padding: 20px;
  box-sizing: border-box;
}

.blog-container {
  display: flex;
  flex-direction: column;
  gap: 12px;
  flex: 1;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  font-weight: 600;
  margin: 0 0 4px 0;
}

.blog-detail {
  margin: 0;
  font-size: 16px;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
  display: flex;
  flex-direction: column;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  display: flex;
  align-items: center;
  padding: 0 10px;
  border-radius: 999px;
  margin-bottom: 8px;
  background: linear-gradient(135deg, #fdfbfb, #ebedee);
  cursor: pointer;
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, border-color 0.2s ease;
  border: 1px solid #e0e4f0;
  font-size: 14px;
  color: #333;
  position: relative;
  overflow: hidden;
}

.list-item::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(74, 144, 226, 0.15), transparent 55%);
  opacity: 0;
  transition: opacity 0.2s ease;
  pointer-events: none;
}

.list-item:hover {
  background: linear-gradient(135deg, #f5f7ff, #e8ebff);
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.15);
  transform: translateY(-1px);
}

.list-item:hover::before {
  opacity: 1;
}

.list-item-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.list-item-selected {
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: #ffffff;
  border-color: rgba(255, 255, 255, 0.6);
  box-shadow: 0 4px 10px rgba(74, 144, 226, 0.35);
}

.list-item-selected::before {
  opacity: 0.6;
  background: radial-gradient(circle at top left, rgba(255, 255, 255, 0.5), transparent 55%);
}

.list-item-selected:hover {
  transform: translateY(-1px) scale(1.01);
}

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
  background: #ffffff;
  border-radius: 16px;
  width: 420px;
  max-width: 90vw;
  box-shadow: 0 18px 45px rgba(15, 23, 42, 0.35);
  position: relative;
  padding: 24px 24px 20px 24px;
  box-sizing: border-box;
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
}

.modal-title {
  margin: 0;
  font-size: 20px;
  font-weight: 600;
  color: #111827;
}

.close-btn {
  border: none;
  background: transparent;
  font-size: 18px;
  font-weight: 600;
  cursor: pointer;
  color: #6b7280;
  padding: 4px 8px;
  border-radius: 999px;
  transition: background 0.15s ease, color 0.15s ease, transform 0.1s ease;
}

.close-btn:hover {
  background: rgba(148, 163, 184, 0.15);
  color: #111827;
  transform: scale(1.05);
}

.modal-body {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.modal-field {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.modal-label {
  font-size: 13px;
  font-weight: 500;
  color: #374151;
}

.modal-input,
.modal-textarea {
  border-radius: 10px;
  border: 1px solid #d1d5db;
  padding: 8px 10px;
  font-size: 14px;
  font-family: inherit;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease;
}

.modal-input:focus,
.modal-textarea:focus {
  border-color: #4a90e2;
  box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.2);
}

.modal-textarea {
  resize: vertical;
  min-height: 80px;
}

.modal-footer {
  margin-top: 16px;
  display: flex;
  justify-content: flex-end;
  gap: 8px;
}

.modal-submit-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: none;
  background: linear-gradient(135deg, #4a90e2, #7b4397);
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(15, 35, 95, 0.35);
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease;
}

.modal-submit-btn:hover {
  background: linear-gradient(135deg, #5aa2ff, #8b57b2);
  box-shadow: 0 4px 10px rgba(15, 35, 95, 0.45);
  transform: translateY(-1px);
}

.modal-cancel-btn {
  padding: 8px 16px;
  border-radius: 999px;
  border: 1px solid #d1d5db;
  background: #ffffff;
  color: #374151;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: background 0.15s ease, color 0.15s ease, border-color 0.15s ease;
}

.modal-cancel-btn:hover {
  background: #f3f4f6;
  border-color: #cbd5f5;
}

.modal-input-error {
  border-color: #dc2626;
  box-shadow: 0 0 0 2px rgba(220, 38, 38, 0.25);
}

.blog-article {
  position: relative;
  padding-top: 16px;
}

.delete-btn {
  position: absolute;
  top: 0;
  right: 0;
  transform: translateY(0);
  padding: 6px 14px;
  border-radius: 999px;
  border: none;
  background: linear-gradient(135deg, #ef4444, #b91c1c);
  color: #ffffff;
  font-size: 13px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(127, 29, 29, 0.45);
  transition: background 0.2s ease, box-shadow 0.2s ease, transform 0.1s ease, opacity 0.15s ease;
}

.delete-btn:hover {
  background: linear-gradient(135deg, #f97373, #dc2626);
  box-shadow: 0 4px 10px rgba(127, 29, 29, 0.55);
  transform: translateY(-1px);
}

.delete-btn:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(127, 29, 29, 0.4);
}
```
  
  

```tsx
absolute/path/to/App.tsx
import React, { useEffect } from 'react'
import { observer } from 'mobx-react-lite'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import blogStore from './stores/blog'

const App: React.FC = observer(() => {
  const { formVisible, fetchBlogs, isLoading } = blogStore

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <div style={{ padding: '20px' }}>Blog is loading</div>
      ) : (
        <>
          <Main />
          {formVisible && <BlogForm />}
        </>
      )}
    </div>
  )
})

export default App
```
  
  

```tsx
absolute/path/to/components/Blog.tsx
import React from 'react'
import { observer } from 'mobx-react-lite'
import blogStore from '../stores/blog'

type BlogProps = {
  title: string
  detail: string
}

const Blog: React.FC<BlogProps> = observer(({ title, detail }) => {
  const { deleteBlog } = blogStore

  const handleDelete = () => {
    deleteBlog(title)
  }

  return (
    <article className="blog-article">
      <button className="delete-btn" onClick={handleDelete}>
        Delete
      </button>
      <h2 className="blog-title">{title}</h2>
      <p className="blog-detail">{detail}</p>
    </article>
  )
})

export default Blog
```
  
  

```tsx
absolute/path/to/components/BlogForm.tsx
import React, { useState } from 'react'
import blogStore from '../stores/blog'

const BlogForm: React.FC = () => {
  const { addBlog, hideForm, blogs } = blogStore
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()

    if (!trimmedTitle || !trimmedDetail) return

    const isDuplicate = blogs.some((b) => b.title === trimmedTitle)
    if (isDuplicate) {
      setTitleError(true)
      return
    }

    addBlog({ title: trimmedTitle, detail: trimmedDetail })
    setTitle('')
    setDetail('')
    setTitleError(false)
    hideForm()
  }

  const handleCancel = () => {
    setTitle('')
    setDetail('')
    setTitleError(false)
    hideForm()
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  return (
    <div className="modal-overlay">
      <div className="modal">
        <div className="modal-header">
          <h2 className="modal-title">Create Blog</h2>
          <button className="close-btn" onClick={hideForm}>
            x
          </button>
        </div>
        <form onSubmit={handleSubmit}>
          <div className="modal-body">
            <div className="modal-field">
              <label className="modal-label" htmlFor="title">
                Title
              </label>
              <input
                id="title"
                className={`modal-input ${titleError ? 'modal-input-error' : ''}`}
                type="text"
                value={title}
                onChange={handleTitleChange}
                placeholder="Enter blog title"
              />
            </div>
            <div className="modal-field">
              <label className="modal-label" htmlFor="detail">
                Detail
              </label>
              <textarea
                id="detail"
                className="modal-textarea"
                value={detail}
                onChange={(e) => setDetail(e.target.value)}
                placeholder="Write something interesting..."
              />
            </div>
          </div>
          <div className="modal-footer">
            <button type="button" className="modal-cancel-btn" onClick={handleCancel}>
              Cancel
            </button>
            <button type="submit" className="modal-submit-btn submit-btn">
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
absolute/path/to/components/BlogList.tsx
import React from 'react'

type Blog = {
  title: string
  detail: string
}

type BlogListProps = {
  blogs: Blog[]
  selectedTitle: string
  onSelect: (title: string) => void
}

const BlogList: React.FC<BlogListProps> = ({ blogs, selectedTitle, onSelect }) => {
  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div
          key={index}
          className={`list-item ${blog.title === selectedTitle ? 'list-item-selected' : ''}`}
          onClick={() => onSelect(blog.title)}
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
absolute/path/to/components/Header.tsx
import React from 'react'
import { observer } from 'mobx-react-lite'
import blogStore from '../stores/blog'

const Header: React.FC = observer(() => {
  const { toggleFormVisible, isLoading, blogs } = blogStore

  return (
    <header className="header">
      <div className="header-title">
        Hello Blog
        <span className="blog-list-len">{blogs.length}</span>
      </div>
      <div className="header-actions">
        <button className="add-blog-btn" onClick={toggleFormVisible} disabled={isLoading}>
          Add Blog
        </button>
      </div>
    </header>
  )
})

export default Header
```
  
  

```tsx
absolute/path/to/components/Main.tsx
import React from 'react'
import { observer } from 'mobx-react-lite'
import Blog from './Blog'
import BlogList from './BlogList'
import blogStore from '../stores/blog'

const Main: React.FC = observer(() => {
  const { blogs, selectedBlogTitle, setSelectedBlog } = blogStore
  const currentBlog = blogs.find((b) => b.title === selectedBlogTitle) ?? blogs[0]

  return (
    <main className="main">
      <BlogList blogs={blogs} selectedTitle={selectedBlogTitle} onSelect={setSelectedBlog} />
      <div className="blog-container">
        {currentBlog ? (
          <Blog title={currentBlog.title} detail={currentBlog.detail} />
        ) : (
          <div>No Blog</div>
        )}
      </div>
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
import { makeAutoObservable, runInAction } from 'mobx'

type Blog = {
  title: string
  detail: string
}

class BlogStore {
  blogs: Blog[] = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' },
  ]

  selectedBlogTitle: string = 'Morning'
  formVisible: boolean = false
  isLoading: boolean = false

  constructor() {
    makeAutoObservable(this)
  }

  setSelectedBlog = (title: string) => {
    this.selectedBlogTitle = title
  }

  toggleFormVisible = () => {
    this.formVisible = !this.formVisible
  }

  showForm = () => {
    this.formVisible = true
  }

  hideForm = () => {
    this.formVisible = false
  }

  addBlog = (blog: Blog) => {
    this.blogs.push(blog)
    this.selectedBlogTitle = blog.title
  }

  deleteBlog = (title: string) => {
    const index = this.blogs.findIndex((b) => b.title === title)
    if (index === -1) return
    this.blogs.splice(index, 1)
    if (this.blogs.length > 0) {
      this.selectedBlogTitle = this.blogs[0].title
    } else {
      this.selectedBlogTitle = ''
    }
  }

  fetchBlogs = async () => {
    this.isLoading = true
    try {
      const res = await fetch('/api/blogs')
      if (!res.ok) {
        throw new Error('Failed to fetch blogs')
      }
      const data: { blogs: Blog[] } = await res.json()
      runInAction(() => {
        this.blogs = data.blogs
        this.selectedBlogTitle = this.blogs[0]?.title ?? ''
      })
    } catch (e) {
      console.error(e)
    } finally {
      runInAction(() => {
        this.isLoading = false
      })
    }
  }
}

const blogStore = new BlogStore()

export default blogStore
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/mobx@0.0.1 test
> npx @web-bench/test-util 7
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec 
Running 21 tests using 9 workers
  1) [chromium] › test/task-7.spec.js:50:1 › Test Delete Button in the top right of Main ───────────
    Error: expect(received).toBeGreaterThan(expected)
    Expected: > 800
    Received:   367.2734375
      54 |
      55 |   // The button is positioned far to the left to ensure it does not overlap with the text "Morning My Friends"
    > 56 |   expect(c1.centerX).toBeGreaterThan(c2.centerX)
         |                      ^
      57 |   expect(c1.centerY).toBeLessThan(c2.centerY)
      58 |
      59 |   // The button is positioned below the header
        at ./task-7.spec.js:56:22
    Error Context: test-results/task-7-Test-Delete-Button-in-the-top-right-of-Main-chromium/error-context.md
  2) [chromium] › test/task-7.spec.js:63:1 › Test Delete all items ─────────────────────────────────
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
      65 |   await page.locator('.delete-btn:text("Delete")').click()
      66 |
    > 67 |   await expect(page.getByText('Morning')).toBeHidden()
         |                                           ^
      68 |   await expect(page.getByText('Travel')).toBeHidden()
      69 |
      70 |   await expect(page.getByText('Hello Blog')).toBeVisible()
        at ./task-7.spec.js:67:43
    Error Context: test-results/task-7-Test-Delete-all-items-chromium/error-context.md
  3) [chromium] › test/task-7.spec.js:22:1 › Check Delete Directly ─────────────────────────────────
    Error: expect(locator).toBeHidden() failed
    Locator:  locator('.list-item:has-text("Morning")')
    Expected: hidden
    Received: visible
    Timeout:  5000ms
    Call log:
      - Expect "toBeHidden" with timeout 5000ms
      - waiting for locator('.list-item:has-text("Morning")')
        9 × locator resolved to <div class="list-item list-item-selected">…</div>
          - unexpected value "visible"
      25 |
      26 |   const morningListItem = page.locator('.list-item:has-text("Morning")')
    > 27 |   await expect(morningListItem).toBeHidden()
         |                                 ^
      28 |   await expect(page.getByText('Morning My Friends')).toBeHidden()
      29 |
      30 |   await expect(page.getByText('I love traveling!')).toBeVisible()
        at ./task-7.spec.js:27:33
    Error Context: test-results/task-7-Check-Delete-Directly-chromium/error-context.md
  4) [chromium] › test/task-7.spec.js:33:1 › Check Create And Delete it ────────────────────────────
    Error: expect(locator).toBeHidden() failed
    Locator:  locator('.list-item:has-text("DeleteTest")')
    Expected: hidden
    Received: visible
    Timeout:  5000ms
    Call log:
      - Expect "toBeHidden" with timeout 5000ms
      - waiting for locator('.list-item:has-text("DeleteTest")')
        9 × locator resolved to <div class="list-item list-item-selected">…</div>
          - unexpected value "visible"
      44 |   const deleteBtn = page.locator('.delete-btn:text("Delete")')
      45 |   await deleteBtn.click()
    > 46 |   await expect(duplicationCheckListItem).toBeHidden()
         |                                          ^
      47 |   await expect(page.getByText('Delete Test Content')).toBeHidden()
      48 | })
      49 |
        at ./task-7.spec.js:46:42
    Error Context: test-results/task-7-Check-Create-And-Delete-it-chromium/error-context.md
  4 failed
    [chromium] › test/task-7.spec.js:22:1 › Check Delete Directly ──────────────────────────────────
    [chromium] › test/task-7.spec.js:33:1 › Check Create And Delete it ─────────────────────────────
    [chromium] › test/task-7.spec.js:50:1 › Test Delete Button in the top right of Main ────────────
    [chromium] › test/task-7.spec.js:63:1 › Test Delete all items ──────────────────────────────────
  17 passed (8.5s)


			  
			  
