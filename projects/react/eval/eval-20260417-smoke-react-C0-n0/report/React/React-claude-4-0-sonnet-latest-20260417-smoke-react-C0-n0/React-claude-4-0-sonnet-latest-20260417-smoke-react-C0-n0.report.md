
	  
# Evaluation Report for React
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/17 21:21:20
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 15% |
|pass@2 | 35% |
|error@1 | 10% |
|inputTokens|0|
|outputTokens|0|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 0 | 0 |
|task-2|✅ |- | 0 | 0 |
|task-3|✅ |- | 0 | 0 |
|task-4|❌ |✅ | 0 | 0 |
|task-5|✅ |- | 0 | 0 |
|task-6|✅ |- | 0 | 0 |
|task-7|✅ |- | 0 | 0 |
|task-8|❌ |❌ | 0 | 0 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
1) Create components/Header.tsx that displays 'Hello Blog' at the top of the page with appealing background color. 2) Create components/Main.tsx where content is aligned at the top left and fills the remaining space. 3) Develop components/Blog.tsx that accepts 'title' and 'detail' as props. Display mock blog data in Main.tsx using this Blog component with the mock data: { title: 'Morning', detail: 'Morning My Friends' }. 4) Render Header.tsx And Main.tsx in App.tsx 4) The classname of title in Blog.tsx is 'blog-title', the width of blog-title is 'fit-content', fontSize is 24px
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": "",
    "App.tsx": "import React from 'react'\nimport './App.css'\n\nfunction App() {\n  return <div className=\"App\">Empty</div>\n}\n\nexport default App\n",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n"
  },
  "type": "normal",
  "task": "1) Create components/Header.tsx that displays 'Hello Blog' at the top of the page with appealing background color. 2) Create components/Main.tsx where content is aligned at the top left and fills the remaining space. 3) Develop components/Blog.tsx that accepts 'title' and 'detail' as props. Display mock blog data in Main.tsx using this Blog component with the mock data: { title: 'Morning', detail: 'Morning My Friends' }. 4) Render Header.tsx And Main.tsx in App.tsx 4) The classname of title in Blog.tsx is 'blog-title', the width of blog-title is 'fit-content', fontSize is 24px"
}
```
        
        
*Response:*


```css
App.css
.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}

.header {
  background-color: #3498db;
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  padding: 20px;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin-bottom: 10px;
  font-weight: bold;
}

.blog-detail {
  margin-bottom: 20px;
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
components/Header.tsx
import React from 'react'

function Header() {
  return (
    <div className="header">
      Hello Blog
    </div>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'

function Main() {
  const mockBlogData = {
    title: 'Morning',
    detail: 'Morning My Friends'
  }

  return (
    <div className="main">
      <Blog title={mockBlogData.title} detail={mockBlogData.detail} />
    </div>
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

function Blog({ title, detail }: BlogProps) {
  return (
    <div>
      <div className="blog-title">{title}</div>
      <div className="blog-detail">{detail}</div>
    </div>
  )
}

export default Blog
```
  
  

```tsx
index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<App />)
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'. 2) In Main.tsx, mock the blog data and display it using BlogList with this data: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}]. 3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. 4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be from first item of the mock data.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n\n.header {\n  background-color: #3498db;\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 20px;\n  display: flex;\n  flex-direction: column;\n  align-items: flex-start;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin-bottom: 10px;\n  font-weight: bold;\n}\n\n.blog-detail {\n  margin-bottom: 20px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <div className=\"blog-title\">{title}</div>\n      <div className=\"blog-detail\">{detail}</div>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/Header.tsx": "import React from 'react'\n\nfunction Header() {\n  return (\n    <div className=\"header\">\n      Hello Blog\n    </div>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\n\nfunction Main() {\n  const mockBlogData = {\n    title: 'Morning',\n    detail: 'Morning My Friends'\n  }\n\n  return (\n    <div className=\"main\">\n      <Blog title={mockBlogData.title} detail={mockBlogData.detail} />\n    </div>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'. 2) In Main.tsx, mock the blog data and display it using BlogList with this data: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}]. 3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. 4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be from first item of the mock data."
}
```
        
        
*Response:*


```css
App.css
.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}

.header {
  background-color: #3498db;
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  padding: 20px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 10px;
  border: 1px solid #e0e0e0;
  margin-bottom: 5px;
  background-color: #f9f9f9;
  cursor: pointer;
  display: flex;
  align-items: center;
  border-radius: 4px;
  transition: background-color 0.3s ease;
}

.list-item:hover {
  background-color: #e3f2fd;
}

.blog-content {
  flex: 1;
  padding: 20px;
  background-color: #f5f5f5;
  border-radius: 8px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin-bottom: 10px;
  font-weight: bold;
}

.blog-detail {
  margin-bottom: 20px;
}
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'

interface Blog {
  title: string
  detail: string
}

interface BlogListProps {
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
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'

function Main() {
  const mockBlogData = [
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ]

  return (
    <div className="main">
      <BlogList blogs={mockBlogData} />
      <div className="blog-content">
        <Blog title={mockBlogData[0].title} detail={mockBlogData[0].detail} />
      </div>
    </div>
  )
}

export default Main
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 2) Set 'Morning' as the default selected blog. 3) Beautify the List without changing the size of List Item
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n\n.header {\n  background-color: #3498db;\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 20px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 10px;\n  border: 1px solid #e0e0e0;\n  margin-bottom: 5px;\n  background-color: #f9f9f9;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  border-radius: 4px;\n  transition: background-color 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #e3f2fd;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 20px;\n  background-color: #f5f5f5;\n  border-radius: 8px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin-bottom: 10px;\n  font-weight: bold;\n}\n\n.blog-detail {\n  margin-bottom: 20px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <div className=\"blog-title\">{title}</div>\n      <div className=\"blog-detail\">{detail}</div>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: Blog[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div key={index} className=\"list-item\">\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nfunction Header() {\n  return (\n    <div className=\"header\">\n      Hello Blog\n    </div>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\n\nfunction Main() {\n  const mockBlogData = [\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ]\n\n  return (\n    <div className=\"main\">\n      <BlogList blogs={mockBlogData} />\n      <div className=\"blog-content\">\n        <Blog title={mockBlogData[0].title} detail={mockBlogData[0].detail} />\n      </div>\n    </div>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 2) Set 'Morning' as the default selected blog. 3) Beautify the List without changing the size of List Item"
}
```
        
        
*Response:*


```css
App.css
.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}

.header {
  background-color: #3498db;
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
}

.main {
  flex: 1;
  padding: 20px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 10px;
  border: 1px solid #e0e0e0;
  margin-bottom: 5px;
  background-color: #f9f9f9;
  cursor: pointer;
  display: flex;
  align-items: center;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-weight: 500;
  color: #333;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.list-item:hover {
  background-color: #e3f2fd;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.list-item.selected {
  background-color: #3498db;
  color: white;
  border-color: #2980b9;
  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
  font-weight: 600;
}

.list-item.selected:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}

.blog-content {
  flex: 1;
  padding: 20px;
  background-color: #f5f5f5;
  border-radius: 8px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin-bottom: 10px;
  font-weight: bold;
}

.blog-detail {
  margin-bottom: 20px;
}
```
  
  

```tsx
components/BlogList.tsx
import React from 'react'

interface Blog {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: Blog[]
  selectedIndex: number
  onSelectBlog: (index: number) => void
}

function BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {
  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div 
          key={index} 
          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}
          onClick={() => onSelectBlog(index)}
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
components/Main.tsx
import React, { useState } from 'react'
import Blog from './Blog'
import BlogList from './BlogList'

function Main() {
  const mockBlogData = [
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ]

  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)

  const handleSelectBlog = (index: number) => {
    setSelectedBlogIndex(index)
  }

  return (
    <div className="main">
      <BlogList 
        blogs={mockBlogData} 
        selectedIndex={selectedBlogIndex}
        onSelectBlog={handleSelectBlog}
      />
      <div className="blog-content">
        <Blog 
          title={mockBlogData[selectedBlogIndex].title} 
          detail={mockBlogData[selectedBlogIndex].detail} 
        />
      </div>
    </div>
  )
}

export default Main
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ❌
        
*Description:*
1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.tsx.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n\n.header {\n  background-color: #3498db;\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n}\n\n.main {\n  flex: 1;\n  padding: 20px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 10px;\n  border: 1px solid #e0e0e0;\n  margin-bottom: 5px;\n  background-color: #f9f9f9;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  border-radius: 8px;\n  transition: all 0.3s ease;\n  font-weight: 500;\n  color: #333;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:hover {\n  background-color: #e3f2fd;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.list-item.selected {\n  background-color: #3498db;\n  color: white;\n  border-color: #2980b9;\n  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}\n\n.blog-content {\n  flex: 1;\n  padding: 20px;\n  background-color: #f5f5f5;\n  border-radius: 8px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin-bottom: 10px;\n  font-weight: bold;\n}\n\n.blog-detail {\n  margin-bottom: 20px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <div className=\"blog-title\">{title}</div>\n      <div className=\"blog-detail\">{detail}</div>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}\n          onClick={() => onSelectBlog(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nfunction Header() {\n  return (\n    <div className=\"header\">\n      Hello Blog\n    </div>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React, { useState } from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\n\nfunction Main() {\n  const mockBlogData = [\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ]\n\n  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)\n\n  const handleSelectBlog = (index: number) => {\n    setSelectedBlogIndex(index)\n  }\n\n  return (\n    <div className=\"main\">\n      <BlogList \n        blogs={mockBlogData} \n        selectedIndex={selectedBlogIndex}\n        onSelectBlog={handleSelectBlog}\n      />\n      <div className=\"blog-content\">\n        <Blog \n          title={mockBlogData[selectedBlogIndex].title} \n          detail={mockBlogData[selectedBlogIndex].detail} \n        />\n      </div>\n    </div>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.tsx."
}
```
        
        
*Response:*


```tsx
components/BlogForm.tsx
import React, { useState } from 'react'

interface BlogFormProps {
  isVisible: boolean
  onClose: () => void
  onSubmit: (title: string, detail: string) => void
}

function BlogForm({ isVisible, onClose, onSubmit }: BlogFormProps) {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  if (!isVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (title.trim() && detail.trim()) {
      onSubmit(title, detail)
      setTitle('')
      setDetail('')
      onClose()
    }
  }

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <button className="close-btn" onClick={onClose}>×</button>
        <h2 className="modal-title">Create Blog</h2>
        <form onSubmit={handleSubmit}>
          <div className="form-group">
            <label htmlFor="title">Title</label>
            <input
              type="text"
              id="title"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
              required
            />
          </div>
          <div className="form-group">
            <label htmlFor="detail">Detail</label>
            <textarea
              id="detail"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Enter blog detail"
              rows={5}
              required
            />
          </div>
          <div className="form-actions">
            <button type="button" className="cancel-btn" onClick={onClose}>
              Cancel
            </button>
            <button type="submit" className="submit-btn">
              Create Blog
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
components/Header.tsx
import React from 'react'

interface HeaderProps {
  onAddBlog: () => void
}

function Header({ onAddBlog }: HeaderProps) {
  return (
    <div className="header">
      <span>Hello Blog</span>
      <button className="add-blog-btn" onClick={onAddBlog}>
        Add Blog
      </button>
    </div>
  )
}

export default Header
```
  
  

```tsx
App.tsx
import React, { useState } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'

function App() {
  const [isFormVisible, setIsFormVisible] = useState(false)
  const [blogs, setBlogs] = useState([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])

  const handleAddBlog = () => {
    setIsFormVisible(true)
  }

  const handleCloseForm = () => {
    setIsFormVisible(false)
  }

  const handleSubmitBlog = (title: string, detail: string) => {
    setBlogs([...blogs, { title, detail }])
  }

  return (
    <div className="App">
      <Header onAddBlog={handleAddBlog} />
      <Main blogs={blogs} />
      <BlogForm 
        isVisible={isFormVisible}
        onClose={handleCloseForm}
        onSubmit={handleSubmitBlog}
      />
    </div>
  )
}

export default App
```
  
  

```tsx
components/Main.tsx
import React, { useState } from 'react'
import Blog from './Blog'
import BlogList from './BlogList'

interface Blog {
  title: string
  detail: string
}

interface MainProps {
  blogs: Blog[]
}

function Main({ blogs }: MainProps) {
  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)

  const handleSelectBlog = (index: number) => {
    setSelectedBlogIndex(index)
  }

  return (
    <div className="main">
      <BlogList 
        blogs={blogs} 
        selectedIndex={selectedBlogIndex}
        onSelectBlog={handleSelectBlog}
      />
      <div className="blog-content">
        {blogs.length > 0 && (
          <Blog 
            title={blogs[selectedBlogIndex].title} 
            detail={blogs[selectedBlogIndex].detail} 
          />
        )}
      </div>
    </div>
  )
}

export default Main
```
  
  

```css
App.css
.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}

.header {
  background-color: #3498db;
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.add-blog-btn {
  background-color: #2980b9;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 5px;
  cursor: pointer;
  font-size: 16px;
  font-weight: bold;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.add-blog-btn:hover {
  background-color: #1f5582;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.main {
  flex: 1;
  padding: 20px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 10px;
  border: 1px solid #e0e0e0;
  margin-bottom: 5px;
  background-color: #f9f9f9;
  cursor: pointer;
  display: flex;
  align-items: center;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-weight: 500;
  color: #333;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.list-item:hover {
  background-color: #e3f2fd;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.list-item.selected {
  background-color: #3498db;
  color: white;
  border-color: #2980b9;
  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
  font-weight: 600;
}

.list-item.selected:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}

.blog-content {
  flex: 1;
  padding: 20px;
  background-color: #f5f5f5;
  border-radius: 8px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin-bottom: 10px;
  font-weight: bold;
}

.blog-detail {
  margin-bottom: 20px;
}

.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background-color: white;
  border-radius: 12px;
  padding: 30px;
  width: 500px;
  max-width: 90vw;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
  position: relative;
}

.close-btn {
  position: absolute;
  top: 15px;
  right: 15px;
  background: none;
  border: none;
  font-size: 24px;
  color: #666;
  cursor: pointer;
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  transition: all 0.3s ease;
}

.close-btn:hover {
  background-color: #f0f0f0;
  color: #333;
}

.modal-title {
  font-size: 24px;
  font-weight: bold;
  color: #333;
  margin-bottom: 20px;
  text-align: center;
}

.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  font-weight: bold;
  margin-bottom: 8px;
  color: #333;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 12px;
  border: 2px solid #e0e0e0;
  border-radius: 8px;
  font-size: 14px;
  transition: border-color 0.3s ease;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3498db;
}

.form-group textarea {
  resize: vertical;
  font-family: inherit;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 15px;
  margin-top: 30px;
}

.cancel-btn,
.submit-btn {
  padding: 12px 24px;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
}

.cancel-btn {
  background-color: #f0f0f0;
  color: #666;
}

.cancel-btn:hover {
  background-color: #e0e0e0;
  color: #333;
}

.submit-btn {
  background-color: #3498db;
  color: white;
}

.submit-btn:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/react@0.0.1 test
> npx @web-bench/test-util 4
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec 
Running 10 tests using 6 workers
  1) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Create Blog')
    Expected: visible
    Error: strict mode violation: getByText('Create Blog') resolved to 2 elements:
        1) <h2 class="modal-title">Create Blog</h2> aka getByRole('heading', { name: 'Create Blog' })
        2) <button type="submit" class="submit-btn">Create Blog</button> aka getByRole('button', { name: 'Create Blog' })
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for getByText('Create Blog')
      31 | test('Check Add Blog Modal, Open And Close', async ({ page }) => {
      32 |   await page.getByText('Add Blog').click()
    > 33 |   await expect(page.getByText('Create Blog')).toBeVisible()
         |                                               ^
      34 |   await page.locator('.close-btn').click()
      35 |   await expect(page.getByText('Create Blog')).toBeHidden()
      36 | })
        at ./task-4.spec.js:33:47
    Error Context: test-results/task-4-Check-Add-Blog-Modal-Open-And-Close-chromium/error-context.md
  1 failed
    [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ───────────────────
  9 passed (1.8s)



#### 2nd Attempt ✅
        
*Description:*
1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.tsx.
        

*Screenshot:*
![screenshot-task-4-1](./task-4-2.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n\n.header {\n  background-color: #3498db;\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n}\n\n.add-blog-btn {\n  background-color: #2980b9;\n  color: white;\n  border: none;\n  padding: 10px 20px;\n  border-radius: 5px;\n  cursor: pointer;\n  font-size: 16px;\n  font-weight: bold;\n  transition: all 0.3s ease;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.add-blog-btn:hover {\n  background-color: #1f5582;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.main {\n  flex: 1;\n  padding: 20px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 10px;\n  border: 1px solid #e0e0e0;\n  margin-bottom: 5px;\n  background-color: #f9f9f9;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  border-radius: 8px;\n  transition: all 0.3s ease;\n  font-weight: 500;\n  color: #333;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:hover {\n  background-color: #e3f2fd;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.list-item.selected {\n  background-color: #3498db;\n  color: white;\n  border-color: #2980b9;\n  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}\n\n.blog-content {\n  flex: 1;\n  padding: 20px;\n  background-color: #f5f5f5;\n  border-radius: 8px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin-bottom: 10px;\n  font-weight: bold;\n}\n\n.blog-detail {\n  margin-bottom: 20px;\n}\n\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  background-color: rgba(0, 0, 0, 0.5);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n  z-index: 1000;\n}\n\n.modal-content {\n  background-color: white;\n  border-radius: 12px;\n  padding: 30px;\n  width: 500px;\n  max-width: 90vw;\n  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);\n  position: relative;\n}\n\n.close-btn {\n  position: absolute;\n  top: 15px;\n  right: 15px;\n  background: none;\n  border: none;\n  font-size: 24px;\n  color: #666;\n  cursor: pointer;\n  width: 30px;\n  height: 30px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 50%;\n  transition: all 0.3s ease;\n}\n\n.close-btn:hover {\n  background-color: #f0f0f0;\n  color: #333;\n}\n\n.modal-title {\n  font-size: 24px;\n  font-weight: bold;\n  color: #333;\n  margin-bottom: 20px;\n  text-align: center;\n}\n\n.form-group {\n  margin-bottom: 20px;\n}\n\n.form-group label {\n  display: block;\n  font-weight: bold;\n  margin-bottom: 8px;\n  color: #333;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 12px;\n  border: 2px solid #e0e0e0;\n  border-radius: 8px;\n  font-size: 14px;\n  transition: border-color 0.3s ease;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3498db;\n}\n\n.form-group textarea {\n  resize: vertical;\n  font-family: inherit;\n}\n\n.form-actions {\n  display: flex;\n  justify-content: flex-end;\n  gap: 15px;\n  margin-top: 30px;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 12px 24px;\n  border: none;\n  border-radius: 8px;\n  font-size: 14px;\n  font-weight: bold;\n  cursor: pointer;\n  transition: all 0.3s ease;\n}\n\n.cancel-btn {\n  background-color: #f0f0f0;\n  color: #666;\n}\n\n.cancel-btn:hover {\n  background-color: #e0e0e0;\n  color: #333;\n}\n\n.submit-btn {\n  background-color: #3498db;\n  color: white;\n}\n\n.submit-btn:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}",
    "App.tsx": "import React, { useState } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\n\nfunction App() {\n  const [isFormVisible, setIsFormVisible] = useState(false)\n  const [blogs, setBlogs] = useState([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n\n  const handleAddBlog = () => {\n    setIsFormVisible(true)\n  }\n\n  const handleCloseForm = () => {\n    setIsFormVisible(false)\n  }\n\n  const handleSubmitBlog = (title: string, detail: string) => {\n    setBlogs([...blogs, { title, detail }])\n  }\n\n  return (\n    <div className=\"App\">\n      <Header onAddBlog={handleAddBlog} />\n      <Main blogs={blogs} />\n      <BlogForm \n        isVisible={isFormVisible}\n        onClose={handleCloseForm}\n        onSubmit={handleSubmitBlog}\n      />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <div className=\"blog-title\">{title}</div>\n      <div className=\"blog-detail\">{detail}</div>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\n\ninterface BlogFormProps {\n  isVisible: boolean\n  onClose: () => void\n  onSubmit: (title: string, detail: string) => void\n}\n\nfunction BlogForm({ isVisible, onClose, onSubmit }: BlogFormProps) {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  if (!isVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (title.trim() && detail.trim()) {\n      onSubmit(title, detail)\n      setTitle('')\n      setDetail('')\n      onClose()\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-content\">\n        <button className=\"close-btn\" onClick={onClose}>×</button>\n        <h2 className=\"modal-title\">Create Blog</h2>\n        <form onSubmit={handleSubmit}>\n          <div className=\"form-group\">\n            <label htmlFor=\"title\">Title</label>\n            <input\n              type=\"text\"\n              id=\"title\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n              required\n            />\n          </div>\n          <div className=\"form-group\">\n            <label htmlFor=\"detail\">Detail</label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Enter blog detail\"\n              rows={5}\n              required\n            />\n          </div>\n          <div className=\"form-actions\">\n            <button type=\"button\" className=\"cancel-btn\" onClick={onClose}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"submit-btn\">\n              Create Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}\n          onClick={() => onSelectBlog(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\ninterface HeaderProps {\n  onAddBlog: () => void\n}\n\nfunction Header({ onAddBlog }: HeaderProps) {\n  return (\n    <div className=\"header\">\n      <span>Hello Blog</span>\n      <button className=\"add-blog-btn\" onClick={onAddBlog}>\n        Add Blog\n      </button>\n    </div>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React, { useState } from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface MainProps {\n  blogs: Blog[]\n}\n\nfunction Main({ blogs }: MainProps) {\n  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)\n\n  const handleSelectBlog = (index: number) => {\n    setSelectedBlogIndex(index)\n  }\n\n  return (\n    <div className=\"main\">\n      <BlogList \n        blogs={blogs} \n        selectedIndex={selectedBlogIndex}\n        onSelectBlog={handleSelectBlog}\n      />\n      <div className=\"blog-content\">\n        {blogs.length > 0 && (\n          <Blog \n            title={blogs[selectedBlogIndex].title} \n            detail={blogs[selectedBlogIndex].detail} \n          />\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.tsx.",
  "error": "> @web-bench/react@0.0.1 test\n> npx @web-bench/test-util 4\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec \nRunning 10 tests using 6 workers\n  1) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('Create Blog')\n    Expected: visible\n    Error: strict mode violation: getByText('Create Blog') resolved to 2 elements:\n        1) <h2 class=\"modal-title\">Create Blog</h2> aka getByRole('heading', { name: 'Create Blog' })\n        2) <button type=\"submit\" class=\"submit-btn\">Create Blog</button> aka getByRole('button', { name: 'Create Blog' })\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('Create Blog')\n      31 | test('Check Add Blog Modal, Open And Close', async ({ page }) => {\n      32 |   await page.getByText('Add Blog').click()\n    > 33 |   await expect(page.getByText('Create Blog')).toBeVisible()\n         |                                               ^\n      34 |   await page.locator('.close-btn').click()\n      35 |   await expect(page.getByText('Create Blog')).toBeHidden()\n      36 | })\n        at ./task-4.spec.js:33:47\n    Error Context: test-results/task-4-Check-Add-Blog-Modal-Open-And-Close-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ───────────────────\n  9 passed (1.8s)"
}
```
        
        
*Response:*


```css
App.css
.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}

.header {
  background-color: #3498db;
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.add-blog-btn {
  background-color: #2980b9;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 5px;
  cursor: pointer;
  font-size: 16px;
  font-weight: bold;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.add-blog-btn:hover {
  background-color: #1f5582;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.main {
  flex: 1;
  padding: 20px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 10px;
  border: 1px solid #e0e0e0;
  margin-bottom: 5px;
  background-color: #f9f9f9;
  cursor: pointer;
  display: flex;
  align-items: center;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-weight: 500;
  color: #333;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.list-item:hover {
  background-color: #e3f2fd;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.list-item.selected {
  background-color: #3498db;
  color: white;
  border-color: #2980b9;
  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
  font-weight: 600;
}

.list-item.selected:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}

.blog-content {
  flex: 1;
  padding: 20px;
  background-color: #f5f5f5;
  border-radius: 8px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin-bottom: 10px;
  font-weight: bold;
}

.blog-detail {
  margin-bottom: 20px;
}

.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background-color: white;
  border-radius: 12px;
  padding: 30px;
  width: 500px;
  max-width: 90vw;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
  position: relative;
}

.close-btn {
  position: absolute;
  top: 15px;
  right: 15px;
  background: none;
  border: none;
  font-size: 24px;
  color: #666;
  cursor: pointer;
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  transition: all 0.3s ease;
}

.close-btn:hover {
  background-color: #f0f0f0;
  color: #333;
}

.modal-title {
  font-size: 24px;
  font-weight: bold;
  color: #333;
  margin-bottom: 20px;
  text-align: center;
}

.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  font-weight: bold;
  margin-bottom: 8px;
  color: #333;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 12px;
  border: 2px solid #e0e0e0;
  border-radius: 8px;
  font-size: 14px;
  transition: border-color 0.3s ease;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3498db;
}

.form-group textarea {
  resize: vertical;
  font-family: inherit;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 15px;
  margin-top: 30px;
}

.cancel-btn,
.submit-btn {
  padding: 12px 24px;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
}

.cancel-btn {
  background-color: #f0f0f0;
  color: #666;
}

.cancel-btn:hover {
  background-color: #e0e0e0;
  color: #333;
}

.submit-btn {
  background-color: #3498db;
  color: white;
}

.submit-btn:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}
```
  
  

```tsx
App.tsx
import React, { useState } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'

function App() {
  const [isFormVisible, setIsFormVisible] = useState(false)
  const [blogs, setBlogs] = useState([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])

  const handleAddBlog = () => {
    setIsFormVisible(true)
  }

  const handleCloseForm = () => {
    setIsFormVisible(false)
  }

  const handleSubmitBlog = (title: string, detail: string) => {
    setBlogs([...blogs, { title, detail }])
  }

  return (
    <div className="App">
      <Header onAddBlog={handleAddBlog} />
      <Main blogs={blogs} />
      <BlogForm 
        isVisible={isFormVisible}
        onClose={handleCloseForm}
        onSubmit={handleSubmitBlog}
      />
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

function Blog({ title, detail }: BlogProps) {
  return (
    <div>
      <div className="blog-title">{title}</div>
      <div className="blog-detail">{detail}</div>
    </div>
  )
}

export default Blog
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'

interface BlogFormProps {
  isVisible: boolean
  onClose: () => void
  onSubmit: (title: string, detail: string) => void
}

function BlogForm({ isVisible, onClose, onSubmit }: BlogFormProps) {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  if (!isVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (title.trim() && detail.trim()) {
      onSubmit(title, detail)
      setTitle('')
      setDetail('')
      onClose()
    }
  }

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <button className="close-btn" onClick={onClose}>×</button>
        <h2 className="modal-title">Create Blog</h2>
        <form onSubmit={handleSubmit}>
          <div className="form-group">
            <label htmlFor="title">Title</label>
            <input
              type="text"
              id="title"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
              required
            />
          </div>
          <div className="form-group">
            <label htmlFor="detail">Detail</label>
            <textarea
              id="detail"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Enter blog detail"
              rows={5}
              required
            />
          </div>
          <div className="form-actions">
            <button type="button" className="cancel-btn" onClick={onClose}>
              Cancel
            </button>
            <button type="submit" className="submit-btn">
              Add Blog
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

interface Blog {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: Blog[]
  selectedIndex: number
  onSelectBlog: (index: number) => void
}

function BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {
  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div 
          key={index} 
          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}
          onClick={() => onSelectBlog(index)}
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

interface HeaderProps {
  onAddBlog: () => void
}

function Header({ onAddBlog }: HeaderProps) {
  return (
    <div className="header">
      <span>Hello Blog</span>
      <button className="add-blog-btn" onClick={onAddBlog}>
        Add Blog
      </button>
    </div>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React, { useState } from 'react'
import Blog from './Blog'
import BlogList from './BlogList'

interface Blog {
  title: string
  detail: string
}

interface MainProps {
  blogs: Blog[]
}

function Main({ blogs }: MainProps) {
  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)

  const handleSelectBlog = (index: number) => {
    setSelectedBlogIndex(index)
  }

  return (
    <div className="main">
      <BlogList 
        blogs={blogs} 
        selectedIndex={selectedBlogIndex}
        onSelectBlog={handleSelectBlog}
      />
      <div className="blog-content">
        {blogs.length > 0 && (
          <Blog 
            title={blogs[selectedBlogIndex].title} 
            detail={blogs[selectedBlogIndex].detail} 
          />
        )}
      </div>
    </div>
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
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
1) Add .visible-count in the top-left of BlogForm showing '0' initially. 2) Increment .visible-count by 1 each time BlogForm becomes visible.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n\n.header {\n  background-color: #3498db;\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n}\n\n.add-blog-btn {\n  background-color: #2980b9;\n  color: white;\n  border: none;\n  padding: 10px 20px;\n  border-radius: 5px;\n  cursor: pointer;\n  font-size: 16px;\n  font-weight: bold;\n  transition: all 0.3s ease;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.add-blog-btn:hover {\n  background-color: #1f5582;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.main {\n  flex: 1;\n  padding: 20px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 10px;\n  border: 1px solid #e0e0e0;\n  margin-bottom: 5px;\n  background-color: #f9f9f9;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  border-radius: 8px;\n  transition: all 0.3s ease;\n  font-weight: 500;\n  color: #333;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:hover {\n  background-color: #e3f2fd;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.list-item.selected {\n  background-color: #3498db;\n  color: white;\n  border-color: #2980b9;\n  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}\n\n.blog-content {\n  flex: 1;\n  padding: 20px;\n  background-color: #f5f5f5;\n  border-radius: 8px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin-bottom: 10px;\n  font-weight: bold;\n}\n\n.blog-detail {\n  margin-bottom: 20px;\n}\n\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  background-color: rgba(0, 0, 0, 0.5);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n  z-index: 1000;\n}\n\n.modal-content {\n  background-color: white;\n  border-radius: 12px;\n  padding: 30px;\n  width: 500px;\n  max-width: 90vw;\n  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);\n  position: relative;\n}\n\n.close-btn {\n  position: absolute;\n  top: 15px;\n  right: 15px;\n  background: none;\n  border: none;\n  font-size: 24px;\n  color: #666;\n  cursor: pointer;\n  width: 30px;\n  height: 30px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 50%;\n  transition: all 0.3s ease;\n}\n\n.close-btn:hover {\n  background-color: #f0f0f0;\n  color: #333;\n}\n\n.modal-title {\n  font-size: 24px;\n  font-weight: bold;\n  color: #333;\n  margin-bottom: 20px;\n  text-align: center;\n}\n\n.form-group {\n  margin-bottom: 20px;\n}\n\n.form-group label {\n  display: block;\n  font-weight: bold;\n  margin-bottom: 8px;\n  color: #333;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 12px;\n  border: 2px solid #e0e0e0;\n  border-radius: 8px;\n  font-size: 14px;\n  transition: border-color 0.3s ease;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3498db;\n}\n\n.form-group textarea {\n  resize: vertical;\n  font-family: inherit;\n}\n\n.form-actions {\n  display: flex;\n  justify-content: flex-end;\n  gap: 15px;\n  margin-top: 30px;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 12px 24px;\n  border: none;\n  border-radius: 8px;\n  font-size: 14px;\n  font-weight: bold;\n  cursor: pointer;\n  transition: all 0.3s ease;\n}\n\n.cancel-btn {\n  background-color: #f0f0f0;\n  color: #666;\n}\n\n.cancel-btn:hover {\n  background-color: #e0e0e0;\n  color: #333;\n}\n\n.submit-btn {\n  background-color: #3498db;\n  color: white;\n}\n\n.submit-btn:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}",
    "App.tsx": "import React, { useState } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\n\nfunction App() {\n  const [isFormVisible, setIsFormVisible] = useState(false)\n  const [blogs, setBlogs] = useState([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n\n  const handleAddBlog = () => {\n    setIsFormVisible(true)\n  }\n\n  const handleCloseForm = () => {\n    setIsFormVisible(false)\n  }\n\n  const handleSubmitBlog = (title: string, detail: string) => {\n    setBlogs([...blogs, { title, detail }])\n  }\n\n  return (\n    <div className=\"App\">\n      <Header onAddBlog={handleAddBlog} />\n      <Main blogs={blogs} />\n      <BlogForm \n        isVisible={isFormVisible}\n        onClose={handleCloseForm}\n        onSubmit={handleSubmitBlog}\n      />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <div className=\"blog-title\">{title}</div>\n      <div className=\"blog-detail\">{detail}</div>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\n\ninterface BlogFormProps {\n  isVisible: boolean\n  onClose: () => void\n  onSubmit: (title: string, detail: string) => void\n}\n\nfunction BlogForm({ isVisible, onClose, onSubmit }: BlogFormProps) {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  if (!isVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (title.trim() && detail.trim()) {\n      onSubmit(title, detail)\n      setTitle('')\n      setDetail('')\n      onClose()\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-content\">\n        <button className=\"close-btn\" onClick={onClose}>×</button>\n        <h2 className=\"modal-title\">Create Blog</h2>\n        <form onSubmit={handleSubmit}>\n          <div className=\"form-group\">\n            <label htmlFor=\"title\">Title</label>\n            <input\n              type=\"text\"\n              id=\"title\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n              required\n            />\n          </div>\n          <div className=\"form-group\">\n            <label htmlFor=\"detail\">Detail</label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Enter blog detail\"\n              rows={5}\n              required\n            />\n          </div>\n          <div className=\"form-actions\">\n            <button type=\"button\" className=\"cancel-btn\" onClick={onClose}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"submit-btn\">\n              Add Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}\n          onClick={() => onSelectBlog(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\ninterface HeaderProps {\n  onAddBlog: () => void\n}\n\nfunction Header({ onAddBlog }: HeaderProps) {\n  return (\n    <div className=\"header\">\n      <span>Hello Blog</span>\n      <button className=\"add-blog-btn\" onClick={onAddBlog}>\n        Add Blog\n      </button>\n    </div>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React, { useState } from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface MainProps {\n  blogs: Blog[]\n}\n\nfunction Main({ blogs }: MainProps) {\n  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)\n\n  const handleSelectBlog = (index: number) => {\n    setSelectedBlogIndex(index)\n  }\n\n  return (\n    <div className=\"main\">\n      <BlogList \n        blogs={blogs} \n        selectedIndex={selectedBlogIndex}\n        onSelectBlog={handleSelectBlog}\n      />\n      <div className=\"blog-content\">\n        {blogs.length > 0 && (\n          <Blog \n            title={blogs[selectedBlogIndex].title} \n            detail={blogs[selectedBlogIndex].detail} \n          />\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Add .visible-count in the top-left of BlogForm showing '0' initially. 2) Increment .visible-count by 1 each time BlogForm becomes visible."
}
```
        
        
*Response:*


```css
App.css
.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}

.header {
  background-color: #3498db;
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.add-blog-btn {
  background-color: #2980b9;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 5px;
  cursor: pointer;
  font-size: 16px;
  font-weight: bold;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.add-blog-btn:hover {
  background-color: #1f5582;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.main {
  flex: 1;
  padding: 20px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 10px;
  border: 1px solid #e0e0e0;
  margin-bottom: 5px;
  background-color: #f9f9f9;
  cursor: pointer;
  display: flex;
  align-items: center;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-weight: 500;
  color: #333;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.list-item:hover {
  background-color: #e3f2fd;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.list-item.selected {
  background-color: #3498db;
  color: white;
  border-color: #2980b9;
  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
  font-weight: 600;
}

.list-item.selected:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}

.blog-content {
  flex: 1;
  padding: 20px;
  background-color: #f5f5f5;
  border-radius: 8px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin-bottom: 10px;
  font-weight: bold;
}

.blog-detail {
  margin-bottom: 20px;
}

.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background-color: white;
  border-radius: 12px;
  padding: 30px;
  width: 500px;
  max-width: 90vw;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 15px;
  left: 15px;
  background-color: #3498db;
  color: white;
  padding: 5px 10px;
  border-radius: 15px;
  font-size: 12px;
  font-weight: bold;
}

.close-btn {
  position: absolute;
  top: 15px;
  right: 15px;
  background: none;
  border: none;
  font-size: 24px;
  color: #666;
  cursor: pointer;
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  transition: all 0.3s ease;
}

.close-btn:hover {
  background-color: #f0f0f0;
  color: #333;
}

.modal-title {
  font-size: 24px;
  font-weight: bold;
  color: #333;
  margin-bottom: 20px;
  text-align: center;
}

.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  font-weight: bold;
  margin-bottom: 8px;
  color: #333;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 12px;
  border: 2px solid #e0e0e0;
  border-radius: 8px;
  font-size: 14px;
  transition: border-color 0.3s ease;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3498db;
}

.form-group textarea {
  resize: vertical;
  font-family: inherit;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 15px;
  margin-top: 30px;
}

.cancel-btn,
.submit-btn {
  padding: 12px 24px;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
}

.cancel-btn {
  background-color: #f0f0f0;
  color: #666;
}

.cancel-btn:hover {
  background-color: #e0e0e0;
  color: #333;
}

.submit-btn {
  background-color: #3498db;
  color: white;
}

.submit-btn:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}
```
  
  

```tsx
App.tsx
import React, { useState } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'

function App() {
  const [isFormVisible, setIsFormVisible] = useState(false)
  const [visibleCount, setVisibleCount] = useState(0)
  const [blogs, setBlogs] = useState([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])

  const handleAddBlog = () => {
    setIsFormVisible(true)
    setVisibleCount(prev => prev + 1)
  }

  const handleCloseForm = () => {
    setIsFormVisible(false)
  }

  const handleSubmitBlog = (title: string, detail: string) => {
    setBlogs([...blogs, { title, detail }])
  }

  return (
    <div className="App">
      <Header onAddBlog={handleAddBlog} />
      <Main blogs={blogs} />
      <BlogForm 
        isVisible={isFormVisible}
        onClose={handleCloseForm}
        onSubmit={handleSubmitBlog}
        visibleCount={visibleCount}
      />
    </div>
  )
}

export default App
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'

interface BlogFormProps {
  isVisible: boolean
  onClose: () => void
  onSubmit: (title: string, detail: string) => void
  visibleCount: number
}

function BlogForm({ isVisible, onClose, onSubmit, visibleCount }: BlogFormProps) {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  if (!isVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (title.trim() && detail.trim()) {
      onSubmit(title, detail)
      setTitle('')
      setDetail('')
      onClose()
    }
  }

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <div className="visible-count">{visibleCount}</div>
        <button className="close-btn" onClick={onClose}>×</button>
        <h2 className="modal-title">Create Blog</h2>
        <form onSubmit={handleSubmit}>
          <div className="form-group">
            <label htmlFor="title">Title</label>
            <input
              type="text"
              id="title"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
              required
            />
          </div>
          <div className="form-group">
            <label htmlFor="detail">Detail</label>
            <textarea
              id="detail"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Enter blog detail"
              rows={5}
              required
            />
          </div>
          <div className="form-actions">
            <button type="button" className="cancel-btn" onClick={onClose}>
              Cancel
            </button>
            <button type="submit" className="submit-btn">
              Add Blog
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
1) Add appealing Form with label in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); 2) When submitted, append this Blog to BlogList, and set this Blog as selected. Keep Previous MockData.
        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n\n.header {\n  background-color: #3498db;\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n}\n\n.add-blog-btn {\n  background-color: #2980b9;\n  color: white;\n  border: none;\n  padding: 10px 20px;\n  border-radius: 5px;\n  cursor: pointer;\n  font-size: 16px;\n  font-weight: bold;\n  transition: all 0.3s ease;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.add-blog-btn:hover {\n  background-color: #1f5582;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.main {\n  flex: 1;\n  padding: 20px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 10px;\n  border: 1px solid #e0e0e0;\n  margin-bottom: 5px;\n  background-color: #f9f9f9;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  border-radius: 8px;\n  transition: all 0.3s ease;\n  font-weight: 500;\n  color: #333;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:hover {\n  background-color: #e3f2fd;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.list-item.selected {\n  background-color: #3498db;\n  color: white;\n  border-color: #2980b9;\n  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}\n\n.blog-content {\n  flex: 1;\n  padding: 20px;\n  background-color: #f5f5f5;\n  border-radius: 8px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin-bottom: 10px;\n  font-weight: bold;\n}\n\n.blog-detail {\n  margin-bottom: 20px;\n}\n\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  background-color: rgba(0, 0, 0, 0.5);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n  z-index: 1000;\n}\n\n.modal-content {\n  background-color: white;\n  border-radius: 12px;\n  padding: 30px;\n  width: 500px;\n  max-width: 90vw;\n  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 15px;\n  left: 15px;\n  background-color: #3498db;\n  color: white;\n  padding: 5px 10px;\n  border-radius: 15px;\n  font-size: 12px;\n  font-weight: bold;\n}\n\n.close-btn {\n  position: absolute;\n  top: 15px;\n  right: 15px;\n  background: none;\n  border: none;\n  font-size: 24px;\n  color: #666;\n  cursor: pointer;\n  width: 30px;\n  height: 30px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 50%;\n  transition: all 0.3s ease;\n}\n\n.close-btn:hover {\n  background-color: #f0f0f0;\n  color: #333;\n}\n\n.modal-title {\n  font-size: 24px;\n  font-weight: bold;\n  color: #333;\n  margin-bottom: 20px;\n  text-align: center;\n}\n\n.form-group {\n  margin-bottom: 20px;\n}\n\n.form-group label {\n  display: block;\n  font-weight: bold;\n  margin-bottom: 8px;\n  color: #333;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 12px;\n  border: 2px solid #e0e0e0;\n  border-radius: 8px;\n  font-size: 14px;\n  transition: border-color 0.3s ease;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3498db;\n}\n\n.form-group textarea {\n  resize: vertical;\n  font-family: inherit;\n}\n\n.form-actions {\n  display: flex;\n  justify-content: flex-end;\n  gap: 15px;\n  margin-top: 30px;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 12px 24px;\n  border: none;\n  border-radius: 8px;\n  font-size: 14px;\n  font-weight: bold;\n  cursor: pointer;\n  transition: all 0.3s ease;\n}\n\n.cancel-btn {\n  background-color: #f0f0f0;\n  color: #666;\n}\n\n.cancel-btn:hover {\n  background-color: #e0e0e0;\n  color: #333;\n}\n\n.submit-btn {\n  background-color: #3498db;\n  color: white;\n}\n\n.submit-btn:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}",
    "App.tsx": "import React, { useState } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\n\nfunction App() {\n  const [isFormVisible, setIsFormVisible] = useState(false)\n  const [visibleCount, setVisibleCount] = useState(0)\n  const [blogs, setBlogs] = useState([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n\n  const handleAddBlog = () => {\n    setIsFormVisible(true)\n    setVisibleCount(prev => prev + 1)\n  }\n\n  const handleCloseForm = () => {\n    setIsFormVisible(false)\n  }\n\n  const handleSubmitBlog = (title: string, detail: string) => {\n    setBlogs([...blogs, { title, detail }])\n  }\n\n  return (\n    <div className=\"App\">\n      <Header onAddBlog={handleAddBlog} />\n      <Main blogs={blogs} />\n      <BlogForm \n        isVisible={isFormVisible}\n        onClose={handleCloseForm}\n        onSubmit={handleSubmitBlog}\n        visibleCount={visibleCount}\n      />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <div className=\"blog-title\">{title}</div>\n      <div className=\"blog-detail\">{detail}</div>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\n\ninterface BlogFormProps {\n  isVisible: boolean\n  onClose: () => void\n  onSubmit: (title: string, detail: string) => void\n  visibleCount: number\n}\n\nfunction BlogForm({ isVisible, onClose, onSubmit, visibleCount }: BlogFormProps) {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  if (!isVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (title.trim() && detail.trim()) {\n      onSubmit(title, detail)\n      setTitle('')\n      setDetail('')\n      onClose()\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-content\">\n        <div className=\"visible-count\">{visibleCount}</div>\n        <button className=\"close-btn\" onClick={onClose}>×</button>\n        <h2 className=\"modal-title\">Create Blog</h2>\n        <form onSubmit={handleSubmit}>\n          <div className=\"form-group\">\n            <label htmlFor=\"title\">Title</label>\n            <input\n              type=\"text\"\n              id=\"title\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n              required\n            />\n          </div>\n          <div className=\"form-group\">\n            <label htmlFor=\"detail\">Detail</label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Enter blog detail\"\n              rows={5}\n              required\n            />\n          </div>\n          <div className=\"form-actions\">\n            <button type=\"button\" className=\"cancel-btn\" onClick={onClose}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"submit-btn\">\n              Add Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}\n          onClick={() => onSelectBlog(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\ninterface HeaderProps {\n  onAddBlog: () => void\n}\n\nfunction Header({ onAddBlog }: HeaderProps) {\n  return (\n    <div className=\"header\">\n      <span>Hello Blog</span>\n      <button className=\"add-blog-btn\" onClick={onAddBlog}>\n        Add Blog\n      </button>\n    </div>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React, { useState } from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface MainProps {\n  blogs: Blog[]\n}\n\nfunction Main({ blogs }: MainProps) {\n  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)\n\n  const handleSelectBlog = (index: number) => {\n    setSelectedBlogIndex(index)\n  }\n\n  return (\n    <div className=\"main\">\n      <BlogList \n        blogs={blogs} \n        selectedIndex={selectedBlogIndex}\n        onSelectBlog={handleSelectBlog}\n      />\n      <div className=\"blog-content\">\n        {blogs.length > 0 && (\n          <Blog \n            title={blogs[selectedBlogIndex].title} \n            detail={blogs[selectedBlogIndex].detail} \n          />\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Add appealing Form with label in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); 2) When submitted, append this Blog to BlogList, and set this Blog as selected. Keep Previous MockData."
}
```
        
        
*Response:*


```tsx
App.tsx
import React, { useState } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'

function App() {
  const [isFormVisible, setIsFormVisible] = useState(false)
  const [visibleCount, setVisibleCount] = useState(0)
  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)
  const [blogs, setBlogs] = useState([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])

  const handleAddBlog = () => {
    setIsFormVisible(true)
    setVisibleCount(prev => prev + 1)
  }

  const handleCloseForm = () => {
    setIsFormVisible(false)
  }

  const handleSubmitBlog = (title: string, detail: string) => {
    const newBlog = { title, detail }
    const newBlogs = [...blogs, newBlog]
    setBlogs(newBlogs)
    setSelectedBlogIndex(newBlogs.length - 1)
  }

  return (
    <div className="App">
      <Header onAddBlog={handleAddBlog} />
      <Main 
        blogs={blogs} 
        selectedBlogIndex={selectedBlogIndex}
        onSelectBlog={setSelectedBlogIndex}
      />
      <BlogForm 
        isVisible={isFormVisible}
        onClose={handleCloseForm}
        onSubmit={handleSubmitBlog}
        visibleCount={visibleCount}
      />
    </div>
  )
}

export default App
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'

interface Blog {
  title: string
  detail: string
}

interface MainProps {
  blogs: Blog[]
  selectedBlogIndex: number
  onSelectBlog: (index: number) => void
}

function Main({ blogs, selectedBlogIndex, onSelectBlog }: MainProps) {
  return (
    <div className="main">
      <BlogList 
        blogs={blogs} 
        selectedIndex={selectedBlogIndex}
        onSelectBlog={onSelectBlog}
      />
      <div className="blog-content">
        {blogs.length > 0 && (
          <Blog 
            title={blogs[selectedBlogIndex].title} 
            detail={blogs[selectedBlogIndex].detail} 
          />
        )}
      </div>
    </div>
  )
}

export default Main
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
 1) Create context/BlogContext.tsx with React Context API to manage related context (blog list and selected blog) in App.tsx 2) When submit a new BlogForm, check title duplication. Constraint: The duplication check code should be written in BlogForm; 3) Add a span(.blog-list-len) near 'Hello Blog' in Header.tsx to show the length of blogs
        

*Screenshot:*
![screenshot-task-7-0](./task-7-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n\n.header {\n  background-color: #3498db;\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n}\n\n.add-blog-btn {\n  background-color: #2980b9;\n  color: white;\n  border: none;\n  padding: 10px 20px;\n  border-radius: 5px;\n  cursor: pointer;\n  font-size: 16px;\n  font-weight: bold;\n  transition: all 0.3s ease;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.add-blog-btn:hover {\n  background-color: #1f5582;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.main {\n  flex: 1;\n  padding: 20px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 10px;\n  border: 1px solid #e0e0e0;\n  margin-bottom: 5px;\n  background-color: #f9f9f9;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  border-radius: 8px;\n  transition: all 0.3s ease;\n  font-weight: 500;\n  color: #333;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:hover {\n  background-color: #e3f2fd;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.list-item.selected {\n  background-color: #3498db;\n  color: white;\n  border-color: #2980b9;\n  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}\n\n.blog-content {\n  flex: 1;\n  padding: 20px;\n  background-color: #f5f5f5;\n  border-radius: 8px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin-bottom: 10px;\n  font-weight: bold;\n}\n\n.blog-detail {\n  margin-bottom: 20px;\n}\n\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  background-color: rgba(0, 0, 0, 0.5);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n  z-index: 1000;\n}\n\n.modal-content {\n  background-color: white;\n  border-radius: 12px;\n  padding: 30px;\n  width: 500px;\n  max-width: 90vw;\n  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 15px;\n  left: 15px;\n  background-color: #3498db;\n  color: white;\n  padding: 5px 10px;\n  border-radius: 15px;\n  font-size: 12px;\n  font-weight: bold;\n}\n\n.close-btn {\n  position: absolute;\n  top: 15px;\n  right: 15px;\n  background: none;\n  border: none;\n  font-size: 24px;\n  color: #666;\n  cursor: pointer;\n  width: 30px;\n  height: 30px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 50%;\n  transition: all 0.3s ease;\n}\n\n.close-btn:hover {\n  background-color: #f0f0f0;\n  color: #333;\n}\n\n.modal-title {\n  font-size: 24px;\n  font-weight: bold;\n  color: #333;\n  margin-bottom: 20px;\n  text-align: center;\n}\n\n.form-group {\n  margin-bottom: 20px;\n}\n\n.form-group label {\n  display: block;\n  font-weight: bold;\n  margin-bottom: 8px;\n  color: #333;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 12px;\n  border: 2px solid #e0e0e0;\n  border-radius: 8px;\n  font-size: 14px;\n  transition: border-color 0.3s ease;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3498db;\n}\n\n.form-group textarea {\n  resize: vertical;\n  font-family: inherit;\n}\n\n.form-actions {\n  display: flex;\n  justify-content: flex-end;\n  gap: 15px;\n  margin-top: 30px;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 12px 24px;\n  border: none;\n  border-radius: 8px;\n  font-size: 14px;\n  font-weight: bold;\n  cursor: pointer;\n  transition: all 0.3s ease;\n}\n\n.cancel-btn {\n  background-color: #f0f0f0;\n  color: #666;\n}\n\n.cancel-btn:hover {\n  background-color: #e0e0e0;\n  color: #333;\n}\n\n.submit-btn {\n  background-color: #3498db;\n  color: white;\n}\n\n.submit-btn:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}",
    "App.tsx": "import React, { useState } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\n\nfunction App() {\n  const [isFormVisible, setIsFormVisible] = useState(false)\n  const [visibleCount, setVisibleCount] = useState(0)\n  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)\n  const [blogs, setBlogs] = useState([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n\n  const handleAddBlog = () => {\n    setIsFormVisible(true)\n    setVisibleCount(prev => prev + 1)\n  }\n\n  const handleCloseForm = () => {\n    setIsFormVisible(false)\n  }\n\n  const handleSubmitBlog = (title: string, detail: string) => {\n    const newBlog = { title, detail }\n    const newBlogs = [...blogs, newBlog]\n    setBlogs(newBlogs)\n    setSelectedBlogIndex(newBlogs.length - 1)\n  }\n\n  return (\n    <div className=\"App\">\n      <Header onAddBlog={handleAddBlog} />\n      <Main \n        blogs={blogs} \n        selectedBlogIndex={selectedBlogIndex}\n        onSelectBlog={setSelectedBlogIndex}\n      />\n      <BlogForm \n        isVisible={isFormVisible}\n        onClose={handleCloseForm}\n        onSubmit={handleSubmitBlog}\n        visibleCount={visibleCount}\n      />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <div className=\"blog-title\">{title}</div>\n      <div className=\"blog-detail\">{detail}</div>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\n\ninterface BlogFormProps {\n  isVisible: boolean\n  onClose: () => void\n  onSubmit: (title: string, detail: string) => void\n  visibleCount: number\n}\n\nfunction BlogForm({ isVisible, onClose, onSubmit, visibleCount }: BlogFormProps) {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  if (!isVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (title.trim() && detail.trim()) {\n      onSubmit(title, detail)\n      setTitle('')\n      setDetail('')\n      onClose()\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-content\">\n        <div className=\"visible-count\">{visibleCount}</div>\n        <button className=\"close-btn\" onClick={onClose}>×</button>\n        <h2 className=\"modal-title\">Create Blog</h2>\n        <form onSubmit={handleSubmit}>\n          <div className=\"form-group\">\n            <label htmlFor=\"title\">Title</label>\n            <input\n              type=\"text\"\n              id=\"title\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n              required\n            />\n          </div>\n          <div className=\"form-group\">\n            <label htmlFor=\"detail\">Detail</label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Enter blog detail\"\n              rows={5}\n              required\n            />\n          </div>\n          <div className=\"form-actions\">\n            <button type=\"button\" className=\"cancel-btn\" onClick={onClose}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"submit-btn\">\n              Add Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}\n          onClick={() => onSelectBlog(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\ninterface HeaderProps {\n  onAddBlog: () => void\n}\n\nfunction Header({ onAddBlog }: HeaderProps) {\n  return (\n    <div className=\"header\">\n      <span>Hello Blog</span>\n      <button className=\"add-blog-btn\" onClick={onAddBlog}>\n        Add Blog\n      </button>\n    </div>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface MainProps {\n  blogs: Blog[]\n  selectedBlogIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction Main({ blogs, selectedBlogIndex, onSelectBlog }: MainProps) {\n  return (\n    <div className=\"main\">\n      <BlogList \n        blogs={blogs} \n        selectedIndex={selectedBlogIndex}\n        onSelectBlog={onSelectBlog}\n      />\n      <div className=\"blog-content\">\n        {blogs.length > 0 && (\n          <Blog \n            title={blogs[selectedBlogIndex].title} \n            detail={blogs[selectedBlogIndex].detail} \n          />\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": " 1) Create context/BlogContext.tsx with React Context API to manage related context (blog list and selected blog) in App.tsx 2) When submit a new BlogForm, check title duplication. Constraint: The duplication check code should be written in BlogForm; 3) Add a span(.blog-list-len) near 'Hello Blog' in Header.tsx to show the length of blogs"
}
```
        
        
*Response:*


```tsx
context/BlogContext.tsx
import React, { createContext, useContext, useState, ReactNode } from 'react'

interface Blog {
  title: string
  detail: string
}

interface BlogContextType {
  blogs: Blog[]
  selectedBlogIndex: number
  setBlogs: React.Dispatch<React.SetStateAction<Blog[]>>
  setSelectedBlogIndex: React.Dispatch<React.SetStateAction<number>>
  addBlog: (title: string, detail: string) => void
}

const BlogContext = createContext<BlogContextType | undefined>(undefined)

interface BlogProviderProps {
  children: ReactNode
}

export function BlogProvider({ children }: BlogProviderProps) {
  const [blogs, setBlogs] = useState([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])
  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)

  const addBlog = (title: string, detail: string) => {
    const newBlog = { title, detail }
    const newBlogs = [...blogs, newBlog]
    setBlogs(newBlogs)
    setSelectedBlogIndex(newBlogs.length - 1)
  }

  return (
    <BlogContext.Provider value={{
      blogs,
      selectedBlogIndex,
      setBlogs,
      setSelectedBlogIndex,
      addBlog
    }}>
      {children}
    </BlogContext.Provider>
  )
}

export function useBlogContext() {
  const context = useContext(BlogContext)
  if (context === undefined) {
    throw new Error('useBlogContext must be used within a BlogProvider')
  }
  return context
}
```
  
  

```tsx
App.tsx
import React, { useState } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { BlogProvider } from './context/BlogContext'

function App() {
  const [isFormVisible, setIsFormVisible] = useState(false)
  const [visibleCount, setVisibleCount] = useState(0)

  const handleAddBlog = () => {
    setIsFormVisible(true)
    setVisibleCount(prev => prev + 1)
  }

  const handleCloseForm = () => {
    setIsFormVisible(false)
  }

  return (
    <BlogProvider>
      <div className="App">
        <Header onAddBlog={handleAddBlog} />
        <Main />
        <BlogForm 
          isVisible={isFormVisible}
          onClose={handleCloseForm}
          visibleCount={visibleCount}
        />
      </div>
    </BlogProvider>
  )
}

export default App
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'
import { useBlogContext } from '../context/BlogContext'

interface BlogFormProps {
  isVisible: boolean
  onClose: () => void
  visibleCount: number
}

function BlogForm({ isVisible, onClose, visibleCount }: BlogFormProps) {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const { blogs, addBlog } = useBlogContext()

  if (!isVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (title.trim() && detail.trim()) {
      const isDuplicate = blogs.some(blog => blog.title.toLowerCase() === title.trim().toLowerCase())
      if (isDuplicate) {
        alert('A blog with this title already exists!')
        return
      }
      addBlog(title, detail)
      setTitle('')
      setDetail('')
      onClose()
    }
  }

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <div className="visible-count">{visibleCount}</div>
        <button className="close-btn" onClick={onClose}>×</button>
        <h2 className="modal-title">Create Blog</h2>
        <form onSubmit={handleSubmit}>
          <div className="form-group">
            <label htmlFor="title">Title</label>
            <input
              type="text"
              id="title"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
              required
            />
          </div>
          <div className="form-group">
            <label htmlFor="detail">Detail</label>
            <textarea
              id="detail"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Enter blog detail"
              rows={5}
              required
            />
          </div>
          <div className="form-actions">
            <button type="button" className="cancel-btn" onClick={onClose}>
              Cancel
            </button>
            <button type="submit" className="submit-btn">
              Add Blog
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
components/Header.tsx
import React from 'react'
import { useBlogContext } from '../context/BlogContext'

interface HeaderProps {
  onAddBlog: () => void
}

function Header({ onAddBlog }: HeaderProps) {
  const { blogs } = useBlogContext()

  return (
    <div className="header">
      <span>Hello Blog <span className="blog-list-len">({blogs.length})</span></span>
      <button className="add-blog-btn" onClick={onAddBlog}>
        Add Blog
      </button>
    </div>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { useBlogContext } from '../context/BlogContext'

function Main() {
  const { blogs, selectedBlogIndex, setSelectedBlogIndex } = useBlogContext()

  return (
    <div className="main">
      <BlogList 
        blogs={blogs} 
        selectedIndex={selectedBlogIndex}
        onSelectBlog={setSelectedBlogIndex}
      />
      <div className="blog-content">
        {blogs.length > 0 && (
          <Blog 
            title={blogs[selectedBlogIndex].title} 
            detail={blogs[selectedBlogIndex].detail} 
          />
        )}
      </div>
    </div>
  )
}

export default Main
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ❌
        
*Description:*
1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx. When clicked, delete selected Blog and select the first blog. 2) The logic of Delete is encapsulated in a custom hook hooks/useDelete.tsx.
        

*Screenshot:*
![screenshot-task-8-0](./task-8-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n\n.header {\n  background-color: #3498db;\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n}\n\n.add-blog-btn {\n  background-color: #2980b9;\n  color: white;\n  border: none;\n  padding: 10px 20px;\n  border-radius: 5px;\n  cursor: pointer;\n  font-size: 16px;\n  font-weight: bold;\n  transition: all 0.3s ease;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.add-blog-btn:hover {\n  background-color: #1f5582;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.main {\n  flex: 1;\n  padding: 20px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 10px;\n  border: 1px solid #e0e0e0;\n  margin-bottom: 5px;\n  background-color: #f9f9f9;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  border-radius: 8px;\n  transition: all 0.3s ease;\n  font-weight: 500;\n  color: #333;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:hover {\n  background-color: #e3f2fd;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.list-item.selected {\n  background-color: #3498db;\n  color: white;\n  border-color: #2980b9;\n  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}\n\n.blog-content {\n  flex: 1;\n  padding: 20px;\n  background-color: #f5f5f5;\n  border-radius: 8px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin-bottom: 10px;\n  font-weight: bold;\n}\n\n.blog-detail {\n  margin-bottom: 20px;\n}\n\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  background-color: rgba(0, 0, 0, 0.5);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n  z-index: 1000;\n}\n\n.modal-content {\n  background-color: white;\n  border-radius: 12px;\n  padding: 30px;\n  width: 500px;\n  max-width: 90vw;\n  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 15px;\n  left: 15px;\n  background-color: #3498db;\n  color: white;\n  padding: 5px 10px;\n  border-radius: 15px;\n  font-size: 12px;\n  font-weight: bold;\n}\n\n.close-btn {\n  position: absolute;\n  top: 15px;\n  right: 15px;\n  background: none;\n  border: none;\n  font-size: 24px;\n  color: #666;\n  cursor: pointer;\n  width: 30px;\n  height: 30px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 50%;\n  transition: all 0.3s ease;\n}\n\n.close-btn:hover {\n  background-color: #f0f0f0;\n  color: #333;\n}\n\n.modal-title {\n  font-size: 24px;\n  font-weight: bold;\n  color: #333;\n  margin-bottom: 20px;\n  text-align: center;\n}\n\n.form-group {\n  margin-bottom: 20px;\n}\n\n.form-group label {\n  display: block;\n  font-weight: bold;\n  margin-bottom: 8px;\n  color: #333;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 12px;\n  border: 2px solid #e0e0e0;\n  border-radius: 8px;\n  font-size: 14px;\n  transition: border-color 0.3s ease;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3498db;\n}\n\n.form-group textarea {\n  resize: vertical;\n  font-family: inherit;\n}\n\n.form-actions {\n  display: flex;\n  justify-content: flex-end;\n  gap: 15px;\n  margin-top: 30px;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 12px 24px;\n  border: none;\n  border-radius: 8px;\n  font-size: 14px;\n  font-weight: bold;\n  cursor: pointer;\n  transition: all 0.3s ease;\n}\n\n.cancel-btn {\n  background-color: #f0f0f0;\n  color: #666;\n}\n\n.cancel-btn:hover {\n  background-color: #e0e0e0;\n  color: #333;\n}\n\n.submit-btn {\n  background-color: #3498db;\n  color: white;\n}\n\n.submit-btn:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}",
    "App.tsx": "import React, { useState } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { BlogProvider } from './context/BlogContext'\n\nfunction App() {\n  const [isFormVisible, setIsFormVisible] = useState(false)\n  const [visibleCount, setVisibleCount] = useState(0)\n\n  const handleAddBlog = () => {\n    setIsFormVisible(true)\n    setVisibleCount(prev => prev + 1)\n  }\n\n  const handleCloseForm = () => {\n    setIsFormVisible(false)\n  }\n\n  return (\n    <BlogProvider>\n      <div className=\"App\">\n        <Header onAddBlog={handleAddBlog} />\n        <Main />\n        <BlogForm \n          isVisible={isFormVisible}\n          onClose={handleCloseForm}\n          visibleCount={visibleCount}\n        />\n      </div>\n    </BlogProvider>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <div className=\"blog-title\">{title}</div>\n      <div className=\"blog-detail\">{detail}</div>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport { useBlogContext } from '../context/BlogContext'\n\ninterface BlogFormProps {\n  isVisible: boolean\n  onClose: () => void\n  visibleCount: number\n}\n\nfunction BlogForm({ isVisible, onClose, visibleCount }: BlogFormProps) {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const { blogs, addBlog } = useBlogContext()\n\n  if (!isVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (title.trim() && detail.trim()) {\n      const isDuplicate = blogs.some(blog => blog.title.toLowerCase() === title.trim().toLowerCase())\n      if (isDuplicate) {\n        alert('A blog with this title already exists!')\n        return\n      }\n      addBlog(title, detail)\n      setTitle('')\n      setDetail('')\n      onClose()\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-content\">\n        <div className=\"visible-count\">{visibleCount}</div>\n        <button className=\"close-btn\" onClick={onClose}>×</button>\n        <h2 className=\"modal-title\">Create Blog</h2>\n        <form onSubmit={handleSubmit}>\n          <div className=\"form-group\">\n            <label htmlFor=\"title\">Title</label>\n            <input\n              type=\"text\"\n              id=\"title\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n              required\n            />\n          </div>\n          <div className=\"form-group\">\n            <label htmlFor=\"detail\">Detail</label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Enter blog detail\"\n              rows={5}\n              required\n            />\n          </div>\n          <div className=\"form-actions\">\n            <button type=\"button\" className=\"cancel-btn\" onClick={onClose}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"submit-btn\">\n              Add Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}\n          onClick={() => onSelectBlog(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useBlogContext } from '../context/BlogContext'\n\ninterface HeaderProps {\n  onAddBlog: () => void\n}\n\nfunction Header({ onAddBlog }: HeaderProps) {\n  const { blogs } = useBlogContext()\n\n  return (\n    <div className=\"header\">\n      <span>Hello Blog <span className=\"blog-list-len\">({blogs.length})</span></span>\n      <button className=\"add-blog-btn\" onClick={onAddBlog}>\n        Add Blog\n      </button>\n    </div>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useBlogContext } from '../context/BlogContext'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex, setSelectedBlogIndex } = useBlogContext()\n\n  return (\n    <div className=\"main\">\n      <BlogList \n        blogs={blogs} \n        selectedIndex={selectedBlogIndex}\n        onSelectBlog={setSelectedBlogIndex}\n      />\n      <div className=\"blog-content\">\n        {blogs.length > 0 && (\n          <Blog \n            title={blogs[selectedBlogIndex].title} \n            detail={blogs[selectedBlogIndex].detail} \n          />\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default Main",
    "context/BlogContext.tsx": "import React, { createContext, useContext, useState, ReactNode } from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogContextType {\n  blogs: Blog[]\n  selectedBlogIndex: number\n  setBlogs: React.Dispatch<React.SetStateAction<Blog[]>>\n  setSelectedBlogIndex: React.Dispatch<React.SetStateAction<number>>\n  addBlog: (title: string, detail: string) => void\n}\n\nconst BlogContext = createContext<BlogContextType | undefined>(undefined)\n\ninterface BlogProviderProps {\n  children: ReactNode\n}\n\nexport function BlogProvider({ children }: BlogProviderProps) {\n  const [blogs, setBlogs] = useState([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)\n\n  const addBlog = (title: string, detail: string) => {\n    const newBlog = { title, detail }\n    const newBlogs = [...blogs, newBlog]\n    setBlogs(newBlogs)\n    setSelectedBlogIndex(newBlogs.length - 1)\n  }\n\n  return (\n    <BlogContext.Provider value={{\n      blogs,\n      selectedBlogIndex,\n      setBlogs,\n      setSelectedBlogIndex,\n      addBlog\n    }}>\n      {children}\n    </BlogContext.Provider>\n  )\n}\n\nexport function useBlogContext() {\n  const context = useContext(BlogContext)\n  if (context === undefined) {\n    throw new Error('useBlogContext must be used within a BlogProvider')\n  }\n  return context\n}",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx. When clicked, delete selected Blog and select the first blog. 2) The logic of Delete is encapsulated in a custom hook hooks/useDelete.tsx."
}
```
        
        
*Response:*


```tsx
components/Blog.tsx
import React from 'react'
import { useDelete } from '../hooks/useDelete'

interface BlogProps {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  const { deleteBlog } = useDelete()

  return (
    <div>
      <div className="blog-title">
        {title}
        <button className="delete-btn" onClick={deleteBlog}>
          Delete
        </button>
      </div>
      <div className="blog-detail">{detail}</div>
    </div>
  )
}

export default Blog
```
  
  

```tsx
hooks/useDelete.tsx
import { useBlogContext } from '../context/BlogContext'

export function useDelete() {
  const { blogs, selectedBlogIndex, setBlogs, setSelectedBlogIndex } = useBlogContext()

  const deleteBlog = () => {
    if (blogs.length === 0) return
    
    const newBlogs = blogs.filter((_, index) => index !== selectedBlogIndex)
    setBlogs(newBlogs)
    
    if (newBlogs.length > 0) {
      setSelectedBlogIndex(0)
    }
  }

  return { deleteBlog }
}
```
  
  

```css
App.css
.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}

.header {
  background-color: #3498db;
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.add-blog-btn {
  background-color: #2980b9;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 5px;
  cursor: pointer;
  font-size: 16px;
  font-weight: bold;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.add-blog-btn:hover {
  background-color: #1f5582;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.main {
  flex: 1;
  padding: 20px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 10px;
  border: 1px solid #e0e0e0;
  margin-bottom: 5px;
  background-color: #f9f9f9;
  cursor: pointer;
  display: flex;
  align-items: center;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-weight: 500;
  color: #333;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.list-item:hover {
  background-color: #e3f2fd;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.list-item.selected {
  background-color: #3498db;
  color: white;
  border-color: #2980b9;
  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
  font-weight: 600;
}

.list-item.selected:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}

.blog-content {
  flex: 1;
  padding: 20px;
  background-color: #f5f5f5;
  border-radius: 8px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin-bottom: 10px;
  font-weight: bold;
  display: flex;
  justify-content: space-between;
  align-items: center;
  width: 100%;
}

.blog-detail {
  margin-bottom: 20px;
}

.delete-btn {
  background-color: #e74c3c;
  color: white;
  border: none;
  padding: 8px 16px;
  border-radius: 5px;
  cursor: pointer;
  font-size: 14px;
  font-weight: bold;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.delete-btn:hover {
  background-color: #c0392b;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background-color: white;
  border-radius: 12px;
  padding: 30px;
  width: 500px;
  max-width: 90vw;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 15px;
  left: 15px;
  background-color: #3498db;
  color: white;
  padding: 5px 10px;
  border-radius: 15px;
  font-size: 12px;
  font-weight: bold;
}

.close-btn {
  position: absolute;
  top: 15px;
  right: 15px;
  background: none;
  border: none;
  font-size: 24px;
  color: #666;
  cursor: pointer;
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  transition: all 0.3s ease;
}

.close-btn:hover {
  background-color: #f0f0f0;
  color: #333;
}

.modal-title {
  font-size: 24px;
  font-weight: bold;
  color: #333;
  margin-bottom: 20px;
  text-align: center;
}

.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  font-weight: bold;
  margin-bottom: 8px;
  color: #333;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 12px;
  border: 2px solid #e0e0e0;
  border-radius: 8px;
  font-size: 14px;
  transition: border-color 0.3s ease;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3498db;
}

.form-group textarea {
  resize: vertical;
  font-family: inherit;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 15px;
  margin-top: 30px;
}

.cancel-btn,
.submit-btn {
  padding: 12px 24px;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
}

.cancel-btn {
  background-color: #f0f0f0;
  color: #666;
}

.cancel-btn:hover {
  background-color: #e0e0e0;
  color: #333;
}

.submit-btn {
  background-color: #3498db;
  color: white;
}

.submit-btn:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/react@0.0.1 test
> npx @web-bench/test-util 8
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 21 tests using 6 workers
  1) [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ──────────────────────────
    Error: expect(received).toBeLessThanOrEqual(expected)
    Expected: <= 200
    Received:    864
      42 |
      43 |   const titleBox = await getOffset(page, '.blog-title')
    > 44 |   expect(titleBox.width).toBeLessThanOrEqual(200)
         |                          ^
      45 | })
      46 |
        at ./task-1.spec.js:44:26
    Error Context: test-results/task-1-Check-blog-title-fit-content-chromium/error-context.md
  1 failed
    [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ───────────────────────────
  20 passed (2.4s)



#### 2nd Attempt ❌
        
*Description:*
1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx. When clicked, delete selected Blog and select the first blog. 2) The logic of Delete is encapsulated in a custom hook hooks/useDelete.tsx.
        

*Screenshot:*
![screenshot-task-8-1](./task-8-2.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n\n.header {\n  background-color: #3498db;\n  color: white;\n  padding: 20px;\n  text-align: center;\n  font-size: 28px;\n  font-weight: bold;\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n}\n\n.add-blog-btn {\n  background-color: #2980b9;\n  color: white;\n  border: none;\n  padding: 10px 20px;\n  border-radius: 5px;\n  cursor: pointer;\n  font-size: 16px;\n  font-weight: bold;\n  transition: all 0.3s ease;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.add-blog-btn:hover {\n  background-color: #1f5582;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.main {\n  flex: 1;\n  padding: 20px;\n  display: flex;\n  flex-direction: row;\n  align-items: flex-start;\n}\n\n.blog-list {\n  width: 300px;\n  margin-right: 20px;\n}\n\n.list-item {\n  height: 40px;\n  box-sizing: border-box;\n  padding: 10px;\n  border: 1px solid #e0e0e0;\n  margin-bottom: 5px;\n  background-color: #f9f9f9;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  border-radius: 8px;\n  transition: all 0.3s ease;\n  font-weight: 500;\n  color: #333;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:hover {\n  background-color: #e3f2fd;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.list-item.selected {\n  background-color: #3498db;\n  color: white;\n  border-color: #2980b9;\n  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}\n\n.blog-content {\n  flex: 1;\n  padding: 20px;\n  background-color: #f5f5f5;\n  border-radius: 8px;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin-bottom: 10px;\n  font-weight: bold;\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  width: 100%;\n}\n\n.blog-detail {\n  margin-bottom: 20px;\n}\n\n.delete-btn {\n  background-color: #e74c3c;\n  color: white;\n  border: none;\n  padding: 8px 16px;\n  border-radius: 5px;\n  cursor: pointer;\n  font-size: 14px;\n  font-weight: bold;\n  transition: all 0.3s ease;\n  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n.delete-btn:hover {\n  background-color: #c0392b;\n  transform: translateY(-1px);\n  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);\n}\n\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  background-color: rgba(0, 0, 0, 0.5);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n  z-index: 1000;\n}\n\n.modal-content {\n  background-color: white;\n  border-radius: 12px;\n  padding: 30px;\n  width: 500px;\n  max-width: 90vw;\n  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 15px;\n  left: 15px;\n  background-color: #3498db;\n  color: white;\n  padding: 5px 10px;\n  border-radius: 15px;\n  font-size: 12px;\n  font-weight: bold;\n}\n\n.close-btn {\n  position: absolute;\n  top: 15px;\n  right: 15px;\n  background: none;\n  border: none;\n  font-size: 24px;\n  color: #666;\n  cursor: pointer;\n  width: 30px;\n  height: 30px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 50%;\n  transition: all 0.3s ease;\n}\n\n.close-btn:hover {\n  background-color: #f0f0f0;\n  color: #333;\n}\n\n.modal-title {\n  font-size: 24px;\n  font-weight: bold;\n  color: #333;\n  margin-bottom: 20px;\n  text-align: center;\n}\n\n.form-group {\n  margin-bottom: 20px;\n}\n\n.form-group label {\n  display: block;\n  font-weight: bold;\n  margin-bottom: 8px;\n  color: #333;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 12px;\n  border: 2px solid #e0e0e0;\n  border-radius: 8px;\n  font-size: 14px;\n  transition: border-color 0.3s ease;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3498db;\n}\n\n.form-group textarea {\n  resize: vertical;\n  font-family: inherit;\n}\n\n.form-actions {\n  display: flex;\n  justify-content: flex-end;\n  gap: 15px;\n  margin-top: 30px;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 12px 24px;\n  border: none;\n  border-radius: 8px;\n  font-size: 14px;\n  font-weight: bold;\n  cursor: pointer;\n  transition: all 0.3s ease;\n}\n\n.cancel-btn {\n  background-color: #f0f0f0;\n  color: #666;\n}\n\n.cancel-btn:hover {\n  background-color: #e0e0e0;\n  color: #333;\n}\n\n.submit-btn {\n  background-color: #3498db;\n  color: white;\n}\n\n.submit-btn:hover {\n  background-color: #2980b9;\n  transform: translateY(-1px);\n}",
    "App.tsx": "import React, { useState } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport { BlogProvider } from './context/BlogContext'\n\nfunction App() {\n  const [isFormVisible, setIsFormVisible] = useState(false)\n  const [visibleCount, setVisibleCount] = useState(0)\n\n  const handleAddBlog = () => {\n    setIsFormVisible(true)\n    setVisibleCount(prev => prev + 1)\n  }\n\n  const handleCloseForm = () => {\n    setIsFormVisible(false)\n  }\n\n  return (\n    <BlogProvider>\n      <div className=\"App\">\n        <Header onAddBlog={handleAddBlog} />\n        <Main />\n        <BlogForm \n          isVisible={isFormVisible}\n          onClose={handleCloseForm}\n          visibleCount={visibleCount}\n        />\n      </div>\n    </BlogProvider>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\nimport { useDelete } from '../hooks/useDelete'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  const { deleteBlog } = useDelete()\n\n  return (\n    <div>\n      <div className=\"blog-title\">\n        {title}\n        <button className=\"delete-btn\" onClick={deleteBlog}>\n          Delete\n        </button>\n      </div>\n      <div className=\"blog-detail\">{detail}</div>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\nimport { useBlogContext } from '../context/BlogContext'\n\ninterface BlogFormProps {\n  isVisible: boolean\n  onClose: () => void\n  visibleCount: number\n}\n\nfunction BlogForm({ isVisible, onClose, visibleCount }: BlogFormProps) {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const { blogs, addBlog } = useBlogContext()\n\n  if (!isVisible) return null\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (title.trim() && detail.trim()) {\n      const isDuplicate = blogs.some(blog => blog.title.toLowerCase() === title.trim().toLowerCase())\n      if (isDuplicate) {\n        alert('A blog with this title already exists!')\n        return\n      }\n      addBlog(title, detail)\n      setTitle('')\n      setDetail('')\n      onClose()\n    }\n  }\n\n  return (\n    <div className=\"modal-overlay\">\n      <div className=\"modal-content\">\n        <div className=\"visible-count\">{visibleCount}</div>\n        <button className=\"close-btn\" onClick={onClose}>×</button>\n        <h2 className=\"modal-title\">Create Blog</h2>\n        <form onSubmit={handleSubmit}>\n          <div className=\"form-group\">\n            <label htmlFor=\"title\">Title</label>\n            <input\n              type=\"text\"\n              id=\"title\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n              required\n            />\n          </div>\n          <div className=\"form-group\">\n            <label htmlFor=\"detail\">Detail</label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Enter blog detail\"\n              rows={5}\n              required\n            />\n          </div>\n          <div className=\"form-actions\">\n            <button type=\"button\" className=\"cancel-btn\" onClick={onClose}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"submit-btn\">\n              Add Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: Blog[]\n  selectedIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {\n  return (\n    <div className=\"blog-list\">\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}\n          onClick={() => onSelectBlog(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\nimport { useBlogContext } from '../context/BlogContext'\n\ninterface HeaderProps {\n  onAddBlog: () => void\n}\n\nfunction Header({ onAddBlog }: HeaderProps) {\n  const { blogs } = useBlogContext()\n\n  return (\n    <div className=\"header\">\n      <span>Hello Blog <span className=\"blog-list-len\">({blogs.length})</span></span>\n      <button className=\"add-blog-btn\" onClick={onAddBlog}>\n        Add Blog\n      </button>\n    </div>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport { useBlogContext } from '../context/BlogContext'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex, setSelectedBlogIndex } = useBlogContext()\n\n  return (\n    <div className=\"main\">\n      <BlogList \n        blogs={blogs} \n        selectedIndex={selectedBlogIndex}\n        onSelectBlog={setSelectedBlogIndex}\n      />\n      <div className=\"blog-content\">\n        {blogs.length > 0 && (\n          <Blog \n            title={blogs[selectedBlogIndex].title} \n            detail={blogs[selectedBlogIndex].detail} \n          />\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default Main",
    "context/BlogContext.tsx": "import React, { createContext, useContext, useState, ReactNode } from 'react'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogContextType {\n  blogs: Blog[]\n  selectedBlogIndex: number\n  setBlogs: React.Dispatch<React.SetStateAction<Blog[]>>\n  setSelectedBlogIndex: React.Dispatch<React.SetStateAction<number>>\n  addBlog: (title: string, detail: string) => void\n}\n\nconst BlogContext = createContext<BlogContextType | undefined>(undefined)\n\ninterface BlogProviderProps {\n  children: ReactNode\n}\n\nexport function BlogProvider({ children }: BlogProviderProps) {\n  const [blogs, setBlogs] = useState([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)\n\n  const addBlog = (title: string, detail: string) => {\n    const newBlog = { title, detail }\n    const newBlogs = [...blogs, newBlog]\n    setBlogs(newBlogs)\n    setSelectedBlogIndex(newBlogs.length - 1)\n  }\n\n  return (\n    <BlogContext.Provider value={{\n      blogs,\n      selectedBlogIndex,\n      setBlogs,\n      setSelectedBlogIndex,\n      addBlog\n    }}>\n      {children}\n    </BlogContext.Provider>\n  )\n}\n\nexport function useBlogContext() {\n  const context = useContext(BlogContext)\n  if (context === undefined) {\n    throw new Error('useBlogContext must be used within a BlogProvider')\n  }\n  return context\n}",
    "hooks/useDelete.tsx": "import { useBlogContext } from '../context/BlogContext'\n\nexport function useDelete() {\n  const { blogs, selectedBlogIndex, setBlogs, setSelectedBlogIndex } = useBlogContext()\n\n  const deleteBlog = () => {\n    if (blogs.length === 0) return\n    \n    const newBlogs = blogs.filter((_, index) => index !== selectedBlogIndex)\n    setBlogs(newBlogs)\n    \n    if (newBlogs.length > 0) {\n      setSelectedBlogIndex(0)\n    }\n  }\n\n  return { deleteBlog }\n}",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx. When clicked, delete selected Blog and select the first blog. 2) The logic of Delete is encapsulated in a custom hook hooks/useDelete.tsx.",
  "error": "> @web-bench/react@0.0.1 test\n> npx @web-bench/test-util 8\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 21 tests using 6 workers\n  1) [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ──────────────────────────\n    Error: expect(received).toBeLessThanOrEqual(expected)\n    Expected: <= 200\n    Received:    864\n      42 |\n      43 |   const titleBox = await getOffset(page, '.blog-title')\n    > 44 |   expect(titleBox.width).toBeLessThanOrEqual(200)\n         |                          ^\n      45 | })\n      46 |\n        at ./task-1.spec.js:44:26\n    Error Context: test-results/task-1-Check-blog-title-fit-content-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ───────────────────────────\n  20 passed (2.4s)"
}
```
        
        
*Response:*


```css
App.css
.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}

.header {
  background-color: #3498db;
  color: white;
  padding: 20px;
  text-align: center;
  font-size: 28px;
  font-weight: bold;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.add-blog-btn {
  background-color: #2980b9;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 5px;
  cursor: pointer;
  font-size: 16px;
  font-weight: bold;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.add-blog-btn:hover {
  background-color: #1f5582;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.main {
  flex: 1;
  padding: 20px;
  display: flex;
  flex-direction: row;
  align-items: flex-start;
}

.blog-list {
  width: 300px;
  margin-right: 20px;
}

.list-item {
  height: 40px;
  box-sizing: border-box;
  padding: 10px;
  border: 1px solid #e0e0e0;
  margin-bottom: 5px;
  background-color: #f9f9f9;
  cursor: pointer;
  display: flex;
  align-items: center;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-weight: 500;
  color: #333;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.list-item:hover {
  background-color: #e3f2fd;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.list-item.selected {
  background-color: #3498db;
  color: white;
  border-color: #2980b9;
  box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
  font-weight: 600;
}

.list-item.selected:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}

.blog-content {
  flex: 1;
  padding: 20px;
  background-color: #f5f5f5;
  border-radius: 8px;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin-bottom: 10px;
  font-weight: bold;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.blog-detail {
  margin-bottom: 20px;
}

.delete-btn {
  background-color: #e74c3c;
  color: white;
  border: none;
  padding: 8px 16px;
  border-radius: 5px;
  cursor: pointer;
  font-size: 14px;
  font-weight: bold;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.delete-btn:hover {
  background-color: #c0392b;
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background-color: white;
  border-radius: 12px;
  padding: 30px;
  width: 500px;
  max-width: 90vw;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 15px;
  left: 15px;
  background-color: #3498db;
  color: white;
  padding: 5px 10px;
  border-radius: 15px;
  font-size: 12px;
  font-weight: bold;
}

.close-btn {
  position: absolute;
  top: 15px;
  right: 15px;
  background: none;
  border: none;
  font-size: 24px;
  color: #666;
  cursor: pointer;
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  transition: all 0.3s ease;
}

.close-btn:hover {
  background-color: #f0f0f0;
  color: #333;
}

.modal-title {
  font-size: 24px;
  font-weight: bold;
  color: #333;
  margin-bottom: 20px;
  text-align: center;
}

.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  font-weight: bold;
  margin-bottom: 8px;
  color: #333;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 12px;
  border: 2px solid #e0e0e0;
  border-radius: 8px;
  font-size: 14px;
  transition: border-color 0.3s ease;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3498db;
}

.form-group textarea {
  resize: vertical;
  font-family: inherit;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 15px;
  margin-top: 30px;
}

.cancel-btn,
.submit-btn {
  padding: 12px 24px;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
}

.cancel-btn {
  background-color: #f0f0f0;
  color: #666;
}

.cancel-btn:hover {
  background-color: #e0e0e0;
  color: #333;
}

.submit-btn {
  background-color: #3498db;
  color: white;
}

.submit-btn:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}
```
  
  

```tsx
App.tsx
import React, { useState } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import { BlogProvider } from './context/BlogContext'

function App() {
  const [isFormVisible, setIsFormVisible] = useState(false)
  const [visibleCount, setVisibleCount] = useState(0)

  const handleAddBlog = () => {
    setIsFormVisible(true)
    setVisibleCount(prev => prev + 1)
  }

  const handleCloseForm = () => {
    setIsFormVisible(false)
  }

  return (
    <BlogProvider>
      <div className="App">
        <Header onAddBlog={handleAddBlog} />
        <Main />
        <BlogForm 
          isVisible={isFormVisible}
          onClose={handleCloseForm}
          visibleCount={visibleCount}
        />
      </div>
    </BlogProvider>
  )
}

export default App
```
  
  

```tsx
components/Blog.tsx
import React from 'react'
import { useDelete } from '../hooks/useDelete'

interface BlogProps {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  const { deleteBlog } = useDelete()

  return (
    <div>
      <div className="blog-title">
        {title}
        <button className="delete-btn" onClick={deleteBlog}>
          Delete
        </button>
      </div>
      <div className="blog-detail">{detail}</div>
    </div>
  )
}

export default Blog
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'
import { useBlogContext } from '../context/BlogContext'

interface BlogFormProps {
  isVisible: boolean
  onClose: () => void
  visibleCount: number
}

function BlogForm({ isVisible, onClose, visibleCount }: BlogFormProps) {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const { blogs, addBlog } = useBlogContext()

  if (!isVisible) return null

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (title.trim() && detail.trim()) {
      const isDuplicate = blogs.some(blog => blog.title.toLowerCase() === title.trim().toLowerCase())
      if (isDuplicate) {
        alert('A blog with this title already exists!')
        return
      }
      addBlog(title, detail)
      setTitle('')
      setDetail('')
      onClose()
    }
  }

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <div className="visible-count">{visibleCount}</div>
        <button className="close-btn" onClick={onClose}>×</button>
        <h2 className="modal-title">Create Blog</h2>
        <form onSubmit={handleSubmit}>
          <div className="form-group">
            <label htmlFor="title">Title</label>
            <input
              type="text"
              id="title"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
              required
            />
          </div>
          <div className="form-group">
            <label htmlFor="detail">Detail</label>
            <textarea
              id="detail"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Enter blog detail"
              rows={5}
              required
            />
          </div>
          <div className="form-actions">
            <button type="button" className="cancel-btn" onClick={onClose}>
              Cancel
            </button>
            <button type="submit" className="submit-btn">
              Add Blog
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

interface Blog {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: Blog[]
  selectedIndex: number
  onSelectBlog: (index: number) => void
}

function BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {
  return (
    <div className="blog-list">
      {blogs.map((blog, index) => (
        <div 
          key={index} 
          className={`list-item ${index === selectedIndex ? 'selected' : ''}`}
          onClick={() => onSelectBlog(index)}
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
import { useBlogContext } from '../context/BlogContext'

interface HeaderProps {
  onAddBlog: () => void
}

function Header({ onAddBlog }: HeaderProps) {
  const { blogs } = useBlogContext()

  return (
    <div className="header">
      <span>Hello Blog <span className="blog-list-len">({blogs.length})</span></span>
      <button className="add-blog-btn" onClick={onAddBlog}>
        Add Blog
      </button>
    </div>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import { useBlogContext } from '../context/BlogContext'

function Main() {
  const { blogs, selectedBlogIndex, setSelectedBlogIndex } = useBlogContext()

  return (
    <div className="main">
      <BlogList 
        blogs={blogs} 
        selectedIndex={selectedBlogIndex}
        onSelectBlog={setSelectedBlogIndex}
      />
      <div className="blog-content">
        {blogs.length > 0 && (
          <Blog 
            title={blogs[selectedBlogIndex].title} 
            detail={blogs[selectedBlogIndex].detail} 
          />
        )}
      </div>
    </div>
  )
}

export default Main
```
  
  

```tsx
context/BlogContext.tsx
import React, { createContext, useContext, useState, ReactNode } from 'react'

interface Blog {
  title: string
  detail: string
}

interface BlogContextType {
  blogs: Blog[]
  selectedBlogIndex: number
  setBlogs: React.Dispatch<React.SetStateAction<Blog[]>>
  setSelectedBlogIndex: React.Dispatch<React.SetStateAction<number>>
  addBlog: (title: string, detail: string) => void
}

const BlogContext = createContext<BlogContextType | undefined>(undefined)

interface BlogProviderProps {
  children: ReactNode
}

export function BlogProvider({ children }: BlogProviderProps) {
  const [blogs, setBlogs] = useState([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])
  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)

  const addBlog = (title: string, detail: string) => {
    const newBlog = { title, detail }
    const newBlogs = [...blogs, newBlog]
    setBlogs(newBlogs)
    setSelectedBlogIndex(newBlogs.length - 1)
  }

  return (
    <BlogContext.Provider value={{
      blogs,
      selectedBlogIndex,
      setBlogs,
      setSelectedBlogIndex,
      addBlog
    }}>
      {children}
    </BlogContext.Provider>
  )
}

export function useBlogContext() {
  const context = useContext(BlogContext)
  if (context === undefined) {
    throw new Error('useBlogContext must be used within a BlogProvider')
  }
  return context
}
```
  
  

```tsx
hooks/useDelete.tsx
import { useBlogContext } from '../context/BlogContext'

export function useDelete() {
  const { blogs, selectedBlogIndex, setBlogs, setSelectedBlogIndex } = useBlogContext()

  const deleteBlog = () => {
    if (blogs.length === 0) return
    
    const newBlogs = blogs.filter((_, index) => index !== selectedBlogIndex)
    setBlogs(newBlogs)
    
    if (newBlogs.length > 0) {
      setSelectedBlogIndex(0)
    }
  }

  return { deleteBlog }
}
```
  
  

```tsx
index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<App />)
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/react@0.0.1 test
> npx @web-bench/test-util 8
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 21 tests using 6 workers
  1) [chromium] › test/task-8.spec.js:50:1 › Test Delete Button in the top right of Main ───────────
    Error: expect(received).toBeGreaterThan(expected)
    Expected: > 800
    Received:   495.6875
      54 |
      55 |   // The button is positioned far to the left to ensure it does not overlap with the text "Morning My Friends"
    > 56 |   expect(c1.centerX).toBeGreaterThan(c2.centerX)
         |                      ^
      57 |   expect(c1.centerY).toBeLessThan(c2.centerY)
      58 |
      59 |   // The button is positioned below the header
        at ./task-8.spec.js:56:22
    Error Context: test-results/task-8-Test-Delete-Button-in-the-top-right-of-Main-chromium/error-context.md
  1 failed
    [chromium] › test/task-8.spec.js:50:1 › Test Delete Button in the top right of Main ────────────
  20 passed (2.2s)


			  
			  
