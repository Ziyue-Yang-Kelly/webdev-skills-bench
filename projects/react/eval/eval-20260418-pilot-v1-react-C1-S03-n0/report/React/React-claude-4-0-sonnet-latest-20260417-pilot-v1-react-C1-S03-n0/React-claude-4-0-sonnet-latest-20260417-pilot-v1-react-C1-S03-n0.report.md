
	  
# Evaluation Report for React
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/17 22:32:32
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 15% |
|pass@2 | 15% |
|error@1 | 5% |
|inputTokens|0|
|outputTokens|0|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 0 | 0 |
|task-2|✅ |- | 0 | 0 |
|task-3|✅ |- | 0 | 0 |
|task-4|❌ |❌ | 0 | 0 |

  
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


```tsx
components/Header.tsx
import React from 'react'

function Header() {
  return (
    <header style={{ backgroundColor: '#4f46e5', color: 'white', padding: '1rem', textAlign: 'center' }}>
      <h1>Hello Blog</h1>
    </header>
  )
}

export default Header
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
      <h2 className="blog-title">{title}</h2>
      <p>{detail}</p>
    </div>
  )
}

export default Blog
```
  
  

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'

function Main() {
  return (
    <main style={{ padding: '1rem', flex: 1, alignItems: 'flex-start', justifyContent: 'flex-start' }}>
      <Blog title="Morning" detail="Morning My Friends" />
    </main>
  )
}

export default Main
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
  
  

```css
App.css
.App {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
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
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/Header.tsx": "import React from 'react'\n\nfunction Header() {\n  return (\n    <header style={{ backgroundColor: '#4f46e5', color: 'white', padding: '1rem', textAlign: 'center' }}>\n      <h1>Hello Blog</h1>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\n\nfunction Main() {\n  return (\n    <main style={{ padding: '1rem', flex: 1, alignItems: 'flex-start', justifyContent: 'flex-start' }}>\n      <Blog title=\"Morning\" detail=\"Morning My Friends\" />\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'. 2) In Main.tsx, mock the blog data and display it using BlogList with this data: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}]. 3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. 4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be from first item of the mock data."
}
```
        
        
*Response:*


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

function BlogList({ blogs }: BlogListProps) {
  return (
    <div style={{ width: '300px' }}>
      {blogs.map((blog, index) => (
        <div 
          key={index} 
          className="list-item" 
          style={{ 
            height: '40px', 
            boxSizing: 'border-box',
            border: '1px solid #e5e7eb',
            padding: '8px 12px',
            display: 'flex',
            alignItems: 'center',
            backgroundColor: '#f9fafb',
            marginBottom: '4px',
            borderRadius: '4px',
            cursor: 'pointer',
            transition: 'background-color 0.2s ease'
          }}
          onMouseEnter={(e) => {
            e.currentTarget.style.backgroundColor = '#f3f4f6'
          }}
          onMouseLeave={(e) => {
            e.currentTarget.style.backgroundColor = '#f9fafb'
          }}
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
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'

function Main() {
  const mockBlogs = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' }
  ]

  return (
    <main style={{ 
      padding: '1rem', 
      flex: 1, 
      display: 'flex',
      alignItems: 'flex-start', 
      justifyContent: 'flex-start',
      gap: '20px'
    }}>
      <BlogList blogs={mockBlogs} />
      <div style={{ flex: 1 }}>
        <Blog title={mockBlogs[0].title} detail={mockBlogs[0].detail} />
      </div>
    </main>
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
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  return (\n    <div style={{ width: '300px' }}>\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className=\"list-item\" \n          style={{ \n            height: '40px', \n            boxSizing: 'border-box',\n            border: '1px solid #e5e7eb',\n            padding: '8px 12px',\n            display: 'flex',\n            alignItems: 'center',\n            backgroundColor: '#f9fafb',\n            marginBottom: '4px',\n            borderRadius: '4px',\n            cursor: 'pointer',\n            transition: 'background-color 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f3f4f6'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = '#f9fafb'\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nfunction Header() {\n  return (\n    <header style={{ backgroundColor: '#4f46e5', color: 'white', padding: '1rem', textAlign: 'center' }}>\n      <h1>Hello Blog</h1>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\n\nfunction Main() {\n  const mockBlogs = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' }\n  ]\n\n  return (\n    <main style={{ \n      padding: '1rem', \n      flex: 1, \n      display: 'flex',\n      alignItems: 'flex-start', \n      justifyContent: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList blogs={mockBlogs} />\n      <div style={{ flex: 1 }}>\n        <Blog title={mockBlogs[0].title} detail={mockBlogs[0].detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 2) Set 'Morning' as the default selected blog. 3) Beautify the List without changing the size of List Item"
}
```
        
        
*Response:*


```tsx
components/BlogList.tsx
import React from 'react'

interface BlogItem {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: BlogItem[]
  selectedIndex: number
  onSelectBlog: (index: number) => void
}

function BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {
  return (
    <div style={{ width: '300px' }}>
      {blogs.map((blog, index) => (
        <div 
          key={index} 
          className="list-item" 
          style={{ 
            height: '40px', 
            boxSizing: 'border-box',
            border: selectedIndex === index ? '2px solid #4f46e5' : '1px solid #e5e7eb',
            padding: '8px 12px',
            display: 'flex',
            alignItems: 'center',
            backgroundColor: selectedIndex === index ? '#eef2ff' : '#f9fafb',
            marginBottom: '4px',
            borderRadius: '6px',
            cursor: 'pointer',
            transition: 'all 0.2s ease',
            boxShadow: selectedIndex === index ? '0 2px 4px rgba(79, 70, 229, 0.2)' : 'none',
            fontWeight: selectedIndex === index ? '600' : '400',
            color: selectedIndex === index ? '#4f46e5' : '#374151'
          }}
          onMouseEnter={(e) => {
            if (selectedIndex !== index) {
              e.currentTarget.style.backgroundColor = '#f3f4f6'
              e.currentTarget.style.borderColor = '#d1d5db'
            }
          }}
          onMouseLeave={(e) => {
            if (selectedIndex !== index) {
              e.currentTarget.style.backgroundColor = '#f9fafb'
              e.currentTarget.style.borderColor = '#e5e7eb'
            }
          }}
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
  const mockBlogs = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' }
  ]

  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)

  const handleSelectBlog = (index: number) => {
    setSelectedBlogIndex(index)
  }

  return (
    <main style={{ 
      padding: '1rem', 
      flex: 1, 
      display: 'flex',
      alignItems: 'flex-start', 
      justifyContent: 'flex-start',
      gap: '20px'
    }}>
      <BlogList 
        blogs={mockBlogs} 
        selectedIndex={selectedBlogIndex}
        onSelectBlog={handleSelectBlog}
      />
      <div style={{ flex: 1 }}>
        <Blog title={mockBlogs[selectedBlogIndex].title} detail={mockBlogs[selectedBlogIndex].detail} />
      </div>
    </main>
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
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n}",
    "App.tsx": "import React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n  selectedIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {\n  return (\n    <div style={{ width: '300px' }}>\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className=\"list-item\" \n          style={{ \n            height: '40px', \n            boxSizing: 'border-box',\n            border: selectedIndex === index ? '2px solid #4f46e5' : '1px solid #e5e7eb',\n            padding: '8px 12px',\n            display: 'flex',\n            alignItems: 'center',\n            backgroundColor: selectedIndex === index ? '#eef2ff' : '#f9fafb',\n            marginBottom: '4px',\n            borderRadius: '6px',\n            cursor: 'pointer',\n            transition: 'all 0.2s ease',\n            boxShadow: selectedIndex === index ? '0 2px 4px rgba(79, 70, 229, 0.2)' : 'none',\n            fontWeight: selectedIndex === index ? '600' : '400',\n            color: selectedIndex === index ? '#4f46e5' : '#374151'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f3f4f6'\n              e.currentTarget.style.borderColor = '#d1d5db'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f9fafb'\n              e.currentTarget.style.borderColor = '#e5e7eb'\n            }\n          }}\n          onClick={() => onSelectBlog(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\nfunction Header() {\n  return (\n    <header style={{ backgroundColor: '#4f46e5', color: 'white', padding: '1rem', textAlign: 'center' }}>\n      <h1>Hello Blog</h1>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React, { useState } from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\n\nfunction Main() {\n  const mockBlogs = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' }\n  ]\n\n  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)\n\n  const handleSelectBlog = (index: number) => {\n    setSelectedBlogIndex(index)\n  }\n\n  return (\n    <main style={{ \n      padding: '1rem', \n      flex: 1, \n      display: 'flex',\n      alignItems: 'flex-start', \n      justifyContent: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList \n        blogs={mockBlogs} \n        selectedIndex={selectedBlogIndex}\n        onSelectBlog={handleSelectBlog}\n      />\n      <div style={{ flex: 1 }}>\n        <Blog title={mockBlogs[selectedBlogIndex].title} detail={mockBlogs[selectedBlogIndex].detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.tsx."
}
```
        
        
*Response:*


```css
App.css
.App {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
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
  background: white;
  border-radius: 12px;
  padding: 32px;
  width: 90%;
  max-width: 500px;
  box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
  position: relative;
}

.modal-title {
  font-size: 24px;
  font-weight: 700;
  color: #1f2937;
  margin-bottom: 24px;
  text-align: center;
}

.close-btn {
  position: absolute;
  top: 16px;
  right: 16px;
  background: none;
  border: none;
  font-size: 24px;
  cursor: pointer;
  color: #6b7280;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
}

.close-btn:hover {
  background-color: #f3f4f6;
  color: #374151;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  display: block;
  margin-bottom: 8px;
  font-weight: 600;
  color: #374151;
  font-size: 14px;
}

.form-input {
  width: 100%;
  padding: 12px 16px;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 16px;
  transition: border-color 0.2s ease;
  box-sizing: border-box;
}

.form-input:focus {
  outline: none;
  border-color: #4f46e5;
  box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
}

.form-textarea {
  width: 100%;
  padding: 12px 16px;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 16px;
  transition: border-color 0.2s ease;
  box-sizing: border-box;
  min-height: 120px;
  resize: vertical;
  font-family: inherit;
}

.form-textarea:focus {
  outline: none;
  border-color: #4f46e5;
  box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
}

.form-actions {
  display: flex;
  gap: 12px;
  justify-content: flex-end;
  margin-top: 32px;
}

.btn {
  padding: 12px 24px;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s ease;
  border: none;
}

.btn-primary {
  background-color: #4f46e5;
  color: white;
}

.btn-primary:hover {
  background-color: #4338ca;
}

.btn-secondary {
  background-color: #f3f4f6;
  color: #374151;
  border: 2px solid #e5e7eb;
}

.btn-secondary:hover {
  background-color: #e5e7eb;
}

.add-blog-btn {
  background-color: #3b82f6;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s ease;
  box-shadow: 0 2px 4px rgba(59, 130, 246, 0.2);
}

.add-blog-btn:hover {
  background-color: #2563eb;
  box-shadow: 0 4px 8px rgba(59, 130, 246, 0.3);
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
  const [showBlogForm, setShowBlogForm] = useState(false)

  const handleToggleBlogForm = () => {
    setShowBlogForm(!showBlogForm)
  }

  const handleCloseBlogForm = () => {
    setShowBlogForm(false)
  }

  return (
    <div className="App">
      <Header onToggleBlogForm={handleToggleBlogForm} />
      <Main />
      {showBlogForm && <BlogForm onClose={handleCloseBlogForm} />}
    </div>
  )
}

export default App
```
  
  

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'

interface BlogFormProps {
  onClose: () => void
}

function BlogForm({ onClose }: BlogFormProps) {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    // Handle form submission logic here
    console.log({ title, detail })
    onClose()
  }

  const handleCancel = () => {
    setTitle('')
    setDetail('')
    onClose()
  }

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal-content" onClick={(e) => e.stopPropagation()}>
        <button className="close-btn" onClick={onClose}>
          ×
        </button>
        
        <h2 className="modal-title">Create Blog</h2>
        
        <form onSubmit={handleSubmit}>
          <div className="form-group">
            <label htmlFor="title" className="form-label">
              Title
            </label>
            <input
              type="text"
              id="title"
              className="form-input"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
              required
            />
          </div>
          
          <div className="form-group">
            <label htmlFor="detail" className="form-label">
              Content
            </label>
            <textarea
              id="detail"
              className="form-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write your blog content here..."
              required
            />
          </div>
          
          <div className="form-actions">
            <button type="button" className="btn btn-secondary" onClick={handleCancel}>
              Cancel
            </button>
            <button type="submit" className="btn btn-primary">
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
  onToggleBlogForm: () => void
}

function Header({ onToggleBlogForm }: HeaderProps) {
  return (
    <header style={{ 
      backgroundColor: '#4f46e5', 
      color: 'white', 
      padding: '1rem', 
      display: 'flex',
      justifyContent: 'space-between',
      alignItems: 'center'
    }}>
      <h1 style={{ margin: 0 }}>Hello Blog</h1>
      <button className="add-blog-btn" onClick={onToggleBlogForm}>
        Add Blog
      </button>
    </header>
  )
}

export default Header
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
        2) <button type="submit" class="btn btn-primary">Create Blog</button> aka getByRole('button', { name: 'Create Blog' })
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
  9 passed (1.6s)



#### 2nd Attempt ❌
        
*Description:*
1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.tsx.
        

*Screenshot:*
![screenshot-task-4-1](./task-4-2.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.css": ".App {\n  display: flex;\n  flex-direction: column;\n  min-height: 100vh;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n}\n\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  bottom: 0;\n  background-color: rgba(0, 0, 0, 0.5);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n  z-index: 1000;\n}\n\n.modal-content {\n  background: white;\n  border-radius: 12px;\n  padding: 32px;\n  width: 90%;\n  max-width: 500px;\n  box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);\n  position: relative;\n}\n\n.modal-title {\n  font-size: 24px;\n  font-weight: 700;\n  color: #1f2937;\n  margin-bottom: 24px;\n  text-align: center;\n}\n\n.close-btn {\n  position: absolute;\n  top: 16px;\n  right: 16px;\n  background: none;\n  border: none;\n  font-size: 24px;\n  cursor: pointer;\n  color: #6b7280;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n}\n\n.close-btn:hover {\n  background-color: #f3f4f6;\n  color: #374151;\n}\n\n.form-group {\n  margin-bottom: 20px;\n}\n\n.form-label {\n  display: block;\n  margin-bottom: 8px;\n  font-weight: 600;\n  color: #374151;\n  font-size: 14px;\n}\n\n.form-input {\n  width: 100%;\n  padding: 12px 16px;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 16px;\n  transition: border-color 0.2s ease;\n  box-sizing: border-box;\n}\n\n.form-input:focus {\n  outline: none;\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);\n}\n\n.form-textarea {\n  width: 100%;\n  padding: 12px 16px;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 16px;\n  transition: border-color 0.2s ease;\n  box-sizing: border-box;\n  min-height: 120px;\n  resize: vertical;\n  font-family: inherit;\n}\n\n.form-textarea:focus {\n  outline: none;\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);\n}\n\n.form-actions {\n  display: flex;\n  gap: 12px;\n  justify-content: flex-end;\n  margin-top: 32px;\n}\n\n.btn {\n  padding: 12px 24px;\n  border-radius: 8px;\n  font-size: 16px;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.2s ease;\n  border: none;\n}\n\n.btn-primary {\n  background-color: #4f46e5;\n  color: white;\n}\n\n.btn-primary:hover {\n  background-color: #4338ca;\n}\n\n.btn-secondary {\n  background-color: #f3f4f6;\n  color: #374151;\n  border: 2px solid #e5e7eb;\n}\n\n.btn-secondary:hover {\n  background-color: #e5e7eb;\n}\n\n.add-blog-btn {\n  background-color: #3b82f6;\n  color: white;\n  border: none;\n  padding: 10px 20px;\n  border-radius: 8px;\n  font-size: 14px;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.2s ease;\n  box-shadow: 0 2px 4px rgba(59, 130, 246, 0.2);\n}\n\n.add-blog-btn:hover {\n  background-color: #2563eb;\n  box-shadow: 0 4px 8px rgba(59, 130, 246, 0.3);\n  transform: translateY(-1px);\n}",
    "App.tsx": "import React, { useState } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\n\nfunction App() {\n  const [showBlogForm, setShowBlogForm] = useState(false)\n\n  const handleToggleBlogForm = () => {\n    setShowBlogForm(!showBlogForm)\n  }\n\n  const handleCloseBlogForm = () => {\n    setShowBlogForm(false)\n  }\n\n  return (\n    <div className=\"App\">\n      <Header onToggleBlogForm={handleToggleBlogForm} />\n      <Main />\n      {showBlogForm && <BlogForm onClose={handleCloseBlogForm} />}\n    </div>\n  )\n}\n\nexport default App",
    "components/Blog.tsx": "import React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\">{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog",
    "components/BlogForm.tsx": "import React, { useState } from 'react'\n\ninterface BlogFormProps {\n  onClose: () => void\n}\n\nfunction BlogForm({ onClose }: BlogFormProps) {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    // Handle form submission logic here\n    console.log({ title, detail })\n    onClose()\n  }\n\n  const handleCancel = () => {\n    setTitle('')\n    setDetail('')\n    onClose()\n  }\n\n  return (\n    <div className=\"modal-overlay\" onClick={onClose}>\n      <div className=\"modal-content\" onClick={(e) => e.stopPropagation()}>\n        <button className=\"close-btn\" onClick={onClose}>\n          ×\n        </button>\n        \n        <h2 className=\"modal-title\">Create Blog</h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div className=\"form-group\">\n            <label htmlFor=\"title\" className=\"form-label\">\n              Title\n            </label>\n            <input\n              type=\"text\"\n              id=\"title\"\n              className=\"form-input\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              placeholder=\"Enter blog title\"\n              required\n            />\n          </div>\n          \n          <div className=\"form-group\">\n            <label htmlFor=\"detail\" className=\"form-label\">\n              Content\n            </label>\n            <textarea\n              id=\"detail\"\n              className=\"form-textarea\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              placeholder=\"Write your blog content here...\"\n              required\n            />\n          </div>\n          \n          <div className=\"form-actions\">\n            <button type=\"button\" className=\"btn btn-secondary\" onClick={handleCancel}>\n              Cancel\n            </button>\n            <button type=\"submit\" className=\"btn btn-primary\">\n              Create Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm",
    "components/BlogList.tsx": "import React from 'react'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n  selectedIndex: number\n  onSelectBlog: (index: number) => void\n}\n\nfunction BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {\n  return (\n    <div style={{ width: '300px' }}>\n      {blogs.map((blog, index) => (\n        <div \n          key={index} \n          className=\"list-item\" \n          style={{ \n            height: '40px', \n            boxSizing: 'border-box',\n            border: selectedIndex === index ? '2px solid #4f46e5' : '1px solid #e5e7eb',\n            padding: '8px 12px',\n            display: 'flex',\n            alignItems: 'center',\n            backgroundColor: selectedIndex === index ? '#eef2ff' : '#f9fafb',\n            marginBottom: '4px',\n            borderRadius: '6px',\n            cursor: 'pointer',\n            transition: 'all 0.2s ease',\n            boxShadow: selectedIndex === index ? '0 2px 4px rgba(79, 70, 229, 0.2)' : 'none',\n            fontWeight: selectedIndex === index ? '600' : '400',\n            color: selectedIndex === index ? '#4f46e5' : '#374151'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f3f4f6'\n              e.currentTarget.style.borderColor = '#d1d5db'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f9fafb'\n              e.currentTarget.style.borderColor = '#e5e7eb'\n            }\n          }}\n          onClick={() => onSelectBlog(index)}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList",
    "components/Header.tsx": "import React from 'react'\n\ninterface HeaderProps {\n  onToggleBlogForm: () => void\n}\n\nfunction Header({ onToggleBlogForm }: HeaderProps) {\n  return (\n    <header style={{ \n      backgroundColor: '#4f46e5', \n      color: 'white', \n      padding: '1rem', \n      display: 'flex',\n      justifyContent: 'space-between',\n      alignItems: 'center'\n    }}>\n      <h1 style={{ margin: 0 }}>Hello Blog</h1>\n      <button className=\"add-blog-btn\" onClick={onToggleBlogForm}>\n        Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header",
    "components/Main.tsx": "import React, { useState } from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\n\nfunction Main() {\n  const mockBlogs = [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' }\n  ]\n\n  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)\n\n  const handleSelectBlog = (index: number) => {\n    setSelectedBlogIndex(index)\n  }\n\n  return (\n    <main style={{ \n      padding: '1rem', \n      flex: 1, \n      display: 'flex',\n      alignItems: 'flex-start', \n      justifyContent: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList \n        blogs={mockBlogs} \n        selectedIndex={selectedBlogIndex}\n        onSelectBlog={handleSelectBlog}\n      />\n      <div style={{ flex: 1 }}>\n        <Blog title={mockBlogs[selectedBlogIndex].title} detail={mockBlogs[selectedBlogIndex].detail} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main",
    "index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.tsx.",
  "error": "> @web-bench/react@0.0.1 test\n> npx @web-bench/test-util 4\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec \nRunning 10 tests using 6 workers\n  1) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('Create Blog')\n    Expected: visible\n    Error: strict mode violation: getByText('Create Blog') resolved to 2 elements:\n        1) <h2 class=\"modal-title\">Create Blog</h2> aka getByRole('heading', { name: 'Create Blog' })\n        2) <button type=\"submit\" class=\"btn btn-primary\">Create Blog</button> aka getByRole('button', { name: 'Create Blog' })\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('Create Blog')\n      31 | test('Check Add Blog Modal, Open And Close', async ({ page }) => {\n      32 |   await page.getByText('Add Blog').click()\n    > 33 |   await expect(page.getByText('Create Blog')).toBeVisible()\n         |                                               ^\n      34 |   await page.locator('.close-btn').click()\n      35 |   await expect(page.getByText('Create Blog')).toBeHidden()\n      36 | })\n        at ./task-4.spec.js:33:47\n    Error Context: test-results/task-4-Check-Add-Blog-Modal-Open-And-Close-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ───────────────────\n  9 passed (1.6s)"
}
```
        
        
*Response:*


```css
App.css
App.css
.App {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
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
  background: white;
  border-radius: 12px;
  padding: 32px;
  width: 90%;
  max-width: 500px;
  box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
  position: relative;
}

.modal-title {
  font-size: 24px;
  font-weight: 700;
  color: #1f2937;
  margin-bottom: 24px;
  text-align: center;
}

.close-btn {
  position: absolute;
  top: 16px;
  right: 16px;
  background: none;
  border: none;
  font-size: 24px;
  cursor: pointer;
  color: #6b7280;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
}

.close-btn:hover {
  background-color: #f3f4f6;
  color: #374151;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  display: block;
  margin-bottom: 8px;
  font-weight: 600;
  color: #374151;
  font-size: 14px;
}

.form-input {
  width: 100%;
  padding: 12px 16px;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 16px;
  transition: border-color 0.2s ease;
  box-sizing: border-box;
}

.form-input:focus {
  outline: none;
  border-color: #4f46e5;
  box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
}

.form-textarea {
  width: 100%;
  padding: 12px 16px;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 16px;
  transition: border-color 0.2s ease;
  box-sizing: border-box;
  min-height: 120px;
  resize: vertical;
  font-family: inherit;
}

.form-textarea:focus {
  outline: none;
  border-color: #4f46e5;
  box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
}

.form-actions {
  display: flex;
  gap: 12px;
  justify-content: flex-end;
  margin-top: 32px;
}

.btn {
  padding: 12px 24px;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s ease;
  border: none;
}

.btn-primary {
  background-color: #4f46e5;
  color: white;
}

.btn-primary:hover {
  background-color: #4338ca;
}

.btn-secondary {
  background-color: #f3f4f6;
  color: #374151;
  border: 2px solid #e5e7eb;
}

.btn-secondary:hover {
  background-color: #e5e7eb;
}

.add-blog-btn {
  background-color: #3b82f6;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s ease;
  box-shadow: 0 2px 4px rgba(59, 130, 246, 0.2);
}

.add-blog-btn:hover {
  background-color: #2563eb;
  box-shadow: 0 4px 8px rgba(59, 130, 246, 0.3);
  transform: translateY(-1px);
}
```
  
  

```tsx
App.tsx
App.tsx
import React, { useState } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'

function App() {
  const [showBlogForm, setShowBlogForm] = useState(false)

  const handleToggleBlogForm = () => {
    setShowBlogForm(!showBlogForm)
  }

  const handleCloseBlogForm = () => {
    setShowBlogForm(false)
  }

  return (
    <div className="App">
      <Header onToggleBlogForm={handleToggleBlogForm} />
      <Main />
      {showBlogForm && <BlogForm onClose={handleCloseBlogForm} />}
    </div>
  )
}

export default App
```
  
  

```tsx
components/Blog.tsx
components/Blog.tsx
import React from 'react'

interface BlogProps {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  return (
    <div>
      <h2 className="blog-title">{title}</h2>
      <p>{detail}</p>
    </div>
  )
}

export default Blog
```
  
  

```tsx
components/BlogForm.tsx
components/BlogForm.tsx
import React, { useState } from 'react'

interface BlogFormProps {
  onClose: () => void
}

function BlogForm({ onClose }: BlogFormProps) {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    // Handle form submission logic here
    console.log({ title, detail })
    onClose()
  }

  const handleCancel = () => {
    setTitle('')
    setDetail('')
    onClose()
  }

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal-content" onClick={(e) => e.stopPropagation()}>
        <button className="close-btn" onClick={onClose}>
          ×
        </button>
        
        <h2 className="modal-title">Create Blog</h2>
        
        <form onSubmit={handleSubmit}>
          <div className="form-group">
            <label htmlFor="title" className="form-label">
              Title
            </label>
            <input
              type="text"
              id="title"
              className="form-input"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Enter blog title"
              required
            />
          </div>
          
          <div className="form-group">
            <label htmlFor="detail" className="form-label">
              Content
            </label>
            <textarea
              id="detail"
              className="form-textarea"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              placeholder="Write your blog content here..."
              required
            />
          </div>
          
          <div className="form-actions">
            <button type="button" className="btn btn-secondary" onClick={handleCancel}>
              Cancel
            </button>
            <button type="submit" className="btn btn-primary">
              Submit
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
components/BlogList.tsx
import React from 'react'

interface BlogItem {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: BlogItem[]
  selectedIndex: number
  onSelectBlog: (index: number) => void
}

function BlogList({ blogs, selectedIndex, onSelectBlog }: BlogListProps) {
  return (
    <div style={{ width: '300px' }}>
      {blogs.map((blog, index) => (
        <div 
          key={index} 
          className="list-item" 
          style={{ 
            height: '40px', 
            boxSizing: 'border-box',
            border: selectedIndex === index ? '2px solid #4f46e5' : '1px solid #e5e7eb',
            padding: '8px 12px',
            display: 'flex',
            alignItems: 'center',
            backgroundColor: selectedIndex === index ? '#eef2ff' : '#f9fafb',
            marginBottom: '4px',
            borderRadius: '6px',
            cursor: 'pointer',
            transition: 'all 0.2s ease',
            boxShadow: selectedIndex === index ? '0 2px 4px rgba(79, 70, 229, 0.2)' : 'none',
            fontWeight: selectedIndex === index ? '600' : '400',
            color: selectedIndex === index ? '#4f46e5' : '#374151'
          }}
          onMouseEnter={(e) => {
            if (selectedIndex !== index) {
              e.currentTarget.style.backgroundColor = '#f3f4f6'
              e.currentTarget.style.borderColor = '#d1d5db'
            }
          }}
          onMouseLeave={(e) => {
            if (selectedIndex !== index) {
              e.currentTarget.style.backgroundColor = '#f9fafb'
              e.currentTarget.style.borderColor = '#e5e7eb'
            }
          }}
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
components/Header.tsx
import React from 'react'

interface HeaderProps {
  onToggleBlogForm: () => void
}

function Header({ onToggleBlogForm }: HeaderProps) {
  return (
    <header style={{ 
      backgroundColor: '#4f46e5', 
      color: 'white', 
      padding: '1rem', 
      display: 'flex',
      justifyContent: 'space-between',
      alignItems: 'center'
    }}>
      <h1 style={{ margin: 0 }}>Hello Blog</h1>
      <button className="add-blog-btn" onClick={onToggleBlogForm}>
        Add Blog
      </button>
    </header>
  )
}

export default Header
```
  
  

```tsx
components/Main.tsx
components/Main.tsx
import React, { useState } from 'react'
import Blog from './Blog'
import BlogList from './BlogList'

function Main() {
  const mockBlogs = [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' }
  ]

  const [selectedBlogIndex, setSelectedBlogIndex] = useState(0)

  const handleSelectBlog = (index: number) => {
    setSelectedBlogIndex(index)
  }

  return (
    <main style={{ 
      padding: '1rem', 
      flex: 1, 
      display: 'flex',
      alignItems: 'flex-start', 
      justifyContent: 'flex-start',
      gap: '20px'
    }}>
      <BlogList 
        blogs={mockBlogs} 
        selectedIndex={selectedBlogIndex}
        onSelectBlog={handleSelectBlog}
      />
      <div style={{ flex: 1 }}>
        <Blog title={mockBlogs[selectedBlogIndex].title} detail={mockBlogs[selectedBlogIndex].detail} />
      </div>
    </main>
  )
}

export default Main
```
  
  

```tsx
index.tsx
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
> npx @web-bench/test-util 4
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec 
Running 10 tests using 6 workers
  1) [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ────────────────────────────────────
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
  2) [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ─────────────────────────────────────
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
  4) [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ──────────────────────────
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
  6) [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ────────────────────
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
  7) [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ────────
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
  8) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ────────────────────────────────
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
  9) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────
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
  10 failed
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


			  
			  
