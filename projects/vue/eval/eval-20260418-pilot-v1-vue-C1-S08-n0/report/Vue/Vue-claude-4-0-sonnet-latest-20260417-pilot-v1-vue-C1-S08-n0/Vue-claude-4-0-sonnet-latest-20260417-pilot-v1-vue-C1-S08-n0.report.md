
	  
# Evaluation Report for Vue
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/17 23:32:09
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 15% |
|pass@2 | 40% |
|error@1 | 25% |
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
|task-5|❌ |✅ | 0 | 0 |
|task-6|❌ |✅ | 0 | 0 |
|task-7|✅ |- | 0 | 0 |
|task-8|❌ |✅ | 0 | 0 |
|task-9|❌ |❌ | 0 | 0 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
1) Create components/Header.vue that displays 'Hello Blog' at the top of the page with appealing background color. 2) Create components/Main.vue where content is aligned at the top left and fills the remaining space. 3) Develop components/Blog.vue that accepts 'title' and 'detail' as props. Display mock blog data in Main.vue using this Blog component with the mock data: { title: 'Morning', detail: 'Morning My Friends' }. 4) Render Header.vue And Main.vue in App.vue 4) The classname of title in Blog.vue is 'blog-title', the width of blog-title is 'fit-content', fontSize is 24px
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    Empty\n  </div>\n</template>\n\n<script lang=\"ts\">\nexport default {\n  name: 'App'\n}\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')\n"
  },
  "type": "normal",
  "task": "1) Create components/Header.vue that displays 'Hello Blog' at the top of the page with appealing background color. 2) Create components/Main.vue where content is aligned at the top left and fills the remaining space. 3) Develop components/Blog.vue that accepts 'title' and 'detail' as props. Display mock blog data in Main.vue using this Blog component with the mock data: { title: 'Morning', detail: 'Morning My Friends' }. 4) Render Header.vue And Main.vue in App.vue 4) The classname of title in Blog.vue is 'blog-title', the width of blog-title is 'fit-content', fontSize is 24px"
}
```
        
        
*Response:*


```vue
App.vue
<template>
  <div class="App">
    <Header />
    <Main />
  </div>
</template>

<script setup lang="ts">
import Header from './components/Header.vue'
import Main from './components/Main.vue'
</script>

<style>
/* Import your CSS here or define styles */
</style>
```
  
  

```vue
components/Header.vue
<template>
  <div class="header">
    Hello Blog
  </div>
</template>

<script setup lang="ts">
</script>

<style scoped>
.header {
  background-color: #3b82f6;
  color: white;
  padding: 1rem;
  text-align: center;
  font-size: 2rem;
  font-weight: bold;
}
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <Blog :title="blogData.title" :detail="blogData.detail" />
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import Blog from './Blog.vue'

const blogData = ref({
  title: 'Morning',
  detail: 'Morning My Friends'
})
</script>

<style scoped>
.main {
  padding: 1rem;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  justify-content: flex-start;
}
</style>
```
  
  

```vue
components/Blog.vue
<template>
  <div class="blog">
    <h2 class="blog-title">{{ title }}</h2>
    <p class="blog-detail">{{ detail }}</p>
  </div>
</template>

<script setup lang="ts">
defineProps<{
  title: string
  detail: string
}>()
</script>

<style scoped>
.blog {
  margin-bottom: 1rem;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin: 0 0 0.5rem 0;
}

.blog-detail {
  margin: 0;
}
</style>
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'. 2) In Main.vue, mock the blog data and display it using BlogList with this data: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}]. 3) Position BlogList on the left side of Main.vue with a width of 300px; each blog item should have a height of 40px and a border-box layout, 4) Only One Blog.vue occupies the remaining space of Main.vue. The content of Blog.vue should be from first item of the mock data.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header />\n    <Main />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    Hello Blog\n  </div>\n</template>\n\n<script setup lang=\"ts\">\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  text-align: center;\n  font-size: 2rem;\n  font-weight: bold;\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <Blog :title=\"blogData.title\" :detail=\"blogData.detail\" />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\nimport Blog from './Blog.vue'\n\nconst blogData = ref({\n  title: 'Morning',\n  detail: 'Morning My Friends'\n})\n</script>\n\n<style scoped>\n.main {\n  padding: 1rem;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: column;\n  align-items: flex-start;\n  justify-content: flex-start;\n}\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')\n"
  },
  "type": "normal",
  "task": "1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'. 2) In Main.vue, mock the blog data and display it using BlogList with this data: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}]. 3) Position BlogList on the left side of Main.vue with a width of 300px; each blog item should have a height of 40px and a border-box layout, 4) Only One Blog.vue occupies the remaining space of Main.vue. The content of Blog.vue should be from first item of the mock data."
}
```
        
        
*Response:*


```vue
components/BlogList.vue
<template>
  <div class="blog-list">
    <div 
      v-for="blog in blogs" 
      :key="blog.title" 
      class="list-item"
    >
      {{ blog.title }}
    </div>
  </div>
</template>

<script setup lang="ts">
interface Blog {
  title: string
  detail: string
}

defineProps<{
  blogs: Blog[]
}>()
</script>

<style scoped>
.blog-list {
  width: 300px;
  border-right: 1px solid #e5e7eb;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.list-item {
  height: 40px;
  display: flex;
  align-items: center;
  padding: 0 1rem;
  border: 1px solid #d1d5db;
  border-radius: 6px;
  background-color: #f9fafb;
  cursor: pointer;
  transition: all 0.2s ease;
  box-sizing: border-box;
  font-weight: 500;
  color: #374151;
}

.list-item:hover {
  background-color: #f3f4f6;
  border-color: #3b82f6;
  color: #1d4ed8;
  transform: translateX(4px);
}
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <BlogList :blogs="blogData" />
    <div class="blog-content">
      <Blog :title="blogData[0].title" :detail="blogData[0].detail" />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import Blog from './Blog.vue'
import BlogList from './BlogList.vue'

const blogData = ref([
  {
    title: 'Morning',
    detail: 'Morning My Friends'
  },
  {
    title: 'Travel',
    detail: 'I love traveling!'
  }
])
</script>

<style scoped>
.main {
  padding: 0;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: row;
  align-items: stretch;
  justify-content: flex-start;
}

.blog-content {
  flex: 1;
  padding: 1rem;
  overflow: auto;
}
</style>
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
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header />\n    <Main />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ninterface Blog {\n  title: string\n  detail: string\n}\n\ndefineProps<{\n  blogs: Blog[]\n}>()\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 6px;\n  background-color: #f9fafb;\n  cursor: pointer;\n  transition: all 0.2s ease;\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n}\n\n.list-item:hover {\n  background-color: #f3f4f6;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    Hello Blog\n  </div>\n</template>\n\n<script setup lang=\"ts\">\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  text-align: center;\n  font-size: 2rem;\n  font-weight: bold;\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList :blogs=\"blogData\" />\n    <div class=\"blog-content\">\n      <Blog :title=\"blogData[0].title\" :detail=\"blogData[0].detail\" />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\n\nconst blogData = ref([\n  {\n    title: 'Morning',\n    detail: 'Morning My Friends'\n  },\n  {\n    title: 'Travel',\n    detail: 'I love traveling!'\n  }\n])\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')\n"
  },
  "type": "normal",
  "task": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. 2) Set 'Morning' as the default selected blog. 3) Beautify the List without changing the size of List Item"
}
```
        
        
*Response:*


```vue
components/BlogList.vue
<template>
  <div class="blog-list">
    <div 
      v-for="blog in blogs" 
      :key="blog.title" 
      class="list-item"
      :class="{ selected: selectedTitle === blog.title }"
      @click="selectBlog(blog.title)"
    >
      {{ blog.title }}
    </div>
  </div>
</template>

<script setup lang="ts">
interface Blog {
  title: string
  detail: string
}

defineProps<{
  blogs: Blog[]
  selectedTitle: string
}>()

const emit = defineEmits<{
  select: [title: string]
}>()

function selectBlog(title: string) {
  emit('select', title)
}
</script>

<style scoped>
.blog-list {
  width: 300px;
  border-right: 1px solid #e5e7eb;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
}

.list-item {
  height: 40px;
  display: flex;
  align-items: center;
  padding: 0 1rem;
  border: 1px solid #d1d5db;
  border-radius: 8px;
  background-color: #ffffff;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-sizing: border-box;
  font-weight: 500;
  color: #374151;
  position: relative;
  overflow: hidden;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.list-item:before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  width: 0;
  height: 100%;
  background: linear-gradient(90deg, #3b82f6, #1d4ed8);
  transition: width 0.3s ease;
}

.list-item:hover {
  background-color: #f8fafc;
  border-color: #3b82f6;
  color: #1d4ed8;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);
}

.list-item:hover:before {
  width: 3px;
}

.list-item.selected {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  border-color: #1e40af;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
  font-weight: 600;
}

.list-item.selected:before {
  width: 100%;
  background: rgba(255, 255, 255, 0.1);
}

.list-item.selected:hover {
  transform: translateX(6px);
  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);
}
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <BlogList 
      :blogs="blogData" 
      :selectedTitle="selectedBlogTitle"
      @select="selectBlog"
    />
    <div class="blog-content">
      <Blog 
        :title="selectedBlog.title" 
        :detail="selectedBlog.detail" 
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import Blog from './Blog.vue'
import BlogList from './BlogList.vue'

const blogData = ref([
  {
    title: 'Morning',
    detail: 'Morning My Friends'
  },
  {
    title: 'Travel',
    detail: 'I love traveling!'
  }
])

const selectedBlogTitle = ref('Morning')

const selectedBlog = computed(() => {
  return blogData.value.find(blog => blog.title === selectedBlogTitle.value) || blogData.value[0]
})

function selectBlog(title: string) {
  selectedBlogTitle.value = title
}
</script>

<style scoped>
.main {
  padding: 0;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: row;
  align-items: stretch;
  justify-content: flex-start;
}

.blog-content {
  flex: 1;
  padding: 1rem;
  overflow: auto;
}
</style>
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ❌
        
*Description:*
1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.vue to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.vue.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header />\n    <Main />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ninterface Blog {\n  title: string\n  detail: string\n}\n\ndefineProps<{\n  blogs: Blog[]\n  selectedTitle: string\n}>()\n\nconst emit = defineEmits<{\n  select: [title: string]\n}>()\n\nfunction selectBlog(title: string) {\n  emit('select', title)\n}\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    Hello Blog\n  </div>\n</template>\n\n<script setup lang=\"ts\">\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  text-align: center;\n  font-size: 2rem;\n  font-weight: bold;\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList \n      :blogs=\"blogData\" \n      :selectedTitle=\"selectedBlogTitle\"\n      @select=\"selectBlog\"\n    />\n    <div class=\"blog-content\">\n      <Blog \n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, computed } from 'vue'\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\n\nconst blogData = ref([\n  {\n    title: 'Morning',\n    detail: 'Morning My Friends'\n  },\n  {\n    title: 'Travel',\n    detail: 'I love traveling!'\n  }\n])\n\nconst selectedBlogTitle = ref('Morning')\n\nconst selectedBlog = computed(() => {\n  return blogData.value.find(blog => blog.title === selectedBlogTitle.value) || blogData.value[0]\n})\n\nfunction selectBlog(title: string) {\n  selectedBlogTitle.value = title\n}\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')\n"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.vue to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.vue."
}
```
        
        
*Response:*


```vue
App.vue
<template>
  <div class="App">
    <Header @add-blog="showBlogForm = true" />
    <Main />
    <BlogForm 
      v-if="showBlogForm"
      @close="showBlogForm = false"
    />
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import Header from './components/Header.vue'
import Main from './components/Main.vue'
import BlogForm from './components/BlogForm.vue'

const showBlogForm = ref(false)
</script>

<style>
/* Import your CSS here or define styles */
</style>
```
  
  

```vue
components/Header.vue
<template>
  <div class="header">
    <span class="header-title">Hello Blog</span>
    <button class="add-blog-btn" @click="$emit('add-blog')">
      Add Blog
    </button>
  </div>
</template>

<script setup lang="ts">
defineEmits<{
  'add-blog': []
}>()
</script>

<style scoped>
.header {
  background-color: #3b82f6;
  color: white;
  padding: 1rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 2rem;
  font-weight: bold;
}

.header-title {
  flex: 1;
  text-align: center;
}

.add-blog-btn {
  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
  color: white;
  border: none;
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);
  position: relative;
  overflow: hidden;
}

.add-blog-btn:before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
  transition: left 0.5s;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);
}

.add-blog-btn:hover:before {
  left: 100%;
}

.add-blog-btn:active {
  transform: translateY(0);
}
</style>
```
  
  

```vue
components/BlogForm.vue
<template>
  <div class="modal-overlay" @click="closeModal">
    <div class="modal-container" @click.stop>
      <div class="modal-header">
        <h2 class="modal-title">Create Blog</h2>
        <button class="close-btn" @click="closeModal">&times;</button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="submitForm">
          <div class="form-group">
            <label for="title">Title</label>
            <input 
              id="title"
              v-model="formData.title"
              type="text" 
              placeholder="Enter blog title..."
              required
            />
          </div>
          <div class="form-group">
            <label for="detail">Detail</label>
            <textarea 
              id="detail"
              v-model="formData.detail"
              placeholder="Enter blog detail..."
              rows="6"
              required
            ></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">Cancel</button>
            <button type="submit" class="submit-btn">Create Blog</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'

const emit = defineEmits<{
  close: []
  submit: [{ title: string; detail: string }]
}>()

const formData = ref({
  title: '',
  detail: ''
})

function closeModal() {
  emit('close')
  formData.value = { title: '', detail: '' }
}

function submitForm() {
  if (formData.value.title.trim() && formData.value.detail.trim()) {
    emit('submit', { ...formData.value })
    closeModal()
  }
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-container {
  background: white;
  border-radius: 16px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}

.modal-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  padding: 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  position: relative;
}

.modal-title {
  margin: 0;
  font-size: 1.5rem;
  font-weight: 700;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 2rem;
  cursor: pointer;
  padding: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
  line-height: 1;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: scale(1.1);
}

.modal-body {
  padding: 2rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #374151;
  font-size: 0.875rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 0.875rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  font-family: inherit;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
  background-color: #fefefe;
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.cancel-btn,
.submit-btn {
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
  position: relative;
  overflow: hidden;
}

.cancel-btn {
  background: #f3f4f6;
  color: #6b7280;
  border: 2px solid #e5e7eb;
}

.cancel-btn:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-1px);
}

.submit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
}

.submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);
}

.submit-btn:active {
  transform: translateY(0);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}
</style>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/vue@0.0.1 test
> npx @web-bench/test-util 4
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec 
Running 10 tests using 6 workers
  1) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Create Blog')
    Expected: visible
    Error: strict mode violation: getByText('Create Blog') resolved to 2 elements:
        1) <h2 data-v-485e1e64="" class="modal-title">Create Blog</h2> aka getByRole('heading', { name: 'Create Blog' })
        2) <button type="submit" data-v-485e1e64="" class="submit-btn">Create Blog</button> aka getByRole('button', { name: 'Create Blog' })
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
  9 passed (2.5s)



#### 2nd Attempt ✅
        
*Description:*
1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.vue to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.vue.
        

*Screenshot:*
![screenshot-task-4-1](./task-4-2.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      @close=\"showBlogForm = false\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\n\nconst showBlogForm = ref(false)\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">Create Blog</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n            />\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">Create Blog</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n}\n\nfunction submitForm() {\n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    emit('submit', { ...formData.value })\n    closeModal()\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ninterface Blog {\n  title: string\n  detail: string\n}\n\ndefineProps<{\n  blogs: Blog[]\n  selectedTitle: string\n}>()\n\nconst emit = defineEmits<{\n  select: [title: string]\n}>()\n\nfunction selectBlog(title: string) {\n  emit('select', title)\n}\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineEmits<{\n  'add-blog': []\n}>()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList \n      :blogs=\"blogData\" \n      :selectedTitle=\"selectedBlogTitle\"\n      @select=\"selectBlog\"\n    />\n    <div class=\"blog-content\">\n      <Blog \n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, computed } from 'vue'\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\n\nconst blogData = ref([\n  {\n    title: 'Morning',\n    detail: 'Morning My Friends'\n  },\n  {\n    title: 'Travel',\n    detail: 'I love traveling!'\n  }\n])\n\nconst selectedBlogTitle = ref('Morning')\n\nconst selectedBlog = computed(() => {\n  return blogData.value.find(blog => blog.title === selectedBlogTitle.value) || blogData.value[0]\n})\n\nfunction selectBlog(title: string) {\n  selectedBlogTitle.value = title\n}\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')\n"
  },
  "type": "normal",
  "task": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. 2) Add an 'Add Blog' appealing blue button in the right of Header.vue to toggle the BlogForm's visibility. 3) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it. 4) Place the BlogForm component in App.vue.",
  "error": "> @web-bench/vue@0.0.1 test\n> npx @web-bench/test-util 4\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec \nRunning 10 tests using 6 workers\n  1) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('Create Blog')\n    Expected: visible\n    Error: strict mode violation: getByText('Create Blog') resolved to 2 elements:\n        1) <h2 data-v-485e1e64=\"\" class=\"modal-title\">Create Blog</h2> aka getByRole('heading', { name: 'Create Blog' })\n        2) <button type=\"submit\" data-v-485e1e64=\"\" class=\"submit-btn\">Create Blog</button> aka getByRole('button', { name: 'Create Blog' })\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('Create Blog')\n      31 | test('Check Add Blog Modal, Open And Close', async ({ page }) => {\n      32 |   await page.getByText('Add Blog').click()\n    > 33 |   await expect(page.getByText('Create Blog')).toBeVisible()\n         |                                               ^\n      34 |   await page.locator('.close-btn').click()\n      35 |   await expect(page.getByText('Create Blog')).toBeHidden()\n      36 | })\n        at ./task-4.spec.js:33:47\n    Error Context: test-results/task-4-Check-Add-Blog-Modal-Open-And-Close-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ───────────────────\n  9 passed (2.5s)"
}
```
        
        
*Response:*


```vue
App.vue
<template>
  <div class="App">
    <Header @add-blog="showBlogForm = true" />
    <Main :blogs="blogs" @add-blog="addBlog" />
    <BlogForm 
      v-if="showBlogForm"
      @close="showBlogForm = false"
      @submit="addBlog"
    />
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import Header from './components/Header.vue'
import Main from './components/Main.vue'
import BlogForm from './components/BlogForm.vue'

const showBlogForm = ref(false)

const blogs = ref([
  {
    title: 'Morning',
    detail: 'Morning My Friends'
  },
  {
    title: 'Travel',
    detail: 'I love traveling!'
  }
])

function addBlog(blogData: { title: string; detail: string }) {
  blogs.value.push(blogData)
  showBlogForm.value = false
}
</script>

<style>
/* Import your CSS here or define styles */
</style>
```
  
  

```vue
components/Blog.vue
<template>
  <div class="blog">
    <h2 class="blog-title">{{ title }}</h2>
    <p class="blog-detail">{{ detail }}</p>
  </div>
</template>

<script setup lang="ts">
defineProps<{
  title: string
  detail: string
}>()
</script>

<style scoped>
.blog {
  margin-bottom: 1rem;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin: 0 0 0.5rem 0;
}

.blog-detail {
  margin: 0;
}
</style>
```
  
  

```vue
components/BlogForm.vue
<template>
  <div class="modal-overlay" @click="closeModal">
    <div class="modal-container" @click.stop>
      <div class="modal-header">
        <h2 class="modal-title">Create Blog</h2>
        <button class="close-btn" @click="closeModal">&times;</button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="submitForm">
          <div class="form-group">
            <label for="title">Title</label>
            <input 
              id="title"
              v-model="formData.title"
              type="text" 
              placeholder="Enter blog title..."
              required
            />
          </div>
          <div class="form-group">
            <label for="detail">Detail</label>
            <textarea 
              id="detail"
              v-model="formData.detail"
              placeholder="Enter blog detail..."
              rows="6"
              required
            ></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">Cancel</button>
            <button type="submit" class="submit-btn">Add Blog</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'

const emit = defineEmits<{
  close: []
  submit: [{ title: string; detail: string }]
}>()

const formData = ref({
  title: '',
  detail: ''
})

function closeModal() {
  emit('close')
  formData.value = { title: '', detail: '' }
}

function submitForm() {
  if (formData.value.title.trim() && formData.value.detail.trim()) {
    emit('submit', { ...formData.value })
    closeModal()
  }
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-container {
  background: white;
  border-radius: 16px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}

.modal-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  padding: 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  position: relative;
}

.modal-title {
  margin: 0;
  font-size: 1.5rem;
  font-weight: 700;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 2rem;
  cursor: pointer;
  padding: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
  line-height: 1;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: scale(1.1);
}

.modal-body {
  padding: 2rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #374151;
  font-size: 0.875rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 0.875rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  font-family: inherit;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
  background-color: #fefefe;
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.cancel-btn,
.submit-btn {
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
  position: relative;
  overflow: hidden;
}

.cancel-btn {
  background: #f3f4f6;
  color: #6b7280;
  border: 2px solid #e5e7eb;
}

.cancel-btn:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-1px);
}

.submit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
}

.submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);
}

.submit-btn:active {
  transform: translateY(0);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}
</style>
```
  
  

```vue
components/BlogList.vue
<template>
  <div class="blog-list">
    <div 
      v-for="blog in blogs" 
      :key="blog.title" 
      class="list-item"
      :class="{ selected: selectedTitle === blog.title }"
      @click="selectBlog(blog.title)"
    >
      {{ blog.title }}
    </div>
  </div>
</template>

<script setup lang="ts">
interface Blog {
  title: string
  detail: string
}

defineProps<{
  blogs: Blog[]
  selectedTitle: string
}>()

const emit = defineEmits<{
  select: [title: string]
}>()

function selectBlog(title: string) {
  emit('select', title)
}
</script>

<style scoped>
.blog-list {
  width: 300px;
  border-right: 1px solid #e5e7eb;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
}

.list-item {
  height: 40px;
  display: flex;
  align-items: center;
  padding: 0 1rem;
  border: 1px solid #d1d5db;
  border-radius: 8px;
  background-color: #ffffff;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-sizing: border-box;
  font-weight: 500;
  color: #374151;
  position: relative;
  overflow: hidden;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.list-item:before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  width: 0;
  height: 100%;
  background: linear-gradient(90deg, #3b82f6, #1d4ed8);
  transition: width 0.3s ease;
}

.list-item:hover {
  background-color: #f8fafc;
  border-color: #3b82f6;
  color: #1d4ed8;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);
}

.list-item:hover:before {
  width: 3px;
}

.list-item.selected {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  border-color: #1e40af;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
  font-weight: 600;
}

.list-item.selected:before {
  width: 100%;
  background: rgba(255, 255, 255, 0.1);
}

.list-item.selected:hover {
  transform: translateX(6px);
  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);
}
</style>
```
  
  

```vue
components/Header.vue
<template>
  <div class="header">
    <span class="header-title">Hello Blog</span>
    <button class="add-blog-btn" @click="$emit('add-blog')">
      Add Blog
    </button>
  </div>
</template>

<script setup lang="ts">
defineEmits<{
  'add-blog': []
}>()
</script>

<style scoped>
.header {
  background-color: #3b82f6;
  color: white;
  padding: 1rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 2rem;
  font-weight: bold;
}

.header-title {
  flex: 1;
  text-align: center;
}

.add-blog-btn {
  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
  color: white;
  border: none;
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);
  position: relative;
  overflow: hidden;
}

.add-blog-btn:before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
  transition: left 0.5s;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);
}

.add-blog-btn:hover:before {
  left: 100%;
}

.add-blog-btn:active {
  transform: translateY(0);
}
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <BlogList 
      :blogs="blogs" 
      :selectedTitle="selectedBlogTitle"
      @select="selectBlog"
    />
    <div class="blog-content">
      <Blog 
        :title="selectedBlog.title" 
        :detail="selectedBlog.detail" 
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import Blog from './Blog.vue'
import BlogList from './BlogList.vue'

interface BlogData {
  title: string
  detail: string
}

const props = defineProps<{
  blogs: BlogData[]
}>()

defineEmits<{
  'add-blog': [{ title: string; detail: string }]
}>()

const selectedBlogTitle = ref(props.blogs[0]?.title || '')

const selectedBlog = computed(() => {
  return props.blogs.find(blog => blog.title === selectedBlogTitle.value) || props.blogs[0] || { title: '', detail: '' }
})

function selectBlog(title: string) {
  selectedBlogTitle.value = title
}

// Update selected blog when blogs array changes
watch(() => props.blogs, (newBlogs) => {
  if (newBlogs.length > 0 && !newBlogs.find(blog => blog.title === selectedBlogTitle.value)) {
    selectedBlogTitle.value = newBlogs[newBlogs.length - 1].title
  }
}, { immediate: true })
</script>

<style scoped>
.main {
  padding: 0;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: row;
  align-items: stretch;
  justify-content: flex-start;
}

.blog-content {
  flex: 1;
  padding: 1rem;
  overflow: auto;
}
</style>
```
  
  

```ts
main.ts
import { createApp } from 'vue'
import App from './App.vue'

const app = createApp(App)
app.mount('#app')
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ❌
        
*Description:*
1) Add .visible-count in the top-left of BlogForm showing '0' initially. 2) Increment .visible-count by 1 each time BlogForm becomes visible.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main :blogs=\"blogs\" @add-blog=\"addBlog\" />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      @close=\"showBlogForm = false\"\n      @submit=\"addBlog\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\n\nconst showBlogForm = ref(false)\n\nconst blogs = ref([\n  {\n    title: 'Morning',\n    detail: 'Morning My Friends'\n  },\n  {\n    title: 'Travel',\n    detail: 'I love traveling!'\n  }\n])\n\nfunction addBlog(blogData: { title: string; detail: string }) {\n  blogs.value.push(blogData)\n  showBlogForm.value = false\n}\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">Create Blog</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n            />\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">Add Blog</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n}\n\nfunction submitForm() {\n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    emit('submit', { ...formData.value })\n    closeModal()\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ninterface Blog {\n  title: string\n  detail: string\n}\n\ndefineProps<{\n  blogs: Blog[]\n  selectedTitle: string\n}>()\n\nconst emit = defineEmits<{\n  select: [title: string]\n}>()\n\nfunction selectBlog(title: string) {\n  emit('select', title)\n}\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineEmits<{\n  'add-blog': []\n}>()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList \n      :blogs=\"blogs\" \n      :selectedTitle=\"selectedBlogTitle\"\n      @select=\"selectBlog\"\n    />\n    <div class=\"blog-content\">\n      <Blog \n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, computed, watch } from 'vue'\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\n\ninterface BlogData {\n  title: string\n  detail: string\n}\n\nconst props = defineProps<{\n  blogs: BlogData[]\n}>()\n\ndefineEmits<{\n  'add-blog': [{ title: string; detail: string }]\n}>()\n\nconst selectedBlogTitle = ref(props.blogs[0]?.title || '')\n\nconst selectedBlog = computed(() => {\n  return props.blogs.find(blog => blog.title === selectedBlogTitle.value) || props.blogs[0] || { title: '', detail: '' }\n})\n\nfunction selectBlog(title: string) {\n  selectedBlogTitle.value = title\n}\n\n// Update selected blog when blogs array changes\nwatch(() => props.blogs, (newBlogs) => {\n  if (newBlogs.length > 0 && !newBlogs.find(blog => blog.title === selectedBlogTitle.value)) {\n    selectedBlogTitle.value = newBlogs[newBlogs.length - 1].title\n  }\n}, { immediate: true })\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')"
  },
  "type": "normal",
  "task": "1) Add .visible-count in the top-left of BlogForm showing '0' initially. 2) Increment .visible-count by 1 each time BlogForm becomes visible."
}
```
        
        
*Response:*


```vue
components/BlogForm.vue
<template>
  <div class="modal-overlay" @click="closeModal">
    <div class="modal-container" @click.stop>
      <div class="visible-count">{{ visibleCount }}</div>
      <div class="modal-header">
        <h2 class="modal-title">Create Blog</h2>
        <button class="close-btn" @click="closeModal">&times;</button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="submitForm">
          <div class="form-group">
            <label for="title">Title</label>
            <input 
              id="title"
              v-model="formData.title"
              type="text" 
              placeholder="Enter blog title..."
              required
            />
          </div>
          <div class="form-group">
            <label for="detail">Detail</label>
            <textarea 
              id="detail"
              v-model="formData.detail"
              placeholder="Enter blog detail..."
              rows="6"
              required
            ></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">Cancel</button>
            <button type="submit" class="submit-btn">Add Blog</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

const emit = defineEmits<{
  close: []
  submit: [{ title: string; detail: string }]
}>()

const formData = ref({
  title: '',
  detail: ''
})

const visibleCount = ref(0)

onMounted(() => {
  visibleCount.value++
})

function closeModal() {
  emit('close')
  formData.value = { title: '', detail: '' }
}

function submitForm() {
  if (formData.value.title.trim() && formData.value.detail.trim()) {
    emit('submit', { ...formData.value })
    closeModal()
  }
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-container {
  background: white;
  border-radius: 16px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 1rem;
  left: 1rem;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 0.25rem 0.5rem;
  border-radius: 4px;
  font-size: 0.875rem;
  font-weight: 600;
  z-index: 10;
}

.modal-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  padding: 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  position: relative;
}

.modal-title {
  margin: 0;
  font-size: 1.5rem;
  font-weight: 700;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 2rem;
  cursor: pointer;
  padding: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
  line-height: 1;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: scale(1.1);
}

.modal-body {
  padding: 2rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #374151;
  font-size: 0.875rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 0.875rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  font-family: inherit;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
  background-color: #fefefe;
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.cancel-btn,
.submit-btn {
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
  position: relative;
  overflow: hidden;
}

.cancel-btn {
  background: #f3f4f6;
  color: #6b7280;
  border: 2px solid #e5e7eb;
}

.cancel-btn:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-1px);
}

.submit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
}

.submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);
}

.submit-btn:active {
  transform: translateY(0);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}
</style>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/vue@0.0.1 test
> npx @web-bench/test-util 5
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 12 tests using 6 workers
  1) [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ─────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toContainText(expected) failed
    Locator: locator('.visible-count')
    Expected substring: "2"
    Received string:    "1"
    Call log:
      - Expect "toContainText" with timeout 5000ms
      - waiting for locator('.visible-count')
        8 × locator resolved to <div data-v-485e1e64="" class="visible-count">1</div>
          - unexpected value "1"
      26 |
      27 |   await page.getByText('Add Blog').click()
    > 28 |   await expect(page.locator('.visible-count')).toContainText('2')
         |                                                ^
      29 |   await page.locator('.close-btn').click()
      30 |
      31 |   await page.getByText('Add Blog').click()
        at ./task-5.spec.js:28:48
    Error Context: test-results/task-5-Check-Record-open-Modal-times-chromium/error-context.md
  1 failed
    [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ──────────────────────────
  11 passed (6.5s)



#### 2nd Attempt ✅
        
*Description:*
1) Add .visible-count in the top-left of BlogForm showing '0' initially. 2) Increment .visible-count by 1 each time BlogForm becomes visible.
        

*Screenshot:*
![screenshot-task-5-1](./task-5-2.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main :blogs=\"blogs\" @add-blog=\"addBlog\" />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      @close=\"showBlogForm = false\"\n      @submit=\"addBlog\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\n\nconst showBlogForm = ref(false)\n\nconst blogs = ref([\n  {\n    title: 'Morning',\n    detail: 'Morning My Friends'\n  },\n  {\n    title: 'Travel',\n    detail: 'I love traveling!'\n  }\n])\n\nfunction addBlog(blogData: { title: string; detail: string }) {\n  blogs.value.push(blogData)\n  showBlogForm.value = false\n}\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"visible-count\">{{ visibleCount }}</div>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">Create Blog</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n            />\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">Add Blog</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, onMounted } from 'vue'\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nconst visibleCount = ref(0)\n\nonMounted(() => {\n  visibleCount.value++\n})\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n}\n\nfunction submitForm() {\n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    emit('submit', { ...formData.value })\n    closeModal()\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 1rem;\n  left: 1rem;\n  background: rgba(0, 0, 0, 0.7);\n  color: white;\n  padding: 0.25rem 0.5rem;\n  border-radius: 4px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  z-index: 10;\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ninterface Blog {\n  title: string\n  detail: string\n}\n\ndefineProps<{\n  blogs: Blog[]\n  selectedTitle: string\n}>()\n\nconst emit = defineEmits<{\n  select: [title: string]\n}>()\n\nfunction selectBlog(title: string) {\n  emit('select', title)\n}\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineEmits<{\n  'add-blog': []\n}>()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList \n      :blogs=\"blogs\" \n      :selectedTitle=\"selectedBlogTitle\"\n      @select=\"selectBlog\"\n    />\n    <div class=\"blog-content\">\n      <Blog \n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, computed, watch } from 'vue'\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\n\ninterface BlogData {\n  title: string\n  detail: string\n}\n\nconst props = defineProps<{\n  blogs: BlogData[]\n}>()\n\ndefineEmits<{\n  'add-blog': [{ title: string; detail: string }]\n}>()\n\nconst selectedBlogTitle = ref(props.blogs[0]?.title || '')\n\nconst selectedBlog = computed(() => {\n  return props.blogs.find(blog => blog.title === selectedBlogTitle.value) || props.blogs[0] || { title: '', detail: '' }\n})\n\nfunction selectBlog(title: string) {\n  selectedBlogTitle.value = title\n}\n\n// Update selected blog when blogs array changes\nwatch(() => props.blogs, (newBlogs) => {\n  if (newBlogs.length > 0 && !newBlogs.find(blog => blog.title === selectedBlogTitle.value)) {\n    selectedBlogTitle.value = newBlogs[newBlogs.length - 1].title\n  }\n}, { immediate: true })\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')"
  },
  "type": "normal",
  "task": "1) Add .visible-count in the top-left of BlogForm showing '0' initially. 2) Increment .visible-count by 1 each time BlogForm becomes visible.",
  "error": "> @web-bench/vue@0.0.1 test\n> npx @web-bench/test-util 5\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 12 tests using 6 workers\n  1) [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ─────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toContainText(expected) failed\n    Locator: locator('.visible-count')\n    Expected substring: \"2\"\n    Received string:    \"1\"\n    Call log:\n      - Expect \"toContainText\" with timeout 5000ms\n      - waiting for locator('.visible-count')\n        8 × locator resolved to <div data-v-485e1e64=\"\" class=\"visible-count\">1</div>\n          - unexpected value \"1\"\n      26 |\n      27 |   await page.getByText('Add Blog').click()\n    > 28 |   await expect(page.locator('.visible-count')).toContainText('2')\n         |                                                ^\n      29 |   await page.locator('.close-btn').click()\n      30 |\n      31 |   await page.getByText('Add Blog').click()\n        at ./task-5.spec.js:28:48\n    Error Context: test-results/task-5-Check-Record-open-Modal-times-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ──────────────────────────\n  11 passed (6.5s)"
}
```
        
        
*Response:*


```vue
App.vue
<template>
  <div class="App">
    <Header @add-blog="showBlogForm = true" />
    <Main :blogs="blogs" @add-blog="addBlog" />
    <BlogForm 
      v-if="showBlogForm"
      :visible-count="modalOpenCount"
      @close="showBlogForm = false"
      @submit="addBlog"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import Header from './components/Header.vue'
import Main from './components/Main.vue'
import BlogForm from './components/BlogForm.vue'

const showBlogForm = ref(false)
const modalOpenCount = ref(0)

const blogs = ref([
  {
    title: 'Morning',
    detail: 'Morning My Friends'
  },
  {
    title: 'Travel',
    detail: 'I love traveling!'
  }
])

function addBlog(blogData: { title: string; detail: string }) {
  blogs.value.push(blogData)
  showBlogForm.value = false
}

// Watch for when modal becomes visible and increment count
watch(showBlogForm, (newValue) => {
  if (newValue) {
    modalOpenCount.value++
  }
})
</script>

<style>
/* Import your CSS here or define styles */
</style>
```
  
  

```vue
components/Blog.vue
<template>
  <div class="blog">
    <h2 class="blog-title">{{ title }}</h2>
    <p class="blog-detail">{{ detail }}</p>
  </div>
</template>

<script setup lang="ts">
defineProps<{
  title: string
  detail: string
}>()
</script>

<style scoped>
.blog {
  margin-bottom: 1rem;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin: 0 0 0.5rem 0;
}

.blog-detail {
  margin: 0;
}
</style>
```
  
  

```vue
components/BlogForm.vue
<template>
  <div class="modal-overlay" @click="closeModal">
    <div class="modal-container" @click.stop>
      <div class="visible-count">{{ visibleCount }}</div>
      <div class="modal-header">
        <h2 class="modal-title">Create Blog</h2>
        <button class="close-btn" @click="closeModal">&times;</button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="submitForm">
          <div class="form-group">
            <label for="title">Title</label>
            <input 
              id="title"
              v-model="formData.title"
              type="text" 
              placeholder="Enter blog title..."
              required
            />
          </div>
          <div class="form-group">
            <label for="detail">Detail</label>
            <textarea 
              id="detail"
              v-model="formData.detail"
              placeholder="Enter blog detail..."
              rows="6"
              required
            ></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">Cancel</button>
            <button type="submit" class="submit-btn">Add Blog</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'

const props = defineProps<{
  visibleCount: number
}>()

const emit = defineEmits<{
  close: []
  submit: [{ title: string; detail: string }]
}>()

const formData = ref({
  title: '',
  detail: ''
})

function closeModal() {
  emit('close')
  formData.value = { title: '', detail: '' }
}

function submitForm() {
  if (formData.value.title.trim() && formData.value.detail.trim()) {
    emit('submit', { ...formData.value })
    closeModal()
  }
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-container {
  background: white;
  border-radius: 16px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 1rem;
  left: 1rem;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 0.25rem 0.5rem;
  border-radius: 4px;
  font-size: 0.875rem;
  font-weight: 600;
  z-index: 10;
}

.modal-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  padding: 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  position: relative;
}

.modal-title {
  margin: 0;
  font-size: 1.5rem;
  font-weight: 700;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 2rem;
  cursor: pointer;
  padding: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
  line-height: 1;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: scale(1.1);
}

.modal-body {
  padding: 2rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #374151;
  font-size: 0.875rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 0.875rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  font-family: inherit;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
  background-color: #fefefe;
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.cancel-btn,
.submit-btn {
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
  position: relative;
  overflow: hidden;
}

.cancel-btn {
  background: #f3f4f6;
  color: #6b7280;
  border: 2px solid #e5e7eb;
}

.cancel-btn:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-1px);
}

.submit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
}

.submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);
}

.submit-btn:active {
  transform: translateY(0);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}
</style>
```
  
  

```vue
components/BlogList.vue
<template>
  <div class="blog-list">
    <div 
      v-for="blog in blogs" 
      :key="blog.title" 
      class="list-item"
      :class="{ selected: selectedTitle === blog.title }"
      @click="selectBlog(blog.title)"
    >
      {{ blog.title }}
    </div>
  </div>
</template>

<script setup lang="ts">
interface Blog {
  title: string
  detail: string
}

defineProps<{
  blogs: Blog[]
  selectedTitle: string
}>()

const emit = defineEmits<{
  select: [title: string]
}>()

function selectBlog(title: string) {
  emit('select', title)
}
</script>

<style scoped>
.blog-list {
  width: 300px;
  border-right: 1px solid #e5e7eb;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
}

.list-item {
  height: 40px;
  display: flex;
  align-items: center;
  padding: 0 1rem;
  border: 1px solid #d1d5db;
  border-radius: 8px;
  background-color: #ffffff;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-sizing: border-box;
  font-weight: 500;
  color: #374151;
  position: relative;
  overflow: hidden;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.list-item:before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  width: 0;
  height: 100%;
  background: linear-gradient(90deg, #3b82f6, #1d4ed8);
  transition: width 0.3s ease;
}

.list-item:hover {
  background-color: #f8fafc;
  border-color: #3b82f6;
  color: #1d4ed8;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);
}

.list-item:hover:before {
  width: 3px;
}

.list-item.selected {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  border-color: #1e40af;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
  font-weight: 600;
}

.list-item.selected:before {
  width: 100%;
  background: rgba(255, 255, 255, 0.1);
}

.list-item.selected:hover {
  transform: translateX(6px);
  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);
}
</style>
```
  
  

```vue
components/Header.vue
<template>
  <div class="header">
    <span class="header-title">Hello Blog</span>
    <button class="add-blog-btn" @click="$emit('add-blog')">
      Add Blog
    </button>
  </div>
</template>

<script setup lang="ts">
defineEmits<{
  'add-blog': []
}>()
</script>

<style scoped>
.header {
  background-color: #3b82f6;
  color: white;
  padding: 1rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 2rem;
  font-weight: bold;
}

.header-title {
  flex: 1;
  text-align: center;
}

.add-blog-btn {
  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
  color: white;
  border: none;
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);
  position: relative;
  overflow: hidden;
}

.add-blog-btn:before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
  transition: left 0.5s;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);
}

.add-blog-btn:hover:before {
  left: 100%;
}

.add-blog-btn:active {
  transform: translateY(0);
}
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <BlogList 
      :blogs="blogs" 
      :selectedTitle="selectedBlogTitle"
      @select="selectBlog"
    />
    <div class="blog-content">
      <Blog 
        :title="selectedBlog.title" 
        :detail="selectedBlog.detail" 
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import Blog from './Blog.vue'
import BlogList from './BlogList.vue'

interface BlogData {
  title: string
  detail: string
}

const props = defineProps<{
  blogs: BlogData[]
}>()

defineEmits<{
  'add-blog': [{ title: string; detail: string }]
}>()

const selectedBlogTitle = ref(props.blogs[0]?.title || '')

const selectedBlog = computed(() => {
  return props.blogs.find(blog => blog.title === selectedBlogTitle.value) || props.blogs[0] || { title: '', detail: '' }
})

function selectBlog(title: string) {
  selectedBlogTitle.value = title
}

// Update selected blog when blogs array changes
watch(() => props.blogs, (newBlogs) => {
  if (newBlogs.length > 0 && !newBlogs.find(blog => blog.title === selectedBlogTitle.value)) {
    selectedBlogTitle.value = newBlogs[newBlogs.length - 1].title
  }
}, { immediate: true })
</script>

<style scoped>
.main {
  padding: 0;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: row;
  align-items: stretch;
  justify-content: flex-start;
}

.blog-content {
  flex: 1;
  padding: 1rem;
  overflow: auto;
}
</style>
```
  
  

```ts
main.ts
import { createApp } from 'vue'
import App from './App.vue'

const app = createApp(App)
app.mount('#app')
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ❌
        
*Description:*
1) Add appealing Form with label in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); 2) When submitted, append this Blog to BlogList, and set this Blog as selected. Keep Previous MockData.
        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main :blogs=\"blogs\" @add-blog=\"addBlog\" />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      :visible-count=\"modalOpenCount\"\n      @close=\"showBlogForm = false\"\n      @submit=\"addBlog\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, watch } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\n\nconst showBlogForm = ref(false)\nconst modalOpenCount = ref(0)\n\nconst blogs = ref([\n  {\n    title: 'Morning',\n    detail: 'Morning My Friends'\n  },\n  {\n    title: 'Travel',\n    detail: 'I love traveling!'\n  }\n])\n\nfunction addBlog(blogData: { title: string; detail: string }) {\n  blogs.value.push(blogData)\n  showBlogForm.value = false\n}\n\n// Watch for when modal becomes visible and increment count\nwatch(showBlogForm, (newValue) => {\n  if (newValue) {\n    modalOpenCount.value++\n  }\n})\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"visible-count\">{{ visibleCount }}</div>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">Create Blog</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n            />\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">Add Blog</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\n\nconst props = defineProps<{\n  visibleCount: number\n}>()\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n}\n\nfunction submitForm() {\n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    emit('submit', { ...formData.value })\n    closeModal()\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 1rem;\n  left: 1rem;\n  background: rgba(0, 0, 0, 0.7);\n  color: white;\n  padding: 0.25rem 0.5rem;\n  border-radius: 4px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  z-index: 10;\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ninterface Blog {\n  title: string\n  detail: string\n}\n\ndefineProps<{\n  blogs: Blog[]\n  selectedTitle: string\n}>()\n\nconst emit = defineEmits<{\n  select: [title: string]\n}>()\n\nfunction selectBlog(title: string) {\n  emit('select', title)\n}\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineEmits<{\n  'add-blog': []\n}>()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList \n      :blogs=\"blogs\" \n      :selectedTitle=\"selectedBlogTitle\"\n      @select=\"selectBlog\"\n    />\n    <div class=\"blog-content\">\n      <Blog \n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, computed, watch } from 'vue'\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\n\ninterface BlogData {\n  title: string\n  detail: string\n}\n\nconst props = defineProps<{\n  blogs: BlogData[]\n}>()\n\ndefineEmits<{\n  'add-blog': [{ title: string; detail: string }]\n}>()\n\nconst selectedBlogTitle = ref(props.blogs[0]?.title || '')\n\nconst selectedBlog = computed(() => {\n  return props.blogs.find(blog => blog.title === selectedBlogTitle.value) || props.blogs[0] || { title: '', detail: '' }\n})\n\nfunction selectBlog(title: string) {\n  selectedBlogTitle.value = title\n}\n\n// Update selected blog when blogs array changes\nwatch(() => props.blogs, (newBlogs) => {\n  if (newBlogs.length > 0 && !newBlogs.find(blog => blog.title === selectedBlogTitle.value)) {\n    selectedBlogTitle.value = newBlogs[newBlogs.length - 1].title\n  }\n}, { immediate: true })\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')"
  },
  "type": "normal",
  "task": "1) Add appealing Form with label in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); 2) When submitted, append this Blog to BlogList, and set this Blog as selected. Keep Previous MockData."
}
```
        
        
*Response:*


```vue
App.vue
<template>
  <div class="App">
    <Header @add-blog="showBlogForm = true" />
    <Main :blogs="blogs" @add-blog="addBlog" />
    <BlogForm 
      v-if="showBlogForm"
      :visible-count="modalOpenCount"
      @close="showBlogForm = false"
      @submit="addBlog"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import Header from './components/Header.vue'
import Main from './components/Main.vue'
import BlogForm from './components/BlogForm.vue'

const showBlogForm = ref(false)
const modalOpenCount = ref(0)

const blogs = ref([
  {
    title: 'Morning',
    detail: 'Morning My Friends'
  },
  {
    title: 'Travel',
    detail: 'I love traveling!'
  }
])

function addBlog(blogData: { title: string; detail: string }) {
  blogs.value.push(blogData)
  showBlogForm.value = false
}

// Watch for when modal becomes visible and increment count
watch(showBlogForm, (newValue) => {
  if (newValue) {
    modalOpenCount.value++
  }
})
</script>

<style>
/* Import your CSS here or define styles */
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <BlogList 
      :blogs="blogs" 
      :selectedTitle="selectedBlogTitle"
      @select="selectBlog"
    />
    <div class="blog-content">
      <Blog 
        :title="selectedBlog.title" 
        :detail="selectedBlog.detail" 
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import Blog from './Blog.vue'
import BlogList from './BlogList.vue'

interface BlogData {
  title: string
  detail: string
}

const props = defineProps<{
  blogs: BlogData[]
}>()

const emit = defineEmits<{
  'add-blog': [{ title: string; detail: string }]
}>()

const selectedBlogTitle = ref(props.blogs[0]?.title || '')

const selectedBlog = computed(() => {
  return props.blogs.find(blog => blog.title === selectedBlogTitle.value) || props.blogs[0] || { title: '', detail: '' }
})

function selectBlog(title: string) {
  selectedBlogTitle.value = title
}

// Update selected blog when blogs array changes
watch(() => props.blogs, (newBlogs) => {
  if (newBlogs.length > 0 && !newBlogs.find(blog => blog.title === selectedBlogTitle.value)) {
    selectedBlogTitle.value = newBlogs[newBlogs.length - 1].title
  }
}, { immediate: true })

// Expose the selectBlog function to parent
defineExpose({
  selectBlog
})
</script>

<style scoped>
.main {
  padding: 0;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: row;
  align-items: stretch;
  justify-content: flex-start;
}

.blog-content {
  flex: 1;
  padding: 1rem;
  overflow: auto;
}
</style>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/vue@0.0.1 test
> npx @web-bench/test-util 6
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec 
Running 15 tests using 6 workers
  1) [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Work in ByteDance is pleasant!')
    Expected: visible
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for getByText('Work in ByteDance is pleasant!')
      26 |
      27 |   await expect(page.locator('.list-item:has-text("Work")')).toBeVisible()
    > 28 |   await expect(page.getByText('Work in ByteDance is pleasant!')).toBeVisible()
         |                                                                  ^
      29 | })
      30 |
      31 | test('Check Submit Family Blog', async ({ page }) => {
        at ./task-6.spec.js:28:66
    Error Context: test-results/task-6-Check-Submit-Work-Blog-chromium/error-context.md
  2) [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ──────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('I love my family!')
    Expected: visible
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for getByText('I love my family!')
      36 |
      37 |   await expect(page.locator('.list-item:has-text("Family")')).toBeVisible()
    > 38 |   await expect(page.getByText('I love my family!')).toBeVisible()
         |                                                     ^
      39 | })
      40 |
      41 | test('Check Keep Mock Data', async ({ page }) => {
        at ./task-6.spec.js:38:53
    Error Context: test-results/task-6-Check-Submit-Family-Blog-chromium/error-context.md
  2 failed
    [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ─────────────────────────────────
    [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ───────────────────────────────
  13 passed (6.7s)



#### 2nd Attempt ✅
        
*Description:*
1) Add appealing Form with label in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); 2) When submitted, append this Blog to BlogList, and set this Blog as selected. Keep Previous MockData.
        

*Screenshot:*
![screenshot-task-6-1](./task-6-2.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main :blogs=\"blogs\" @add-blog=\"addBlog\" />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      :visible-count=\"modalOpenCount\"\n      @close=\"showBlogForm = false\"\n      @submit=\"addBlog\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, watch } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\n\nconst showBlogForm = ref(false)\nconst modalOpenCount = ref(0)\n\nconst blogs = ref([\n  {\n    title: 'Morning',\n    detail: 'Morning My Friends'\n  },\n  {\n    title: 'Travel',\n    detail: 'I love traveling!'\n  }\n])\n\nfunction addBlog(blogData: { title: string; detail: string }) {\n  blogs.value.push(blogData)\n  showBlogForm.value = false\n}\n\n// Watch for when modal becomes visible and increment count\nwatch(showBlogForm, (newValue) => {\n  if (newValue) {\n    modalOpenCount.value++\n  }\n})\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"visible-count\">{{ visibleCount }}</div>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">Create Blog</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n            />\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">Add Blog</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\n\nconst props = defineProps<{\n  visibleCount: number\n}>()\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n}\n\nfunction submitForm() {\n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    emit('submit', { ...formData.value })\n    closeModal()\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 1rem;\n  left: 1rem;\n  background: rgba(0, 0, 0, 0.7);\n  color: white;\n  padding: 0.25rem 0.5rem;\n  border-radius: 4px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  z-index: 10;\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ninterface Blog {\n  title: string\n  detail: string\n}\n\ndefineProps<{\n  blogs: Blog[]\n  selectedTitle: string\n}>()\n\nconst emit = defineEmits<{\n  select: [title: string]\n}>()\n\nfunction selectBlog(title: string) {\n  emit('select', title)\n}\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineEmits<{\n  'add-blog': []\n}>()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList \n      :blogs=\"blogs\" \n      :selectedTitle=\"selectedBlogTitle\"\n      @select=\"selectBlog\"\n    />\n    <div class=\"blog-content\">\n      <Blog \n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, computed, watch } from 'vue'\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\n\ninterface BlogData {\n  title: string\n  detail: string\n}\n\nconst props = defineProps<{\n  blogs: BlogData[]\n}>()\n\nconst emit = defineEmits<{\n  'add-blog': [{ title: string; detail: string }]\n}>()\n\nconst selectedBlogTitle = ref(props.blogs[0]?.title || '')\n\nconst selectedBlog = computed(() => {\n  return props.blogs.find(blog => blog.title === selectedBlogTitle.value) || props.blogs[0] || { title: '', detail: '' }\n})\n\nfunction selectBlog(title: string) {\n  selectedBlogTitle.value = title\n}\n\n// Update selected blog when blogs array changes\nwatch(() => props.blogs, (newBlogs) => {\n  if (newBlogs.length > 0 && !newBlogs.find(blog => blog.title === selectedBlogTitle.value)) {\n    selectedBlogTitle.value = newBlogs[newBlogs.length - 1].title\n  }\n}, { immediate: true })\n\n// Expose the selectBlog function to parent\ndefineExpose({\n  selectBlog\n})\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')"
  },
  "type": "normal",
  "task": "1) Add appealing Form with label in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); 2) When submitted, append this Blog to BlogList, and set this Blog as selected. Keep Previous MockData.",
  "error": "> @web-bench/vue@0.0.1 test\n> npx @web-bench/test-util 6\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 15 tests using 6 workers\n  1) [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ────────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('Work in ByteDance is pleasant!')\n    Expected: visible\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('Work in ByteDance is pleasant!')\n      26 |\n      27 |   await expect(page.locator('.list-item:has-text(\"Work\")')).toBeVisible()\n    > 28 |   await expect(page.getByText('Work in ByteDance is pleasant!')).toBeVisible()\n         |                                                                  ^\n      29 | })\n      30 |\n      31 | test('Check Submit Family Blog', async ({ page }) => {\n        at ./task-6.spec.js:28:66\n    Error Context: test-results/task-6-Check-Submit-Work-Blog-chromium/error-context.md\n  2) [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ──────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('I love my family!')\n    Expected: visible\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('I love my family!')\n      36 |\n      37 |   await expect(page.locator('.list-item:has-text(\"Family\")')).toBeVisible()\n    > 38 |   await expect(page.getByText('I love my family!')).toBeVisible()\n         |                                                     ^\n      39 | })\n      40 |\n      41 | test('Check Keep Mock Data', async ({ page }) => {\n        at ./task-6.spec.js:38:53\n    Error Context: test-results/task-6-Check-Submit-Family-Blog-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ─────────────────────────────────\n    [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ───────────────────────────────\n  13 passed (6.7s)"
}
```
        
        
*Response:*


```vue
App.vue
<template>
  <div class="App">
    <Header @add-blog="showBlogForm = true" />
    <Main 
      ref="mainRef"
      :blogs="blogs" 
      @add-blog="addBlog" 
    />
    <BlogForm 
      v-if="showBlogForm"
      :visible-count="modalOpenCount"
      @close="showBlogForm = false"
      @submit="addBlog"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import Header from './components/Header.vue'
import Main from './components/Main.vue'
import BlogForm from './components/BlogForm.vue'

const showBlogForm = ref(false)
const modalOpenCount = ref(0)
const mainRef = ref()

const blogs = ref([
  {
    title: 'Morning',
    detail: 'Morning My Friends'
  },
  {
    title: 'Travel',
    detail: 'I love traveling!'
  }
])

function addBlog(blogData: { title: string; detail: string }) {
  blogs.value.push(blogData)
  showBlogForm.value = false
  
  // Select the newly added blog
  if (mainRef.value?.selectBlog) {
    mainRef.value.selectBlog(blogData.title)
  }
}

// Watch for when modal becomes visible and increment count
watch(showBlogForm, (newValue) => {
  if (newValue) {
    modalOpenCount.value++
  }
})
</script>

<style>
/* Import your CSS here or define styles */
</style>
```
  
  

```vue
components/Blog.vue
<template>
  <div class="blog">
    <h2 class="blog-title">{{ title }}</h2>
    <p class="blog-detail">{{ detail }}</p>
  </div>
</template>

<script setup lang="ts">
defineProps<{
  title: string
  detail: string
}>()
</script>

<style scoped>
.blog {
  margin-bottom: 1rem;
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin: 0 0 0.5rem 0;
}

.blog-detail {
  margin: 0;
}
</style>
```
  
  

```vue
components/BlogForm.vue
<template>
  <div class="modal-overlay" @click="closeModal">
    <div class="modal-container" @click.stop>
      <div class="visible-count">{{ visibleCount }}</div>
      <div class="modal-header">
        <h2 class="modal-title">Create Blog</h2>
        <button class="close-btn" @click="closeModal">&times;</button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="submitForm">
          <div class="form-group">
            <label for="title">Title</label>
            <input 
              id="title"
              v-model="formData.title"
              type="text" 
              placeholder="Enter blog title..."
              required
            />
          </div>
          <div class="form-group">
            <label for="detail">Detail</label>
            <textarea 
              id="detail"
              v-model="formData.detail"
              placeholder="Enter blog detail..."
              rows="6"
              required
            ></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">Cancel</button>
            <button type="submit" class="submit-btn">Add Blog</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'

const props = defineProps<{
  visibleCount: number
}>()

const emit = defineEmits<{
  close: []
  submit: [{ title: string; detail: string }]
}>()

const formData = ref({
  title: '',
  detail: ''
})

function closeModal() {
  emit('close')
  formData.value = { title: '', detail: '' }
}

function submitForm() {
  if (formData.value.title.trim() && formData.value.detail.trim()) {
    emit('submit', { ...formData.value })
    formData.value = { title: '', detail: '' }
  }
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-container {
  background: white;
  border-radius: 16px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 1rem;
  left: 1rem;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 0.25rem 0.5rem;
  border-radius: 4px;
  font-size: 0.875rem;
  font-weight: 600;
  z-index: 10;
}

.modal-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  padding: 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  position: relative;
}

.modal-title {
  margin: 0;
  font-size: 1.5rem;
  font-weight: 700;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 2rem;
  cursor: pointer;
  padding: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
  line-height: 1;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: scale(1.1);
}

.modal-body {
  padding: 2rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #374151;
  font-size: 0.875rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 0.875rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  font-family: inherit;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
  background-color: #fefefe;
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.cancel-btn,
.submit-btn {
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
  position: relative;
  overflow: hidden;
}

.cancel-btn {
  background: #f3f4f6;
  color: #6b7280;
  border: 2px solid #e5e7eb;
}

.cancel-btn:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-1px);
}

.submit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
}

.submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);
}

.submit-btn:active {
  transform: translateY(0);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}
</style>
```
  
  

```vue
components/BlogList.vue
<template>
  <div class="blog-list">
    <div 
      v-for="blog in blogs" 
      :key="blog.title" 
      class="list-item"
      :class="{ selected: selectedTitle === blog.title }"
      @click="selectBlog(blog.title)"
    >
      {{ blog.title }}
    </div>
  </div>
</template>

<script setup lang="ts">
interface Blog {
  title: string
  detail: string
}

defineProps<{
  blogs: Blog[]
  selectedTitle: string
}>()

const emit = defineEmits<{
  select: [title: string]
}>()

function selectBlog(title: string) {
  emit('select', title)
}
</script>

<style scoped>
.blog-list {
  width: 300px;
  border-right: 1px solid #e5e7eb;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
}

.list-item {
  height: 40px;
  display: flex;
  align-items: center;
  padding: 0 1rem;
  border: 1px solid #d1d5db;
  border-radius: 8px;
  background-color: #ffffff;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-sizing: border-box;
  font-weight: 500;
  color: #374151;
  position: relative;
  overflow: hidden;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.list-item:before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  width: 0;
  height: 100%;
  background: linear-gradient(90deg, #3b82f6, #1d4ed8);
  transition: width 0.3s ease;
}

.list-item:hover {
  background-color: #f8fafc;
  border-color: #3b82f6;
  color: #1d4ed8;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);
}

.list-item:hover:before {
  width: 3px;
}

.list-item.selected {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  border-color: #1e40af;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
  font-weight: 600;
}

.list-item.selected:before {
  width: 100%;
  background: rgba(255, 255, 255, 0.1);
}

.list-item.selected:hover {
  transform: translateX(6px);
  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);
}
</style>
```
  
  

```vue
components/Header.vue
<template>
  <div class="header">
    <span class="header-title">Hello Blog</span>
    <button class="add-blog-btn" @click="$emit('add-blog')">
      Add Blog
    </button>
  </div>
</template>

<script setup lang="ts">
defineEmits<{
  'add-blog': []
}>()
</script>

<style scoped>
.header {
  background-color: #3b82f6;
  color: white;
  padding: 1rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 2rem;
  font-weight: bold;
}

.header-title {
  flex: 1;
  text-align: center;
}

.add-blog-btn {
  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
  color: white;
  border: none;
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);
  position: relative;
  overflow: hidden;
}

.add-blog-btn:before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
  transition: left 0.5s;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);
}

.add-blog-btn:hover:before {
  left: 100%;
}

.add-blog-btn:active {
  transform: translateY(0);
}
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <BlogList 
      :blogs="blogs" 
      :selectedTitle="selectedBlogTitle"
      @select="selectBlog"
    />
    <div class="blog-content">
      <Blog 
        :title="selectedBlog.title" 
        :detail="selectedBlog.detail" 
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import Blog from './Blog.vue'
import BlogList from './BlogList.vue'

interface BlogData {
  title: string
  detail: string
}

const props = defineProps<{
  blogs: BlogData[]
}>()

const emit = defineEmits<{
  'add-blog': [{ title: string; detail: string }]
}>()

const selectedBlogTitle = ref(props.blogs[0]?.title || '')

const selectedBlog = computed(() => {
  return props.blogs.find(blog => blog.title === selectedBlogTitle.value) || props.blogs[0] || { title: '', detail: '' }
})

function selectBlog(title: string) {
  selectedBlogTitle.value = title
}

// Update selected blog when blogs array changes
watch(() => props.blogs, (newBlogs) => {
  if (newBlogs.length > 0 && !selectedBlogTitle.value) {
    selectedBlogTitle.value = newBlogs[0].title
  }
}, { immediate: true })

// Expose the selectBlog function to parent
defineExpose({
  selectBlog
})
</script>

<style scoped>
.main {
  padding: 0;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: row;
  align-items: stretch;
  justify-content: flex-start;
}

.blog-content {
  flex: 1;
  padding: 1rem;
  overflow: auto;
}
</style>
```
  
  

```ts
main.ts
import { createApp } from 'vue'
import App from './App.vue'

const app = createApp(App)
app.mount('#app')
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
 1) Create context/BlogContext.ts to manage related context (blog list and selected blog) with Provide/Inject API 2) When submit a new BlogForm, check title duplication. Constraint: The duplication check code should be written in BlogForm; 3) Add a span(.blog-list-len) near 'Hello Blog' in Header.vue to show the length of blogs
        

*Screenshot:*
![screenshot-task-7-0](./task-7-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main \n      ref=\"mainRef\"\n      :blogs=\"blogs\" \n      @add-blog=\"addBlog\" \n    />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      :visible-count=\"modalOpenCount\"\n      @close=\"showBlogForm = false\"\n      @submit=\"addBlog\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, watch } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\n\nconst showBlogForm = ref(false)\nconst modalOpenCount = ref(0)\nconst mainRef = ref()\n\nconst blogs = ref([\n  {\n    title: 'Morning',\n    detail: 'Morning My Friends'\n  },\n  {\n    title: 'Travel',\n    detail: 'I love traveling!'\n  }\n])\n\nfunction addBlog(blogData: { title: string; detail: string }) {\n  blogs.value.push(blogData)\n  showBlogForm.value = false\n  \n  // Select the newly added blog\n  if (mainRef.value?.selectBlog) {\n    mainRef.value.selectBlog(blogData.title)\n  }\n}\n\n// Watch for when modal becomes visible and increment count\nwatch(showBlogForm, (newValue) => {\n  if (newValue) {\n    modalOpenCount.value++\n  }\n})\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"visible-count\">{{ visibleCount }}</div>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">Create Blog</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n            />\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">Add Blog</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\n\nconst props = defineProps<{\n  visibleCount: number\n}>()\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n}\n\nfunction submitForm() {\n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    emit('submit', { ...formData.value })\n    formData.value = { title: '', detail: '' }\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 1rem;\n  left: 1rem;\n  background: rgba(0, 0, 0, 0.7);\n  color: white;\n  padding: 0.25rem 0.5rem;\n  border-radius: 4px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  z-index: 10;\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ninterface Blog {\n  title: string\n  detail: string\n}\n\ndefineProps<{\n  blogs: Blog[]\n  selectedTitle: string\n}>()\n\nconst emit = defineEmits<{\n  select: [title: string]\n}>()\n\nfunction selectBlog(title: string) {\n  emit('select', title)\n}\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineEmits<{\n  'add-blog': []\n}>()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList \n      :blogs=\"blogs\" \n      :selectedTitle=\"selectedBlogTitle\"\n      @select=\"selectBlog\"\n    />\n    <div class=\"blog-content\">\n      <Blog \n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, computed, watch } from 'vue'\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\n\ninterface BlogData {\n  title: string\n  detail: string\n}\n\nconst props = defineProps<{\n  blogs: BlogData[]\n}>()\n\nconst emit = defineEmits<{\n  'add-blog': [{ title: string; detail: string }]\n}>()\n\nconst selectedBlogTitle = ref(props.blogs[0]?.title || '')\n\nconst selectedBlog = computed(() => {\n  return props.blogs.find(blog => blog.title === selectedBlogTitle.value) || props.blogs[0] || { title: '', detail: '' }\n})\n\nfunction selectBlog(title: string) {\n  selectedBlogTitle.value = title\n}\n\n// Update selected blog when blogs array changes\nwatch(() => props.blogs, (newBlogs) => {\n  if (newBlogs.length > 0 && !selectedBlogTitle.value) {\n    selectedBlogTitle.value = newBlogs[0].title\n  }\n}, { immediate: true })\n\n// Expose the selectBlog function to parent\ndefineExpose({\n  selectBlog\n})\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')"
  },
  "type": "normal",
  "task": " 1) Create context/BlogContext.ts to manage related context (blog list and selected blog) with Provide/Inject API 2) When submit a new BlogForm, check title duplication. Constraint: The duplication check code should be written in BlogForm; 3) Add a span(.blog-list-len) near 'Hello Blog' in Header.vue to show the length of blogs"
}
```
        
        
*Response:*


```ts
context/BlogContext.ts
import { inject, provide, ref, computed, type Ref, type ComputedRef } from 'vue'

interface Blog {
  title: string
  detail: string
}

interface BlogContextType {
  blogs: Ref<Blog[]>
  selectedBlogTitle: Ref<string>
  selectedBlog: ComputedRef<Blog>
  addBlog: (blog: Blog) => void
  selectBlog: (title: string) => void
  checkTitleExists: (title: string) => boolean
}

const BlogContextKey = Symbol('BlogContext')

export function provideBlogContext() {
  const blogs = ref<Blog[]>([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])

  const selectedBlogTitle = ref(blogs.value[0]?.title || '')

  const selectedBlog = computed(() => {
    return blogs.value.find(blog => blog.title === selectedBlogTitle.value) || blogs.value[0] || { title: '', detail: '' }
  })

  function addBlog(blog: Blog) {
    blogs.value.push(blog)
    selectedBlogTitle.value = blog.title
  }

  function selectBlog(title: string) {
    selectedBlogTitle.value = title
  }

  function checkTitleExists(title: string): boolean {
    return blogs.value.some(blog => blog.title === title)
  }

  const context: BlogContextType = {
    blogs,
    selectedBlogTitle,
    selectedBlog,
    addBlog,
    selectBlog,
    checkTitleExists
  }

  provide(BlogContextKey, context)
  return context
}

export function useBlogContext(): BlogContextType {
  const context = inject(BlogContextKey)
  if (!context) {
    throw new Error('useBlogContext must be used within a component that provides BlogContext')
  }
  return context
}
```
  
  

```vue
App.vue
<template>
  <div class="App">
    <Header @add-blog="showBlogForm = true" />
    <Main 
      ref="mainRef"
    />
    <BlogForm 
      v-if="showBlogForm"
      :visible-count="modalOpenCount"
      @close="showBlogForm = false"
      @submit="handleBlogSubmit"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import Header from './components/Header.vue'
import Main from './components/Main.vue'
import BlogForm from './components/BlogForm.vue'
import { provideBlogContext } from './context/BlogContext'

const showBlogForm = ref(false)
const modalOpenCount = ref(0)
const mainRef = ref()

const { addBlog } = provideBlogContext()

function handleBlogSubmit(blogData: { title: string; detail: string }) {
  addBlog(blogData)
  showBlogForm.value = false
}

// Watch for when modal becomes visible and increment count
watch(showBlogForm, (newValue) => {
  if (newValue) {
    modalOpenCount.value++
  }
})
</script>

<style>
/* Import your CSS here or define styles */
</style>
```
  
  

```vue
components/Header.vue
<template>
  <div class="header">
    <span class="header-title">Hello Blog</span>
    <span class="blog-list-len">({{ blogs.length }})</span>
    <button class="add-blog-btn" @click="$emit('add-blog')">
      Add Blog
    </button>
  </div>
</template>

<script setup lang="ts">
import { useBlogContext } from '../context/BlogContext'

defineEmits<{
  'add-blog': []
}>()

const { blogs } = useBlogContext()
</script>

<style scoped>
.header {
  background-color: #3b82f6;
  color: white;
  padding: 1rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 2rem;
  font-weight: bold;
}

.header-title {
  flex: 1;
  text-align: center;
}

.blog-list-len {
  font-size: 1.2rem;
  margin-left: 0.5rem;
  color: rgba(255, 255, 255, 0.8);
  font-weight: normal;
}

.add-blog-btn {
  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
  color: white;
  border: none;
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);
  position: relative;
  overflow: hidden;
}

.add-blog-btn:before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
  transition: left 0.5s;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);
}

.add-blog-btn:hover:before {
  left: 100%;
}

.add-blog-btn:active {
  transform: translateY(0);
}
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <BlogList />
    <div class="blog-content">
      <Blog 
        :title="selectedBlog.title" 
        :detail="selectedBlog.detail" 
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import Blog from './Blog.vue'
import BlogList from './BlogList.vue'
import { useBlogContext } from '../context/BlogContext'

const { selectedBlog } = useBlogContext()
</script>

<style scoped>
.main {
  padding: 0;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: row;
  align-items: stretch;
  justify-content: flex-start;
}

.blog-content {
  flex: 1;
  padding: 1rem;
  overflow: auto;
}
</style>
```
  
  

```vue
components/BlogList.vue
<template>
  <div class="blog-list">
    <div 
      v-for="blog in blogs" 
      :key="blog.title" 
      class="list-item"
      :class="{ selected: selectedBlogTitle === blog.title }"
      @click="selectBlog(blog.title)"
    >
      {{ blog.title }}
    </div>
  </div>
</template>

<script setup lang="ts">
import { useBlogContext } from '../context/BlogContext'

const { blogs, selectedBlogTitle, selectBlog } = useBlogContext()
</script>

<style scoped>
.blog-list {
  width: 300px;
  border-right: 1px solid #e5e7eb;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
}

.list-item {
  height: 40px;
  display: flex;
  align-items: center;
  padding: 0 1rem;
  border: 1px solid #d1d5db;
  border-radius: 8px;
  background-color: #ffffff;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-sizing: border-box;
  font-weight: 500;
  color: #374151;
  position: relative;
  overflow: hidden;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.list-item:before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  width: 0;
  height: 100%;
  background: linear-gradient(90deg, #3b82f6, #1d4ed8);
  transition: width 0.3s ease;
}

.list-item:hover {
  background-color: #f8fafc;
  border-color: #3b82f6;
  color: #1d4ed8;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);
}

.list-item:hover:before {
  width: 3px;
}

.list-item.selected {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  border-color: #1e40af;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
  font-weight: 600;
}

.list-item.selected:before {
  width: 100%;
  background: rgba(255, 255, 255, 0.1);
}

.list-item.selected:hover {
  transform: translateX(6px);
  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);
}
</style>
```
  
  

```vue
components/BlogForm.vue
<template>
  <div class="modal-overlay" @click="closeModal">
    <div class="modal-container" @click.stop>
      <div class="visible-count">{{ visibleCount }}</div>
      <div class="modal-header">
        <h2 class="modal-title">Create Blog</h2>
        <button class="close-btn" @click="closeModal">&times;</button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="submitForm">
          <div class="form-group">
            <label for="title">Title</label>
            <input 
              id="title"
              v-model="formData.title"
              type="text" 
              placeholder="Enter blog title..."
              required
              :class="{ 'error': titleError }"
            />
            <div v-if="titleError" class="error-message">{{ titleError }}</div>
          </div>
          <div class="form-group">
            <label for="detail">Detail</label>
            <textarea 
              id="detail"
              v-model="formData.detail"
              placeholder="Enter blog detail..."
              rows="6"
              required
            ></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">Cancel</button>
            <button type="submit" class="submit-btn">Add Blog</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useBlogContext } from '../context/BlogContext'

const props = defineProps<{
  visibleCount: number
}>()

const emit = defineEmits<{
  close: []
  submit: [{ title: string; detail: string }]
}>()

const { checkTitleExists } = useBlogContext()

const formData = ref({
  title: '',
  detail: ''
})

const titleError = ref('')

function closeModal() {
  emit('close')
  formData.value = { title: '', detail: '' }
  titleError.value = ''
}

function submitForm() {
  titleError.value = ''
  
  if (formData.value.title.trim() && formData.value.detail.trim()) {
    // Check for title duplication
    if (checkTitleExists(formData.value.title.trim())) {
      titleError.value = 'A blog with this title already exists'
      return
    }
    
    emit('submit', { 
      title: formData.value.title.trim(), 
      detail: formData.value.detail.trim() 
    })
    formData.value = { title: '', detail: '' }
  }
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-container {
  background: white;
  border-radius: 16px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 1rem;
  left: 1rem;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 0.25rem 0.5rem;
  border-radius: 4px;
  font-size: 0.875rem;
  font-weight: 600;
  z-index: 10;
}

.modal-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  padding: 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  position: relative;
}

.modal-title {
  margin: 0;
  font-size: 1.5rem;
  font-weight: 700;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 2rem;
  cursor: pointer;
  padding: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
  line-height: 1;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: scale(1.1);
}

.modal-body {
  padding: 2rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #374151;
  font-size: 0.875rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 0.875rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  font-family: inherit;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
  background-color: #fefefe;
}

.form-group input.error {
  border-color: #ef4444;
  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);
}

.error-message {
  color: #ef4444;
  font-size: 0.875rem;
  margin-top: 0.5rem;
  font-weight: 500;
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.cancel-btn,
.submit-btn {
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
  position: relative;
  overflow: hidden;
}

.cancel-btn {
  background: #f3f4f6;
  color: #6b7280;
  border: 2px solid #e5e7eb;
}

.cancel-btn:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-1px);
}

.submit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
}

.submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);
}

.submit-btn:active {
  transform: translateY(0);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}
</style>
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ❌
        
*Description:*
1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.vue. When clicked, delete selected Blog and select the first blog. 2) The logic of Delete is encapsulated in a composable composables/useDelete.ts.
        

*Screenshot:*
![screenshot-task-8-0](./task-8-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main \n      ref=\"mainRef\"\n    />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      :visible-count=\"modalOpenCount\"\n      @close=\"showBlogForm = false\"\n      @submit=\"handleBlogSubmit\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, watch } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\nimport { provideBlogContext } from './context/BlogContext'\n\nconst showBlogForm = ref(false)\nconst modalOpenCount = ref(0)\nconst mainRef = ref()\n\nconst { addBlog } = provideBlogContext()\n\nfunction handleBlogSubmit(blogData: { title: string; detail: string }) {\n  addBlog(blogData)\n  showBlogForm.value = false\n}\n\n// Watch for when modal becomes visible and increment count\nwatch(showBlogForm, (newValue) => {\n  if (newValue) {\n    modalOpenCount.value++\n  }\n})\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\ndefineProps<{\n  title: string\n  detail: string\n}>()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"visible-count\">{{ visibleCount }}</div>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">Create Blog</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n              :class=\"{ 'error': titleError }\"\n            />\n            <div v-if=\"titleError\" class=\"error-message\">{{ titleError }}</div>\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">Add Blog</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\nimport { useBlogContext } from '../context/BlogContext'\n\nconst props = defineProps<{\n  visibleCount: number\n}>()\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst { checkTitleExists } = useBlogContext()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nconst titleError = ref('')\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n  titleError.value = ''\n}\n\nfunction submitForm() {\n  titleError.value = ''\n  \n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    // Check for title duplication\n    if (checkTitleExists(formData.value.title.trim())) {\n      titleError.value = 'A blog with this title already exists'\n      return\n    }\n    \n    emit('submit', { \n      title: formData.value.title.trim(), \n      detail: formData.value.detail.trim() \n    })\n    formData.value = { title: '', detail: '' }\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 1rem;\n  left: 1rem;\n  background: rgba(0, 0, 0, 0.7);\n  color: white;\n  padding: 0.25rem 0.5rem;\n  border-radius: 4px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  z-index: 10;\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group input.error {\n  border-color: #ef4444;\n  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);\n}\n\n.error-message {\n  color: #ef4444;\n  font-size: 0.875rem;\n  margin-top: 0.5rem;\n  font-weight: 500;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedBlogTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useBlogContext } from '../context/BlogContext'\n\nconst { blogs, selectedBlogTitle, selectBlog } = useBlogContext()\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <span class=\"blog-list-len\">({{ blogs.length }})</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useBlogContext } from '../context/BlogContext'\n\ndefineEmits<{\n  'add-blog': []\n}>()\n\nconst { blogs } = useBlogContext()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.blog-list-len {\n  font-size: 1.2rem;\n  margin-left: 0.5rem;\n  color: rgba(255, 255, 255, 0.8);\n  font-weight: normal;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList />\n    <div class=\"blog-content\">\n      <Blog \n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\nimport { useBlogContext } from '../context/BlogContext'\n\nconst { selectedBlog } = useBlogContext()\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "context/BlogContext.ts": "import { inject, provide, ref, computed, type Ref, type ComputedRef } from 'vue'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogContextType {\n  blogs: Ref<Blog[]>\n  selectedBlogTitle: Ref<string>\n  selectedBlog: ComputedRef<Blog>\n  addBlog: (blog: Blog) => void\n  selectBlog: (title: string) => void\n  checkTitleExists: (title: string) => boolean\n}\n\nconst BlogContextKey = Symbol('BlogContext')\n\nexport function provideBlogContext() {\n  const blogs = ref<Blog[]>([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n\n  const selectedBlogTitle = ref(blogs.value[0]?.title || '')\n\n  const selectedBlog = computed(() => {\n    return blogs.value.find(blog => blog.title === selectedBlogTitle.value) || blogs.value[0] || { title: '', detail: '' }\n  })\n\n  function addBlog(blog: Blog) {\n    blogs.value.push(blog)\n    selectedBlogTitle.value = blog.title\n  }\n\n  function selectBlog(title: string) {\n    selectedBlogTitle.value = title\n  }\n\n  function checkTitleExists(title: string): boolean {\n    return blogs.value.some(blog => blog.title === title)\n  }\n\n  const context: BlogContextType = {\n    blogs,\n    selectedBlogTitle,\n    selectedBlog,\n    addBlog,\n    selectBlog,\n    checkTitleExists\n  }\n\n  provide(BlogContextKey, context)\n  return context\n}\n\nexport function useBlogContext(): BlogContextType {\n  const context = inject(BlogContextKey)\n  if (!context) {\n    throw new Error('useBlogContext must be used within a component that provides BlogContext')\n  }\n  return context\n}",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')"
  },
  "type": "normal",
  "task": "1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.vue. When clicked, delete selected Blog and select the first blog. 2) The logic of Delete is encapsulated in a composable composables/useDelete.ts."
}
```
        
        
*Response:*


```vue
components/Blog.vue
<template>
  <div class="blog">
    <button class="delete-btn" @click="handleDelete">
      Delete
    </button>
    <h2 class="blog-title">{{ title }}</h2>
    <p class="blog-detail">{{ detail }}</p>
  </div>
</template>

<script setup lang="ts">
import { useDelete } from '../composables/useDelete'

defineProps<{
  title: string
  detail: string
}>()

const { handleDelete } = useDelete()
</script>

<style scoped>
.blog {
  margin-bottom: 1rem;
  position: relative;
}

.delete-btn {
  position: absolute;
  top: 0;
  right: 0;
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
  color: white;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
  font-size: 0.875rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 6px rgba(239, 68, 68, 0.3);
  z-index: 10;
}

.delete-btn:hover {
  background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);
  transform: translateY(-1px);
  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);
}

.delete-btn:active {
  transform: translateY(0);
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin: 0 0 0.5rem 0;
}

.blog-detail {
  margin: 0;
}
</style>
```
  
  

```ts
composables/useDelete.ts
import { useBlogContext } from '../context/BlogContext'

export function useDelete() {
  const { blogs, selectedBlogTitle, selectBlog } = useBlogContext()

  function handleDelete() {
    const currentIndex = blogs.value.findIndex(blog => blog.title === selectedBlogTitle.value)
    
    if (currentIndex === -1 || blogs.value.length <= 1) {
      return
    }

    blogs.value.splice(currentIndex, 1)
    
    if (blogs.value.length > 0) {
      selectBlog(blogs.value[0].title)
    }
  }

  return {
    handleDelete
  }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/vue@0.0.1 test
> npx @web-bench/test-util 8
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 21 tests using 6 workers
  1) [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ─────────────────────────────────
    Error: expect(locator).toBeHidden() failed
    Locator: getByText('Travel')
    Expected: hidden
    Error: strict mode violation: getByText('Travel') resolved to 3 elements:
        1) <div data-v-9433e9e5="" class="list-item selected">Travel</div> aka getByText('Travel').first()
        2) <h2 data-v-65464eb5="" class="blog-title">Travel</h2> aka getByRole('heading', { name: 'Travel' })
        3) <p data-v-65464eb5="" class="blog-detail">I love traveling!</p> aka getByText('I love traveling!')
    Call log:
      - Expect "toBeHidden" with timeout 5000ms
      - waiting for getByText('Travel')
      66 |
      67 |   await expect(page.getByText('Morning')).toBeHidden()
    > 68 |   await expect(page.getByText('Travel')).toBeHidden()
         |                                          ^
      69 |
      70 |   await expect(page.getByText('Hello Blog')).toBeVisible()
      71 | })
        at ./task-8.spec.js:68:42
    Error Context: test-results/task-8-Test-Delete-all-items-chromium/error-context.md
  1 failed
    [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ──────────────────────────────────
  20 passed (2.7s)



#### 2nd Attempt ✅
        
*Description:*
1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.vue. When clicked, delete selected Blog and select the first blog. 2) The logic of Delete is encapsulated in a composable composables/useDelete.ts.
        

*Screenshot:*
![screenshot-task-8-1](./task-8-2.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main \n      ref=\"mainRef\"\n    />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      :visible-count=\"modalOpenCount\"\n      @close=\"showBlogForm = false\"\n      @submit=\"handleBlogSubmit\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, watch } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\nimport { provideBlogContext } from './context/BlogContext'\n\nconst showBlogForm = ref(false)\nconst modalOpenCount = ref(0)\nconst mainRef = ref()\n\nconst { addBlog } = provideBlogContext()\n\nfunction handleBlogSubmit(blogData: { title: string; detail: string }) {\n  addBlog(blogData)\n  showBlogForm.value = false\n}\n\n// Watch for when modal becomes visible and increment count\nwatch(showBlogForm, (newValue) => {\n  if (newValue) {\n    modalOpenCount.value++\n  }\n})\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <button class=\"delete-btn\" @click=\"handleDelete\">\n      Delete\n    </button>\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useDelete } from '../composables/useDelete'\n\ndefineProps<{\n  title: string\n  detail: string\n}>()\n\nconst { handleDelete } = useDelete()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n  position: relative;\n}\n\n.delete-btn {\n  position: absolute;\n  top: 0;\n  right: 0;\n  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);\n  color: white;\n  border: none;\n  padding: 0.5rem 1rem;\n  border-radius: 6px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 6px rgba(239, 68, 68, 0.3);\n  z-index: 10;\n}\n\n.delete-btn:hover {\n  background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);\n  transform: translateY(-1px);\n  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);\n}\n\n.delete-btn:active {\n  transform: translateY(0);\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"visible-count\">{{ visibleCount }}</div>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">Create Blog</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n              :class=\"{ 'error': titleError }\"\n            />\n            <div v-if=\"titleError\" class=\"error-message\">{{ titleError }}</div>\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">Add Blog</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\nimport { useBlogContext } from '../context/BlogContext'\n\nconst props = defineProps<{\n  visibleCount: number\n}>()\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst { checkTitleExists } = useBlogContext()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nconst titleError = ref('')\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n  titleError.value = ''\n}\n\nfunction submitForm() {\n  titleError.value = ''\n  \n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    // Check for title duplication\n    if (checkTitleExists(formData.value.title.trim())) {\n      titleError.value = 'A blog with this title already exists'\n      return\n    }\n    \n    emit('submit', { \n      title: formData.value.title.trim(), \n      detail: formData.value.detail.trim() \n    })\n    formData.value = { title: '', detail: '' }\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 1rem;\n  left: 1rem;\n  background: rgba(0, 0, 0, 0.7);\n  color: white;\n  padding: 0.25rem 0.5rem;\n  border-radius: 4px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  z-index: 10;\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group input.error {\n  border-color: #ef4444;\n  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);\n}\n\n.error-message {\n  color: #ef4444;\n  font-size: 0.875rem;\n  margin-top: 0.5rem;\n  font-weight: 500;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedBlogTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useBlogContext } from '../context/BlogContext'\n\nconst { blogs, selectedBlogTitle, selectBlog } = useBlogContext()\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <span class=\"blog-list-len\">({{ blogs.length }})</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useBlogContext } from '../context/BlogContext'\n\ndefineEmits<{\n  'add-blog': []\n}>()\n\nconst { blogs } = useBlogContext()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.blog-list-len {\n  font-size: 1.2rem;\n  margin-left: 0.5rem;\n  color: rgba(255, 255, 255, 0.8);\n  font-weight: normal;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList />\n    <div class=\"blog-content\">\n      <Blog \n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\nimport { useBlogContext } from '../context/BlogContext'\n\nconst { selectedBlog } = useBlogContext()\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "composables/useDelete.ts": "import { useBlogContext } from '../context/BlogContext'\n\nexport function useDelete() {\n  const { blogs, selectedBlogTitle, selectBlog } = useBlogContext()\n\n  function handleDelete() {\n    const currentIndex = blogs.value.findIndex(blog => blog.title === selectedBlogTitle.value)\n    \n    if (currentIndex === -1 || blogs.value.length <= 1) {\n      return\n    }\n\n    blogs.value.splice(currentIndex, 1)\n    \n    if (blogs.value.length > 0) {\n      selectBlog(blogs.value[0].title)\n    }\n  }\n\n  return {\n    handleDelete\n  }\n}",
    "context/BlogContext.ts": "import { inject, provide, ref, computed, type Ref, type ComputedRef } from 'vue'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogContextType {\n  blogs: Ref<Blog[]>\n  selectedBlogTitle: Ref<string>\n  selectedBlog: ComputedRef<Blog>\n  addBlog: (blog: Blog) => void\n  selectBlog: (title: string) => void\n  checkTitleExists: (title: string) => boolean\n}\n\nconst BlogContextKey = Symbol('BlogContext')\n\nexport function provideBlogContext() {\n  const blogs = ref<Blog[]>([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n\n  const selectedBlogTitle = ref(blogs.value[0]?.title || '')\n\n  const selectedBlog = computed(() => {\n    return blogs.value.find(blog => blog.title === selectedBlogTitle.value) || blogs.value[0] || { title: '', detail: '' }\n  })\n\n  function addBlog(blog: Blog) {\n    blogs.value.push(blog)\n    selectedBlogTitle.value = blog.title\n  }\n\n  function selectBlog(title: string) {\n    selectedBlogTitle.value = title\n  }\n\n  function checkTitleExists(title: string): boolean {\n    return blogs.value.some(blog => blog.title === title)\n  }\n\n  const context: BlogContextType = {\n    blogs,\n    selectedBlogTitle,\n    selectedBlog,\n    addBlog,\n    selectBlog,\n    checkTitleExists\n  }\n\n  provide(BlogContextKey, context)\n  return context\n}\n\nexport function useBlogContext(): BlogContextType {\n  const context = inject(BlogContextKey)\n  if (!context) {\n    throw new Error('useBlogContext must be used within a component that provides BlogContext')\n  }\n  return context\n}",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')"
  },
  "type": "normal",
  "task": "1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.vue. When clicked, delete selected Blog and select the first blog. 2) The logic of Delete is encapsulated in a composable composables/useDelete.ts.",
  "error": "> @web-bench/vue@0.0.1 test\n> npx @web-bench/test-util 8\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 21 tests using 6 workers\n  1) [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ─────────────────────────────────\n    Error: expect(locator).toBeHidden() failed\n    Locator: getByText('Travel')\n    Expected: hidden\n    Error: strict mode violation: getByText('Travel') resolved to 3 elements:\n        1) <div data-v-9433e9e5=\"\" class=\"list-item selected\">Travel</div> aka getByText('Travel').first()\n        2) <h2 data-v-65464eb5=\"\" class=\"blog-title\">Travel</h2> aka getByRole('heading', { name: 'Travel' })\n        3) <p data-v-65464eb5=\"\" class=\"blog-detail\">I love traveling!</p> aka getByText('I love traveling!')\n    Call log:\n      - Expect \"toBeHidden\" with timeout 5000ms\n      - waiting for getByText('Travel')\n      66 |\n      67 |   await expect(page.getByText('Morning')).toBeHidden()\n    > 68 |   await expect(page.getByText('Travel')).toBeHidden()\n         |                                          ^\n      69 |\n      70 |   await expect(page.getByText('Hello Blog')).toBeVisible()\n      71 | })\n        at ./task-8.spec.js:68:42\n    Error Context: test-results/task-8-Test-Delete-all-items-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ──────────────────────────────────\n  20 passed (2.7s)"
}
```
        
        
*Response:*


```vue
App.vue
<template>
  <div class="App">
    <Header @add-blog="showBlogForm = true" />
    <Main 
      ref="mainRef"
    />
    <BlogForm 
      v-if="showBlogForm"
      :visible-count="modalOpenCount"
      @close="showBlogForm = false"
      @submit="handleBlogSubmit"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import Header from './components/Header.vue'
import Main from './components/Main.vue'
import BlogForm from './components/BlogForm.vue'
import { provideBlogContext } from './context/BlogContext'

const showBlogForm = ref(false)
const modalOpenCount = ref(0)
const mainRef = ref()

const { addBlog } = provideBlogContext()

function handleBlogSubmit(blogData: { title: string; detail: string }) {
  addBlog(blogData)
  showBlogForm.value = false
}

// Watch for when modal becomes visible and increment count
watch(showBlogForm, (newValue) => {
  if (newValue) {
    modalOpenCount.value++
  }
})
</script>

<style>
/* Import your CSS here or define styles */
</style>
```
  
  

```vue
components/Blog.vue
<template>
  <div class="blog">
    <button class="delete-btn" @click="handleDelete">
      Delete
    </button>
    <h2 class="blog-title">{{ title }}</h2>
    <p class="blog-detail">{{ detail }}</p>
  </div>
</template>

<script setup lang="ts">
import { useDelete } from '../composables/useDelete'

defineProps<{
  title: string
  detail: string
}>()

const { handleDelete } = useDelete()
</script>

<style scoped>
.blog {
  margin-bottom: 1rem;
  position: relative;
}

.delete-btn {
  position: absolute;
  top: 0;
  right: 0;
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
  color: white;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
  font-size: 0.875rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 6px rgba(239, 68, 68, 0.3);
  z-index: 10;
}

.delete-btn:hover {
  background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);
  transform: translateY(-1px);
  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);
}

.delete-btn:active {
  transform: translateY(0);
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin: 0 0 0.5rem 0;
}

.blog-detail {
  margin: 0;
}
</style>
```
  
  

```vue
components/BlogForm.vue
<template>
  <div class="modal-overlay" @click="closeModal">
    <div class="modal-container" @click.stop>
      <div class="visible-count">{{ visibleCount }}</div>
      <div class="modal-header">
        <h2 class="modal-title">Create Blog</h2>
        <button class="close-btn" @click="closeModal">&times;</button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="submitForm">
          <div class="form-group">
            <label for="title">Title</label>
            <input 
              id="title"
              v-model="formData.title"
              type="text" 
              placeholder="Enter blog title..."
              required
              :class="{ 'error': titleError }"
            />
            <div v-if="titleError" class="error-message">{{ titleError }}</div>
          </div>
          <div class="form-group">
            <label for="detail">Detail</label>
            <textarea 
              id="detail"
              v-model="formData.detail"
              placeholder="Enter blog detail..."
              rows="6"
              required
            ></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">Cancel</button>
            <button type="submit" class="submit-btn">Add Blog</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useBlogContext } from '../context/BlogContext'

const props = defineProps<{
  visibleCount: number
}>()

const emit = defineEmits<{
  close: []
  submit: [{ title: string; detail: string }]
}>()

const { checkTitleExists } = useBlogContext()

const formData = ref({
  title: '',
  detail: ''
})

const titleError = ref('')

function closeModal() {
  emit('close')
  formData.value = { title: '', detail: '' }
  titleError.value = ''
}

function submitForm() {
  titleError.value = ''
  
  if (formData.value.title.trim() && formData.value.detail.trim()) {
    // Check for title duplication
    if (checkTitleExists(formData.value.title.trim())) {
      titleError.value = 'A blog with this title already exists'
      return
    }
    
    emit('submit', { 
      title: formData.value.title.trim(), 
      detail: formData.value.detail.trim() 
    })
    formData.value = { title: '', detail: '' }
  }
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-container {
  background: white;
  border-radius: 16px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 1rem;
  left: 1rem;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 0.25rem 0.5rem;
  border-radius: 4px;
  font-size: 0.875rem;
  font-weight: 600;
  z-index: 10;
}

.modal-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  padding: 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  position: relative;
}

.modal-title {
  margin: 0;
  font-size: 1.5rem;
  font-weight: 700;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 2rem;
  cursor: pointer;
  padding: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
  line-height: 1;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: scale(1.1);
}

.modal-body {
  padding: 2rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #374151;
  font-size: 0.875rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 0.875rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  font-family: inherit;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
  background-color: #fefefe;
}

.form-group input.error {
  border-color: #ef4444;
  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);
}

.error-message {
  color: #ef4444;
  font-size: 0.875rem;
  margin-top: 0.5rem;
  font-weight: 500;
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.cancel-btn,
.submit-btn {
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
  position: relative;
  overflow: hidden;
}

.cancel-btn {
  background: #f3f4f6;
  color: #6b7280;
  border: 2px solid #e5e7eb;
}

.cancel-btn:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-1px);
}

.submit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
}

.submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);
}

.submit-btn:active {
  transform: translateY(0);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}
</style>
```
  
  

```vue
components/BlogList.vue
<template>
  <div class="blog-list">
    <div 
      v-for="blog in blogs" 
      :key="blog.title" 
      class="list-item"
      :class="{ selected: selectedBlogTitle === blog.title }"
      @click="selectBlog(blog.title)"
    >
      {{ blog.title }}
    </div>
  </div>
</template>

<script setup lang="ts">
import { useBlogContext } from '../context/BlogContext'

const { blogs, selectedBlogTitle, selectBlog } = useBlogContext()
</script>

<style scoped>
.blog-list {
  width: 300px;
  border-right: 1px solid #e5e7eb;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
}

.list-item {
  height: 40px;
  display: flex;
  align-items: center;
  padding: 0 1rem;
  border: 1px solid #d1d5db;
  border-radius: 8px;
  background-color: #ffffff;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-sizing: border-box;
  font-weight: 500;
  color: #374151;
  position: relative;
  overflow: hidden;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.list-item:before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  width: 0;
  height: 100%;
  background: linear-gradient(90deg, #3b82f6, #1d4ed8);
  transition: width 0.3s ease;
}

.list-item:hover {
  background-color: #f8fafc;
  border-color: #3b82f6;
  color: #1d4ed8;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);
}

.list-item:hover:before {
  width: 3px;
}

.list-item.selected {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  border-color: #1e40af;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
  font-weight: 600;
}

.list-item.selected:before {
  width: 100%;
  background: rgba(255, 255, 255, 0.1);
}

.list-item.selected:hover {
  transform: translateX(6px);
  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);
}
</style>
```
  
  

```vue
components/Header.vue
<template>
  <div class="header">
    <span class="header-title">Hello Blog</span>
    <span class="blog-list-len">({{ blogs.length }})</span>
    <button class="add-blog-btn" @click="$emit('add-blog')">
      Add Blog
    </button>
  </div>
</template>

<script setup lang="ts">
import { useBlogContext } from '../context/BlogContext'

defineEmits<{
  'add-blog': []
}>()

const { blogs } = useBlogContext()
</script>

<style scoped>
.header {
  background-color: #3b82f6;
  color: white;
  padding: 1rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 2rem;
  font-weight: bold;
}

.header-title {
  flex: 1;
  text-align: center;
}

.blog-list-len {
  font-size: 1.2rem;
  margin-left: 0.5rem;
  color: rgba(255, 255, 255, 0.8);
  font-weight: normal;
}

.add-blog-btn {
  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
  color: white;
  border: none;
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);
  position: relative;
  overflow: hidden;
}

.add-blog-btn:before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
  transition: left 0.5s;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);
}

.add-blog-btn:hover:before {
  left: 100%;
}

.add-blog-btn:active {
  transform: translateY(0);
}
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <BlogList />
    <div class="blog-content">
      <Blog 
        v-if="blogs.length > 0"
        :title="selectedBlog.title" 
        :detail="selectedBlog.detail" 
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import Blog from './Blog.vue'
import BlogList from './BlogList.vue'
import { useBlogContext } from '../context/BlogContext'

const { blogs, selectedBlog } = useBlogContext()
</script>

<style scoped>
.main {
  padding: 0;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: row;
  align-items: stretch;
  justify-content: flex-start;
}

.blog-content {
  flex: 1;
  padding: 1rem;
  overflow: auto;
}
</style>
```
  
  

```ts
composables/useDelete.ts
import { useBlogContext } from '../context/BlogContext'

export function useDelete() {
  const { blogs, selectedBlogTitle, selectBlog } = useBlogContext()

  function handleDelete() {
    const currentIndex = blogs.value.findIndex(blog => blog.title === selectedBlogTitle.value)
    
    if (currentIndex === -1) {
      return
    }

    blogs.value.splice(currentIndex, 1)
    
    if (blogs.value.length > 0) {
      selectBlog(blogs.value[0].title)
    } else {
      selectedBlogTitle.value = ''
    }
  }

  return {
    handleDelete
  }
}
```
  
  

```ts
context/BlogContext.ts
import { inject, provide, ref, computed, type Ref, type ComputedRef } from 'vue'

interface Blog {
  title: string
  detail: string
}

interface BlogContextType {
  blogs: Ref<Blog[]>
  selectedBlogTitle: Ref<string>
  selectedBlog: ComputedRef<Blog>
  addBlog: (blog: Blog) => void
  selectBlog: (title: string) => void
  checkTitleExists: (title: string) => boolean
}

const BlogContextKey = Symbol('BlogContext')

export function provideBlogContext() {
  const blogs = ref<Blog[]>([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])

  const selectedBlogTitle = ref(blogs.value[0]?.title || '')

  const selectedBlog = computed(() => {
    return blogs.value.find(blog => blog.title === selectedBlogTitle.value) || { title: '', detail: '' }
  })

  function addBlog(blog: Blog) {
    blogs.value.push(blog)
    selectedBlogTitle.value = blog.title
  }

  function selectBlog(title: string) {
    selectedBlogTitle.value = title
  }

  function checkTitleExists(title: string): boolean {
    return blogs.value.some(blog => blog.title === title)
  }

  const context: BlogContextType = {
    blogs,
    selectedBlogTitle,
    selectedBlog,
    addBlog,
    selectBlog,
    checkTitleExists
  }

  provide(BlogContextKey, context)
  return context
}

export function useBlogContext(): BlogContextType {
  const context = inject(BlogContextKey)
  if (!context) {
    throw new Error('useBlogContext must be used within a component that provides BlogContext')
  }
  return context
}
```
  
  

```ts
main.ts
import { createApp } from 'vue'
import App from './App.vue'

const app = createApp(App)
app.mount('#app')
```
  
  





			  
			  

### task-9
				
#### 1st Attempt ❌
        
*Description:*
1) Add 'Edit' appealing blue button (.edit-btn) in top&right of Blog.vue. When clicked, toggle BlogForm to edit the content of selected Blog. The Title of BlogForm is 'Edit Form' in this case. When submitted, update selected Blog. 2) The logic of Edit is encapsulated in a composable composables/useEdit.ts;
        

*Screenshot:*
![screenshot-task-9-0](./task-9-1.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main \n      ref=\"mainRef\"\n    />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      :visible-count=\"modalOpenCount\"\n      @close=\"showBlogForm = false\"\n      @submit=\"handleBlogSubmit\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, watch } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\nimport { provideBlogContext } from './context/BlogContext'\n\nconst showBlogForm = ref(false)\nconst modalOpenCount = ref(0)\nconst mainRef = ref()\n\nconst { addBlog } = provideBlogContext()\n\nfunction handleBlogSubmit(blogData: { title: string; detail: string }) {\n  addBlog(blogData)\n  showBlogForm.value = false\n}\n\n// Watch for when modal becomes visible and increment count\nwatch(showBlogForm, (newValue) => {\n  if (newValue) {\n    modalOpenCount.value++\n  }\n})\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <button class=\"delete-btn\" @click=\"handleDelete\">\n      Delete\n    </button>\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useDelete } from '../composables/useDelete'\n\ndefineProps<{\n  title: string\n  detail: string\n}>()\n\nconst { handleDelete } = useDelete()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n  position: relative;\n}\n\n.delete-btn {\n  position: absolute;\n  top: 0;\n  right: 0;\n  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);\n  color: white;\n  border: none;\n  padding: 0.5rem 1rem;\n  border-radius: 6px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 6px rgba(239, 68, 68, 0.3);\n  z-index: 10;\n}\n\n.delete-btn:hover {\n  background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);\n  transform: translateY(-1px);\n  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);\n}\n\n.delete-btn:active {\n  transform: translateY(0);\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"visible-count\">{{ visibleCount }}</div>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">Create Blog</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n              :class=\"{ 'error': titleError }\"\n            />\n            <div v-if=\"titleError\" class=\"error-message\">{{ titleError }}</div>\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">Add Blog</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref } from 'vue'\nimport { useBlogContext } from '../context/BlogContext'\n\nconst props = defineProps<{\n  visibleCount: number\n}>()\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst { checkTitleExists } = useBlogContext()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nconst titleError = ref('')\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n  titleError.value = ''\n}\n\nfunction submitForm() {\n  titleError.value = ''\n  \n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    // Check for title duplication\n    if (checkTitleExists(formData.value.title.trim())) {\n      titleError.value = 'A blog with this title already exists'\n      return\n    }\n    \n    emit('submit', { \n      title: formData.value.title.trim(), \n      detail: formData.value.detail.trim() \n    })\n    formData.value = { title: '', detail: '' }\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 1rem;\n  left: 1rem;\n  background: rgba(0, 0, 0, 0.7);\n  color: white;\n  padding: 0.25rem 0.5rem;\n  border-radius: 4px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  z-index: 10;\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group input.error {\n  border-color: #ef4444;\n  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);\n}\n\n.error-message {\n  color: #ef4444;\n  font-size: 0.875rem;\n  margin-top: 0.5rem;\n  font-weight: 500;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedBlogTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useBlogContext } from '../context/BlogContext'\n\nconst { blogs, selectedBlogTitle, selectBlog } = useBlogContext()\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <span class=\"blog-list-len\">({{ blogs.length }})</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useBlogContext } from '../context/BlogContext'\n\ndefineEmits<{\n  'add-blog': []\n}>()\n\nconst { blogs } = useBlogContext()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.blog-list-len {\n  font-size: 1.2rem;\n  margin-left: 0.5rem;\n  color: rgba(255, 255, 255, 0.8);\n  font-weight: normal;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList />\n    <div class=\"blog-content\">\n      <Blog \n        v-if=\"blogs.length > 0\"\n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\nimport { useBlogContext } from '../context/BlogContext'\n\nconst { blogs, selectedBlog } = useBlogContext()\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "composables/useDelete.ts": "import { useBlogContext } from '../context/BlogContext'\n\nexport function useDelete() {\n  const { blogs, selectedBlogTitle, selectBlog } = useBlogContext()\n\n  function handleDelete() {\n    const currentIndex = blogs.value.findIndex(blog => blog.title === selectedBlogTitle.value)\n    \n    if (currentIndex === -1) {\n      return\n    }\n\n    blogs.value.splice(currentIndex, 1)\n    \n    if (blogs.value.length > 0) {\n      selectBlog(blogs.value[0].title)\n    } else {\n      selectedBlogTitle.value = ''\n    }\n  }\n\n  return {\n    handleDelete\n  }\n}",
    "context/BlogContext.ts": "import { inject, provide, ref, computed, type Ref, type ComputedRef } from 'vue'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogContextType {\n  blogs: Ref<Blog[]>\n  selectedBlogTitle: Ref<string>\n  selectedBlog: ComputedRef<Blog>\n  addBlog: (blog: Blog) => void\n  selectBlog: (title: string) => void\n  checkTitleExists: (title: string) => boolean\n}\n\nconst BlogContextKey = Symbol('BlogContext')\n\nexport function provideBlogContext() {\n  const blogs = ref<Blog[]>([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n\n  const selectedBlogTitle = ref(blogs.value[0]?.title || '')\n\n  const selectedBlog = computed(() => {\n    return blogs.value.find(blog => blog.title === selectedBlogTitle.value) || { title: '', detail: '' }\n  })\n\n  function addBlog(blog: Blog) {\n    blogs.value.push(blog)\n    selectedBlogTitle.value = blog.title\n  }\n\n  function selectBlog(title: string) {\n    selectedBlogTitle.value = title\n  }\n\n  function checkTitleExists(title: string): boolean {\n    return blogs.value.some(blog => blog.title === title)\n  }\n\n  const context: BlogContextType = {\n    blogs,\n    selectedBlogTitle,\n    selectedBlog,\n    addBlog,\n    selectBlog,\n    checkTitleExists\n  }\n\n  provide(BlogContextKey, context)\n  return context\n}\n\nexport function useBlogContext(): BlogContextType {\n  const context = inject(BlogContextKey)\n  if (!context) {\n    throw new Error('useBlogContext must be used within a component that provides BlogContext')\n  }\n  return context\n}",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')"
  },
  "type": "normal",
  "task": "1) Add 'Edit' appealing blue button (.edit-btn) in top&right of Blog.vue. When clicked, toggle BlogForm to edit the content of selected Blog. The Title of BlogForm is 'Edit Form' in this case. When submitted, update selected Blog. 2) The logic of Edit is encapsulated in a composable composables/useEdit.ts;"
}
```
        
        
*Response:*


```vue
components/Blog.vue
<template>
  <div class="blog">
    <div class="action-buttons">
      <button class="edit-btn" @click="handleEdit">
        Edit
      </button>
      <button class="delete-btn" @click="handleDelete">
        Delete
      </button>
    </div>
    <h2 class="blog-title">{{ title }}</h2>
    <p class="blog-detail">{{ detail }}</p>
  </div>
</template>

<script setup lang="ts">
import { useDelete } from '../composables/useDelete'
import { useEdit } from '../composables/useEdit'

defineProps<{
  title: string
  detail: string
}>()

const { handleDelete } = useDelete()
const { handleEdit } = useEdit()
</script>

<style scoped>
.blog {
  margin-bottom: 1rem;
  position: relative;
}

.action-buttons {
  position: absolute;
  top: 0;
  right: 0;
  display: flex;
  gap: 0.5rem;
  z-index: 10;
}

.edit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
  font-size: 0.875rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 6px rgba(59, 130, 246, 0.3);
}

.edit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-1px);
  box-shadow: 0 3px 8px rgba(59, 130, 246, 0.4);
}

.edit-btn:active {
  transform: translateY(0);
}

.delete-btn {
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
  color: white;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
  font-size: 0.875rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 6px rgba(239, 68, 68, 0.3);
}

.delete-btn:hover {
  background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);
  transform: translateY(-1px);
  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);
}

.delete-btn:active {
  transform: translateY(0);
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin: 0 0 0.5rem 0;
}

.blog-detail {
  margin: 0;
}
</style>
```
  
  

```vue
App.vue
<template>
  <div class="App">
    <Header @add-blog="showBlogForm = true" />
    <Main 
      ref="mainRef"
    />
    <BlogForm 
      v-if="showBlogForm"
      :visible-count="modalOpenCount"
      :is-edit-mode="isEditMode"
      :edit-data="editData"
      @close="closeBlogForm"
      @submit="handleBlogSubmit"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import Header from './components/Header.vue'
import Main from './components/Main.vue'
import BlogForm from './components/BlogForm.vue'
import { provideBlogContext } from './context/BlogContext'
import { useEdit } from './composables/useEdit'

const showBlogForm = ref(false)
const modalOpenCount = ref(0)
const mainRef = ref()

const { addBlog } = provideBlogContext()
const { isEditMode, editData, showEditForm, closeEditForm } = useEdit()

function handleBlogSubmit(blogData: { title: string; detail: string }) {
  addBlog(blogData)
  showBlogForm.value = false
}

function closeBlogForm() {
  showBlogForm.value = false
  closeEditForm()
}

// Watch for when modal becomes visible and increment count
watch(showBlogForm, (newValue) => {
  if (newValue) {
    modalOpenCount.value++
  }
})

// Watch for edit mode changes
watch(showEditForm, (newValue) => {
  showBlogForm.value = newValue
})
</script>

<style>
/* Import your CSS here or define styles */
</style>
```
  
  

```vue
components/BlogForm.vue
<template>
  <div class="modal-overlay" @click="closeModal">
    <div class="modal-container" @click.stop>
      <div class="visible-count">{{ visibleCount }}</div>
      <div class="modal-header">
        <h2 class="modal-title">{{ isEditMode ? 'Edit Blog' : 'Create Blog' }}</h2>
        <button class="close-btn" @click="closeModal">&times;</button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="submitForm">
          <div class="form-group">
            <label for="title">Title</label>
            <input 
              id="title"
              v-model="formData.title"
              type="text" 
              placeholder="Enter blog title..."
              required
              :class="{ 'error': titleError }"
            />
            <div v-if="titleError" class="error-message">{{ titleError }}</div>
          </div>
          <div class="form-group">
            <label for="detail">Detail</label>
            <textarea 
              id="detail"
              v-model="formData.detail"
              placeholder="Enter blog detail..."
              rows="6"
              required
            ></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">Cancel</button>
            <button type="submit" class="submit-btn">{{ isEditMode ? 'Update Blog' : 'Add Blog' }}</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import { useBlogContext } from '../context/BlogContext'

const props = defineProps<{
  visibleCount: number
  isEditMode?: boolean
  editData?: { title: string; detail: string }
}>()

const emit = defineEmits<{
  close: []
  submit: [{ title: string; detail: string }]
}>()

const { checkTitleExists, updateBlog } = useBlogContext()

const formData = ref({
  title: '',
  detail: ''
})

const titleError = ref('')
const originalTitle = ref('')

// Watch for edit data changes
watch(() => props.editData, (newEditData) => {
  if (newEditData && props.isEditMode) {
    formData.value = { ...newEditData }
    originalTitle.value = newEditData.title
  }
}, { immediate: true })

function closeModal() {
  emit('close')
  formData.value = { title: '', detail: '' }
  titleError.value = ''
  originalTitle.value = ''
}

function submitForm() {
  titleError.value = ''
  
  if (formData.value.title.trim() && formData.value.detail.trim()) {
    // Check for title duplication (but allow the same title if editing)
    if (!props.isEditMode || formData.value.title.trim() !== originalTitle.value) {
      if (checkTitleExists(formData.value.title.trim())) {
        titleError.value = 'A blog with this title already exists'
        return
      }
    }
    
    const blogData = { 
      title: formData.value.title.trim(), 
      detail: formData.value.detail.trim() 
    }
    
    if (props.isEditMode) {
      updateBlog(originalTitle.value, blogData)
    }
    
    emit('submit', blogData)
    formData.value = { title: '', detail: '' }
    originalTitle.value = ''
  }
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-container {
  background: white;
  border-radius: 16px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 1rem;
  left: 1rem;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 0.25rem 0.5rem;
  border-radius: 4px;
  font-size: 0.875rem;
  font-weight: 600;
  z-index: 10;
}

.modal-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  padding: 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  position: relative;
}

.modal-title {
  margin: 0;
  font-size: 1.5rem;
  font-weight: 700;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 2rem;
  cursor: pointer;
  padding: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
  line-height: 1;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: scale(1.1);
}

.modal-body {
  padding: 2rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #374151;
  font-size: 0.875rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 0.875rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  font-family: inherit;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
  background-color: #fefefe;
}

.form-group input.error {
  border-color: #ef4444;
  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);
}

.error-message {
  color: #ef4444;
  font-size: 0.875rem;
  margin-top: 0.5rem;
  font-weight: 500;
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.cancel-btn,
.submit-btn {
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
  position: relative;
  overflow: hidden;
}

.cancel-btn {
  background: #f3f4f6;
  color: #6b7280;
  border: 2px solid #e5e7eb;
}

.cancel-btn:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-1px);
}

.submit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
}

.submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);
}

.submit-btn:active {
  transform: translateY(0);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}
</style>
```
  
  

```ts
composables/useEdit.ts
import { ref } from 'vue'
import { useBlogContext } from '../context/BlogContext'

export function useEdit() {
  const { selectedBlog } = useBlogContext()
  
  const isEditMode = ref(false)
  const showEditForm = ref(false)
  const editData = ref<{ title: string; detail: string }>({ title: '', detail: '' })

  function handleEdit() {
    isEditMode.value = true
    editData.value = { ...selectedBlog.value }
    showEditForm.value = true
  }

  function closeEditForm() {
    isEditMode.value = false
    showEditForm.value = false
    editData.value = { title: '', detail: '' }
  }

  return {
    isEditMode,
    showEditForm,
    editData,
    handleEdit,
    closeEditForm
  }
}
```
  
  

```ts
context/BlogContext.ts
import { inject, provide, ref, computed, type Ref, type ComputedRef } from 'vue'

interface Blog {
  title: string
  detail: string
}

interface BlogContextType {
  blogs: Ref<Blog[]>
  selectedBlogTitle: Ref<string>
  selectedBlog: ComputedRef<Blog>
  addBlog: (blog: Blog) => void
  selectBlog: (title: string) => void
  checkTitleExists: (title: string) => boolean
  updateBlog: (originalTitle: string, updatedBlog: Blog) => void
}

const BlogContextKey = Symbol('BlogContext')

export function provideBlogContext() {
  const blogs = ref<Blog[]>([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])

  const selectedBlogTitle = ref(blogs.value[0]?.title || '')

  const selectedBlog = computed(() => {
    return blogs.value.find(blog => blog.title === selectedBlogTitle.value) || { title: '', detail: '' }
  })

  function addBlog(blog: Blog) {
    blogs.value.push(blog)
    selectedBlogTitle.value = blog.title
  }

  function selectBlog(title: string) {
    selectedBlogTitle.value = title
  }

  function checkTitleExists(title: string): boolean {
    return blogs.value.some(blog => blog.title === title)
  }

  function updateBlog(originalTitle: string, updatedBlog: Blog) {
    const index = blogs.value.findIndex(blog => blog.title === originalTitle)
    if (index !== -1) {
      blogs.value[index] = updatedBlog
      selectedBlogTitle.value = updatedBlog.title
    }
  }

  const context: BlogContextType = {
    blogs,
    selectedBlogTitle,
    selectedBlog,
    addBlog,
    selectBlog,
    checkTitleExists,
    updateBlog
  }

  provide(BlogContextKey, context)
  return context
}

export function useBlogContext(): BlogContextType {
  const context = inject(BlogContextKey)
  if (!context) {
    throw new Error('useBlogContext must be used within a component that provides BlogContext')
  }
  return context
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/vue@0.0.1 test
> npx @web-bench/test-util 9
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec 
Running 25 tests using 6 workers
  1) [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ─────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Hello Blog')
    Expected: visible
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
  2) [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ────────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.blog-title:has-text("Morning")')
    Expected: visible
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
  3) [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ──────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.blog-title')
    Expected: visible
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
  4) [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.evaluate: Test timeout of 5000ms exceeded.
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
  5) [chromium] › test/task-2.spec.js:22:1 › Check List Item ───────────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Morning")')
    Expected: visible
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
  6) [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ─────────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Travel")')
    Expected: visible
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
  7) [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ──────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.evaluate: Test timeout of 5000ms exceeded.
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
  8) [chromium] › test/task-5.spec.js:36:1 › Check .visible-count in the top left of Modal ─────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      35 |
      36 | test('Check .visible-count in the top left of Modal', async ({ page }) => {
    > 37 |   await page.getByText('Add Blog').click()
         |                                    ^
      38 |
      39 |   const c1 = await getOffset(page, '.visible-count')
      40 |   const c2 = await getOffset(page, ':text("Create Blog")')
        at ./task-5.spec.js:37:36
  9) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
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
  10) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ───────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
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
  11) [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      21 |
      22 | test('Check Record open Modal times', async ({ page }) => {
    > 23 |   await page.getByText('Add Blog').click()
         |                                    ^
      24 |   await expect(page.locator('.visible-count')).toContainText('1')
      25 |   await page.locator('.close-btn').click()
      26 |
        at ./task-5.spec.js:23:36
  12) [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ───────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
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
  13) [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ───────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      20 |
      21 | test('Check Submit Work Blog', async ({ page }) => {
    > 22 |   await page.getByText('Add Blog').click()
         |                                    ^
      23 |   await page.getByLabel('title').fill('Work')
      24 |   await page.getByLabel('detail').fill('Work in ByteDance is pleasant!')
      25 |   await page.locator('.submit-btn').click()
        at ./task-6.spec.js:22:36
  14) [chromium] › test/task-7.spec.js:21:1 › Check Blog Length ────────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toContainText(expected) failed
    Locator: locator('.blog-list-len')
    Expected substring: "2"
    Error: element(s) not found
    Call log:
      - Expect "toContainText" with timeout 5000ms
      - waiting for locator('.blog-list-len')
      20 |
      21 | test('Check Blog Length', async ({ page }) => {
    > 22 |   await expect(page.locator('.blog-list-len')).toContainText('2')
         |                                                ^
      23 |
      24 |   await page.getByText('Add Blog').click()
      25 |   await page.getByLabel('title').fill('Len Check')
        at ./task-7.spec.js:22:48
  15) [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ─────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      30 |
      31 | test('Check Submit Family Blog', async ({ page }) => {
    > 32 |   await page.getByText('Add Blog').click()
         |                                    ^
      33 |   await page.getByLabel('title').fill('Family')
      34 |   await page.getByLabel('detail').fill('I love my family!')
      35 |   await page.locator('.submit-btn').click()
        at ./task-6.spec.js:32:36
  16) [chromium] › test/task-8.spec.js:22:1 › Check Delete Directly ────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.delete-btn:text("Delete")')
      22 | test('Check Delete Directly', async ({ page }) => {
      23 |   const deleteBtn = page.locator('.delete-btn:text("Delete")')
    > 24 |   await deleteBtn.click()
         |                   ^
      25 |
      26 |   const morningListItem = page.locator('.list-item:has-text("Morning")')
      27 |   await expect(morningListItem).toBeHidden()
        at ./task-8.spec.js:24:19
  17) [chromium] › test/task-7.spec.js:37:1 › Check Submit Blog With Check Duplication ─────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      36 |
      37 | test('Check Submit Blog With Check Duplication', async ({ page }) => {
    > 38 |   await page.getByText('Add Blog').click()
         |                                    ^
      39 |   await page.getByLabel('title').fill('DuplicationCheck')
      40 |   await page.getByLabel('detail').fill('DuplicationCheck Content 1')
      41 |
        at ./task-7.spec.js:38:36
  18) [chromium] › test/task-6.spec.js:41:1 › Check Keep Mock Data ─────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Morning")')
    Expected: visible
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.list-item:has-text("Morning")')
      40 |
      41 | test('Check Keep Mock Data', async ({ page }) => {
    > 42 |   await expect(page.locator('.list-item:has-text("Morning")')).toBeVisible()
         |                                                                ^
      43 |   await expect(page.locator('.list-item:has-text("Travel")')).toBeVisible()
      44 | })
      45 |
        at ./task-6.spec.js:42:64
  19) [chromium] › test/task-8.spec.js:33:1 › Check Create And Delete it ───────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      32 |
      33 | test('Check Create And Delete it', async ({ page }) => {
    > 34 |   await page.getByText('Add Blog').click()
         |                                    ^
      35 |   await page.getByLabel('title').fill('DeleteTest')
      36 |   await page.getByLabel('detail').fill('Delete Test Content')
      37 |   await page.locator('.submit-btn').click()
        at ./task-8.spec.js:34:36
  20) [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.delete-btn:text("Delete")')
      62 |
      63 | test('Test Delete all items', async ({ page }) => {
    > 64 |   await page.locator('.delete-btn:text("Delete")').click()
         |                                                    ^
      65 |   await page.locator('.delete-btn:text("Delete")').click()
      66 |
      67 |   await expect(page.getByText('Morning')).toBeHidden()
        at ./task-8.spec.js:64:52
  21) [chromium] › test/task-9.spec.js:49:1 › Check Edit Duplication Check ─────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.edit-btn:text("Edit")')
      49 | test('Check Edit Duplication Check', async ({ page }) => {
      50 |   const editBtn = page.locator('.edit-btn:text("Edit")')
    > 51 |   await editBtn.click()
         |                 ^
      52 |   await page.getByLabel('title').fill('Travel') // Travel Blog Exist
      53 |   await page.getByLabel('detail').fill('Travel Duplication Check!')
      54 |
        at ./task-9.spec.js:51:17
  22) [chromium] › test/task-9.spec.js:22:1 › Check Edit Form Title Change ─────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.edit-btn:text("Edit")')
      22 | test('Check Edit Form Title Change', async ({ page }) => {
      23 |   const editBtn = page.locator('.edit-btn:text("Edit")')
    > 24 |   await editBtn.click()
         |                 ^
      25 |   await expect(page.getByText('Edit Blog')).toBeVisible()
      26 |   await expect(page.getByText('Create Blog')).toBeHidden()
      27 |   await page.locator('.close-btn').click()
        at ./task-9.spec.js:24:17
  23) [chromium] › test/task-8.spec.js:50:1 › Test Delete Button in the top right of Main ──────────
    Test timeout of 5000ms exceeded.
    Error: locator.evaluate: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.delete-btn:text("Delete")').first()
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
        at ./task-8.spec.js:51:20
  24) [chromium] › test/task-9.spec.js:35:1 › Check Edit Directly ──────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.edit-btn:text("Edit")')
      35 | test('Check Edit Directly', async ({ page }) => {
      36 |   const editBtn = page.locator('.edit-btn:text("Edit")')
    > 37 |   await editBtn.click()
         |                 ^
      38 |   await page.getByLabel('title').fill('Night')
      39 |   await page.getByLabel('detail').fill('Good Night bro!')
      40 |   await page.locator('.submit-btn').click()
        at ./task-9.spec.js:37:17
  25) [chromium] › test/task-9.spec.js:68:1 › Test Edit Button in the top right of Main ────────────
    Test timeout of 5000ms exceeded.
    Error: locator.evaluate: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.edit-btn:text("Edit")').first()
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
        at ./task-9.spec.js:69:20
  25 failed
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
    [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ──────────────────────────
    [chromium] › test/task-5.spec.js:36:1 › Check .visible-count in the top left of Modal ──────────
    [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ─────────────────────────────────
    [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ───────────────────────────────
    [chromium] › test/task-6.spec.js:41:1 › Check Keep Mock Data ───────────────────────────────────
    [chromium] › test/task-7.spec.js:21:1 › Check Blog Length ──────────────────────────────────────
    [chromium] › test/task-7.spec.js:37:1 › Check Submit Blog With Check Duplication ───────────────
    [chromium] › test/task-8.spec.js:22:1 › Check Delete Directly ──────────────────────────────────
    [chromium] › test/task-8.spec.js:33:1 › Check Create And Delete it ─────────────────────────────
    [chromium] › test/task-8.spec.js:50:1 › Test Delete Button in the top right of Main ────────────
    [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ──────────────────────────────────
    [chromium] › test/task-9.spec.js:22:1 › Check Edit Form Title Change ───────────────────────────
    [chromium] › test/task-9.spec.js:35:1 › Check Edit Directly ────────────────────────────────────
    [chromium] › test/task-9.spec.js:49:1 › Check Edit Duplication Check ───────────────────────────
    [chromium] › test/task-9.spec.js:68:1 › Test Edit Button in the top right of Main ──────────────



#### 2nd Attempt ❌
        
*Description:*
1) Add 'Edit' appealing blue button (.edit-btn) in top&right of Blog.vue. When clicked, toggle BlogForm to edit the content of selected Blog. The Title of BlogForm is 'Edit Form' in this case. When submitted, update selected Blog. 2) The logic of Edit is encapsulated in a composable composables/useEdit.ts;
        

*Screenshot:*
![screenshot-task-9-1](./task-9-2.png)

        
    
*Request:*
        
```json
{
  "files": {
    "App.vue": "<template>\n  <div class=\"App\">\n    <Header @add-blog=\"showBlogForm = true\" />\n    <Main \n      ref=\"mainRef\"\n    />\n    <BlogForm \n      v-if=\"showBlogForm\"\n      :visible-count=\"modalOpenCount\"\n      :is-edit-mode=\"isEditMode\"\n      :edit-data=\"editData\"\n      @close=\"closeBlogForm\"\n      @submit=\"handleBlogSubmit\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, watch } from 'vue'\nimport Header from './components/Header.vue'\nimport Main from './components/Main.vue'\nimport BlogForm from './components/BlogForm.vue'\nimport { provideBlogContext } from './context/BlogContext'\nimport { useEdit } from './composables/useEdit'\n\nconst showBlogForm = ref(false)\nconst modalOpenCount = ref(0)\nconst mainRef = ref()\n\nconst { addBlog } = provideBlogContext()\nconst { isEditMode, editData, showEditForm, closeEditForm } = useEdit()\n\nfunction handleBlogSubmit(blogData: { title: string; detail: string }) {\n  addBlog(blogData)\n  showBlogForm.value = false\n}\n\nfunction closeBlogForm() {\n  showBlogForm.value = false\n  closeEditForm()\n}\n\n// Watch for when modal becomes visible and increment count\nwatch(showBlogForm, (newValue) => {\n  if (newValue) {\n    modalOpenCount.value++\n  }\n})\n\n// Watch for edit mode changes\nwatch(showEditForm, (newValue) => {\n  showBlogForm.value = newValue\n})\n</script>\n\n<style>\n/* Import your CSS here or define styles */\n</style>",
    "components/Blog.vue": "<template>\n  <div class=\"blog\">\n    <div class=\"action-buttons\">\n      <button class=\"edit-btn\" @click=\"handleEdit\">\n        Edit\n      </button>\n      <button class=\"delete-btn\" @click=\"handleDelete\">\n        Delete\n      </button>\n    </div>\n    <h2 class=\"blog-title\">{{ title }}</h2>\n    <p class=\"blog-detail\">{{ detail }}</p>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useDelete } from '../composables/useDelete'\nimport { useEdit } from '../composables/useEdit'\n\ndefineProps<{\n  title: string\n  detail: string\n}>()\n\nconst { handleDelete } = useDelete()\nconst { handleEdit } = useEdit()\n</script>\n\n<style scoped>\n.blog {\n  margin-bottom: 1rem;\n  position: relative;\n}\n\n.action-buttons {\n  position: absolute;\n  top: 0;\n  right: 0;\n  display: flex;\n  gap: 0.5rem;\n  z-index: 10;\n}\n\n.edit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.5rem 1rem;\n  border-radius: 6px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 6px rgba(59, 130, 246, 0.3);\n}\n\n.edit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-1px);\n  box-shadow: 0 3px 8px rgba(59, 130, 246, 0.4);\n}\n\n.edit-btn:active {\n  transform: translateY(0);\n}\n\n.delete-btn {\n  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);\n  color: white;\n  border: none;\n  padding: 0.5rem 1rem;\n  border-radius: 6px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 6px rgba(239, 68, 68, 0.3);\n}\n\n.delete-btn:hover {\n  background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);\n  transform: translateY(-1px);\n  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);\n}\n\n.delete-btn:active {\n  transform: translateY(0);\n}\n\n.blog-title {\n  width: fit-content;\n  font-size: 24px;\n  margin: 0 0 0.5rem 0;\n}\n\n.blog-detail {\n  margin: 0;\n}\n</style>",
    "components/BlogForm.vue": "<template>\n  <div class=\"modal-overlay\" @click=\"closeModal\">\n    <div class=\"modal-container\" @click.stop>\n      <div class=\"visible-count\">{{ visibleCount }}</div>\n      <div class=\"modal-header\">\n        <h2 class=\"modal-title\">{{ isEditMode ? 'Edit Blog' : 'Create Blog' }}</h2>\n        <button class=\"close-btn\" @click=\"closeModal\">&times;</button>\n      </div>\n      <div class=\"modal-body\">\n        <form @submit.prevent=\"submitForm\">\n          <div class=\"form-group\">\n            <label for=\"title\">Title</label>\n            <input \n              id=\"title\"\n              v-model=\"formData.title\"\n              type=\"text\" \n              placeholder=\"Enter blog title...\"\n              required\n              :class=\"{ 'error': titleError }\"\n            />\n            <div v-if=\"titleError\" class=\"error-message\">{{ titleError }}</div>\n          </div>\n          <div class=\"form-group\">\n            <label for=\"detail\">Detail</label>\n            <textarea \n              id=\"detail\"\n              v-model=\"formData.detail\"\n              placeholder=\"Enter blog detail...\"\n              rows=\"6\"\n              required\n            ></textarea>\n          </div>\n          <div class=\"form-actions\">\n            <button type=\"button\" class=\"cancel-btn\" @click=\"closeModal\">Cancel</button>\n            <button type=\"submit\" class=\"submit-btn\">{{ isEditMode ? 'Update Blog' : 'Add Blog' }}</button>\n          </div>\n        </form>\n      </div>\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { ref, watch } from 'vue'\nimport { useBlogContext } from '../context/BlogContext'\n\nconst props = defineProps<{\n  visibleCount: number\n  isEditMode?: boolean\n  editData?: { title: string; detail: string }\n}>()\n\nconst emit = defineEmits<{\n  close: []\n  submit: [{ title: string; detail: string }]\n}>()\n\nconst { checkTitleExists, updateBlog } = useBlogContext()\n\nconst formData = ref({\n  title: '',\n  detail: ''\n})\n\nconst titleError = ref('')\nconst originalTitle = ref('')\n\n// Watch for edit data changes\nwatch(() => props.editData, (newEditData) => {\n  if (newEditData && props.isEditMode) {\n    formData.value = { ...newEditData }\n    originalTitle.value = newEditData.title\n  }\n}, { immediate: true })\n\nfunction closeModal() {\n  emit('close')\n  formData.value = { title: '', detail: '' }\n  titleError.value = ''\n  originalTitle.value = ''\n}\n\nfunction submitForm() {\n  titleError.value = ''\n  \n  if (formData.value.title.trim() && formData.value.detail.trim()) {\n    // Check for title duplication (but allow the same title if editing)\n    if (!props.isEditMode || formData.value.title.trim() !== originalTitle.value) {\n      if (checkTitleExists(formData.value.title.trim())) {\n        titleError.value = 'A blog with this title already exists'\n        return\n      }\n    }\n    \n    const blogData = { \n      title: formData.value.title.trim(), \n      detail: formData.value.detail.trim() \n    }\n    \n    if (props.isEditMode) {\n      updateBlog(originalTitle.value, blogData)\n    }\n    \n    emit('submit', blogData)\n    formData.value = { title: '', detail: '' }\n    originalTitle.value = ''\n  }\n}\n</script>\n\n<style scoped>\n.modal-overlay {\n  position: fixed;\n  top: 0;\n  left: 0;\n  width: 100%;\n  height: 100%;\n  background: rgba(0, 0, 0, 0.6);\n  backdrop-filter: blur(4px);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  z-index: 1000;\n  animation: fadeIn 0.3s ease;\n}\n\n.modal-container {\n  background: white;\n  border-radius: 16px;\n  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);\n  width: 90%;\n  max-width: 500px;\n  max-height: 90vh;\n  overflow: hidden;\n  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  position: relative;\n}\n\n.visible-count {\n  position: absolute;\n  top: 1rem;\n  left: 1rem;\n  background: rgba(0, 0, 0, 0.7);\n  color: white;\n  padding: 0.25rem 0.5rem;\n  border-radius: 4px;\n  font-size: 0.875rem;\n  font-weight: 600;\n  z-index: 10;\n}\n\n.modal-header {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  padding: 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  position: relative;\n}\n\n.modal-title {\n  margin: 0;\n  font-size: 1.5rem;\n  font-weight: 700;\n}\n\n.close-btn {\n  background: none;\n  border: none;\n  color: white;\n  font-size: 2rem;\n  cursor: pointer;\n  padding: 0;\n  width: 32px;\n  height: 32px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 6px;\n  transition: all 0.2s ease;\n  line-height: 1;\n}\n\n.close-btn:hover {\n  background: rgba(255, 255, 255, 0.2);\n  transform: scale(1.1);\n}\n\n.modal-body {\n  padding: 2rem;\n}\n\n.form-group {\n  margin-bottom: 1.5rem;\n}\n\n.form-group label {\n  display: block;\n  margin-bottom: 0.5rem;\n  font-weight: 600;\n  color: #374151;\n  font-size: 0.875rem;\n  text-transform: uppercase;\n  letter-spacing: 0.5px;\n}\n\n.form-group input,\n.form-group textarea {\n  width: 100%;\n  padding: 0.875rem 1rem;\n  border: 2px solid #e5e7eb;\n  border-radius: 8px;\n  font-size: 1rem;\n  transition: all 0.3s ease;\n  font-family: inherit;\n  box-sizing: border-box;\n}\n\n.form-group input:focus,\n.form-group textarea:focus {\n  outline: none;\n  border-color: #3b82f6;\n  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);\n  background-color: #fefefe;\n}\n\n.form-group input.error {\n  border-color: #ef4444;\n  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);\n}\n\n.error-message {\n  color: #ef4444;\n  font-size: 0.875rem;\n  margin-top: 0.5rem;\n  font-weight: 500;\n}\n\n.form-group textarea {\n  resize: vertical;\n  min-height: 120px;\n}\n\n.form-actions {\n  display: flex;\n  gap: 1rem;\n  justify-content: flex-end;\n  margin-top: 2rem;\n}\n\n.cancel-btn,\n.submit-btn {\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  border: none;\n  position: relative;\n  overflow: hidden;\n}\n\n.cancel-btn {\n  background: #f3f4f6;\n  color: #6b7280;\n  border: 2px solid #e5e7eb;\n}\n\n.cancel-btn:hover {\n  background: #e5e7eb;\n  color: #374151;\n  transform: translateY(-1px);\n}\n\n.submit-btn {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);\n}\n\n.submit-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);\n}\n\n.submit-btn:active {\n  transform: translateY(0);\n}\n\n@keyframes fadeIn {\n  from { opacity: 0; }\n  to { opacity: 1; }\n}\n\n@keyframes slideIn {\n  from {\n    opacity: 0;\n    transform: translateY(-20px) scale(0.95);\n  }\n  to {\n    opacity: 1;\n    transform: translateY(0) scale(1);\n  }\n}\n</style>",
    "components/BlogList.vue": "<template>\n  <div class=\"blog-list\">\n    <div \n      v-for=\"blog in blogs\" \n      :key=\"blog.title\" \n      class=\"list-item\"\n      :class=\"{ selected: selectedBlogTitle === blog.title }\"\n      @click=\"selectBlog(blog.title)\"\n    >\n      {{ blog.title }}\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useBlogContext } from '../context/BlogContext'\n\nconst { blogs, selectedBlogTitle, selectBlog } = useBlogContext()\n</script>\n\n<style scoped>\n.blog-list {\n  width: 300px;\n  border-right: 1px solid #e5e7eb;\n  padding: 1rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);\n}\n\n.list-item {\n  height: 40px;\n  display: flex;\n  align-items: center;\n  padding: 0 1rem;\n  border: 1px solid #d1d5db;\n  border-radius: 8px;\n  background-color: #ffffff;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-sizing: border-box;\n  font-weight: 500;\n  color: #374151;\n  position: relative;\n  overflow: hidden;\n  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);\n}\n\n.list-item:before {\n  content: '';\n  position: absolute;\n  left: 0;\n  top: 0;\n  width: 0;\n  height: 100%;\n  background: linear-gradient(90deg, #3b82f6, #1d4ed8);\n  transition: width 0.3s ease;\n}\n\n.list-item:hover {\n  background-color: #f8fafc;\n  border-color: #3b82f6;\n  color: #1d4ed8;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);\n}\n\n.list-item:hover:before {\n  width: 3px;\n}\n\n.list-item.selected {\n  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);\n  color: white;\n  border-color: #1e40af;\n  transform: translateX(4px);\n  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);\n  font-weight: 600;\n}\n\n.list-item.selected:before {\n  width: 100%;\n  background: rgba(255, 255, 255, 0.1);\n}\n\n.list-item.selected:hover {\n  transform: translateX(6px);\n  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);\n}\n</style>",
    "components/Header.vue": "<template>\n  <div class=\"header\">\n    <span class=\"header-title\">Hello Blog</span>\n    <span class=\"blog-list-len\">({{ blogs.length }})</span>\n    <button class=\"add-blog-btn\" @click=\"$emit('add-blog')\">\n      Add Blog\n    </button>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport { useBlogContext } from '../context/BlogContext'\n\ndefineEmits<{\n  'add-blog': []\n}>()\n\nconst { blogs } = useBlogContext()\n</script>\n\n<style scoped>\n.header {\n  background-color: #3b82f6;\n  color: white;\n  padding: 1rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  font-size: 2rem;\n  font-weight: bold;\n}\n\n.header-title {\n  flex: 1;\n  text-align: center;\n}\n\n.blog-list-len {\n  font-size: 1.2rem;\n  margin-left: 0.5rem;\n  color: rgba(255, 255, 255, 0.8);\n  font-weight: normal;\n}\n\n.add-blog-btn {\n  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);\n  color: white;\n  border: none;\n  padding: 0.75rem 1.5rem;\n  border-radius: 8px;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);\n  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);\n  position: relative;\n  overflow: hidden;\n}\n\n.add-blog-btn:before {\n  content: '';\n  position: absolute;\n  top: 0;\n  left: -100%;\n  width: 100%;\n  height: 100%;\n  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);\n  transition: left 0.5s;\n}\n\n.add-blog-btn:hover {\n  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);\n  transform: translateY(-2px);\n  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);\n}\n\n.add-blog-btn:hover:before {\n  left: 100%;\n}\n\n.add-blog-btn:active {\n  transform: translateY(0);\n}\n</style>",
    "components/Main.vue": "<template>\n  <div class=\"main\">\n    <BlogList />\n    <div class=\"blog-content\">\n      <Blog \n        v-if=\"blogs.length > 0\"\n        :title=\"selectedBlog.title\" \n        :detail=\"selectedBlog.detail\" \n      />\n    </div>\n  </div>\n</template>\n\n<script setup lang=\"ts\">\nimport Blog from './Blog.vue'\nimport BlogList from './BlogList.vue'\nimport { useBlogContext } from '../context/BlogContext'\n\nconst { blogs, selectedBlog } = useBlogContext()\n</script>\n\n<style scoped>\n.main {\n  padding: 0;\n  height: calc(100vh - 80px);\n  display: flex;\n  flex-direction: row;\n  align-items: stretch;\n  justify-content: flex-start;\n}\n\n.blog-content {\n  flex: 1;\n  padding: 1rem;\n  overflow: auto;\n}\n</style>",
    "composables/useDelete.ts": "import { useBlogContext } from '../context/BlogContext'\n\nexport function useDelete() {\n  const { blogs, selectedBlogTitle, selectBlog } = useBlogContext()\n\n  function handleDelete() {\n    const currentIndex = blogs.value.findIndex(blog => blog.title === selectedBlogTitle.value)\n    \n    if (currentIndex === -1) {\n      return\n    }\n\n    blogs.value.splice(currentIndex, 1)\n    \n    if (blogs.value.length > 0) {\n      selectBlog(blogs.value[0].title)\n    } else {\n      selectedBlogTitle.value = ''\n    }\n  }\n\n  return {\n    handleDelete\n  }\n}",
    "composables/useEdit.ts": "import { ref } from 'vue'\nimport { useBlogContext } from '../context/BlogContext'\n\nexport function useEdit() {\n  const { selectedBlog } = useBlogContext()\n  \n  const isEditMode = ref(false)\n  const showEditForm = ref(false)\n  const editData = ref<{ title: string; detail: string }>({ title: '', detail: '' })\n\n  function handleEdit() {\n    isEditMode.value = true\n    editData.value = { ...selectedBlog.value }\n    showEditForm.value = true\n  }\n\n  function closeEditForm() {\n    isEditMode.value = false\n    showEditForm.value = false\n    editData.value = { title: '', detail: '' }\n  }\n\n  return {\n    isEditMode,\n    showEditForm,\n    editData,\n    handleEdit,\n    closeEditForm\n  }\n}",
    "context/BlogContext.ts": "import { inject, provide, ref, computed, type Ref, type ComputedRef } from 'vue'\n\ninterface Blog {\n  title: string\n  detail: string\n}\n\ninterface BlogContextType {\n  blogs: Ref<Blog[]>\n  selectedBlogTitle: Ref<string>\n  selectedBlog: ComputedRef<Blog>\n  addBlog: (blog: Blog) => void\n  selectBlog: (title: string) => void\n  checkTitleExists: (title: string) => boolean\n  updateBlog: (originalTitle: string, updatedBlog: Blog) => void\n}\n\nconst BlogContextKey = Symbol('BlogContext')\n\nexport function provideBlogContext() {\n  const blogs = ref<Blog[]>([\n    {\n      title: 'Morning',\n      detail: 'Morning My Friends'\n    },\n    {\n      title: 'Travel',\n      detail: 'I love traveling!'\n    }\n  ])\n\n  const selectedBlogTitle = ref(blogs.value[0]?.title || '')\n\n  const selectedBlog = computed(() => {\n    return blogs.value.find(blog => blog.title === selectedBlogTitle.value) || { title: '', detail: '' }\n  })\n\n  function addBlog(blog: Blog) {\n    blogs.value.push(blog)\n    selectedBlogTitle.value = blog.title\n  }\n\n  function selectBlog(title: string) {\n    selectedBlogTitle.value = title\n  }\n\n  function checkTitleExists(title: string): boolean {\n    return blogs.value.some(blog => blog.title === title)\n  }\n\n  function updateBlog(originalTitle: string, updatedBlog: Blog) {\n    const index = blogs.value.findIndex(blog => blog.title === originalTitle)\n    if (index !== -1) {\n      blogs.value[index] = updatedBlog\n      selectedBlogTitle.value = updatedBlog.title\n    }\n  }\n\n  const context: BlogContextType = {\n    blogs,\n    selectedBlogTitle,\n    selectedBlog,\n    addBlog,\n    selectBlog,\n    checkTitleExists,\n    updateBlog\n  }\n\n  provide(BlogContextKey, context)\n  return context\n}\n\nexport function useBlogContext(): BlogContextType {\n  const context = inject(BlogContextKey)\n  if (!context) {\n    throw new Error('useBlogContext must be used within a component that provides BlogContext')\n  }\n  return context\n}",
    "main.ts": "import { createApp } from 'vue'\nimport App from './App.vue'\n\nconst app = createApp(App)\napp.mount('#app')"
  },
  "type": "normal",
  "task": "1) Add 'Edit' appealing blue button (.edit-btn) in top&right of Blog.vue. When clicked, toggle BlogForm to edit the content of selected Blog. The Title of BlogForm is 'Edit Form' in this case. When submitted, update selected Blog. 2) The logic of Edit is encapsulated in a composable composables/useEdit.ts;",
  "error": "> @web-bench/vue@0.0.1 test\n> npx @web-bench/test-util 9\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec \nRunning 25 tests using 6 workers\n  1) [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ─────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('Hello Blog')\n    Expected: visible\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('Hello Blog')\n      21 |\n      22 | test('Check Hello World Existed', async ({ page }) => {\n    > 23 |   await expect(page.getByText('Hello Blog')).toBeVisible()\n         |                                              ^\n      24 | })\n      25 |\n      26 | test('Check Blog Existed', async ({ page }) => {\n        at ./task-1.spec.js:23:46\n  2) [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ────────────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.blog-title:has-text(\"Morning\")')\n    Expected: visible\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.blog-title:has-text(\"Morning\")')\n      25 |\n      26 | test('Check Blog Existed', async ({ page }) => {\n    > 27 |   await expect(page.locator('.blog-title:has-text(\"Morning\")')).toBeVisible()\n         |                                                                 ^\n      28 |   await expect(page.getByText('Morning My Friends')).toBeVisible()\n      29 | })\n      30 |\n        at ./task-1.spec.js:27:65\n  3) [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ──────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.blog-title')\n    Expected: visible\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.blog-title')\n      39 |   const blogTitle = page.locator('.blog-title')\n      40 |\n    > 41 |   await expect(blogTitle).toBeVisible()\n         |                           ^\n      42 |\n      43 |   const titleBox = await getOffset(page, '.blog-title')\n      44 |   expect(titleBox.width).toBeLessThanOrEqual(200)\n        at ./task-1.spec.js:41:27\n  4) [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.evaluate: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator(':text(\"Hello Blog\")').first()\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at getOffset (./.index.js:98:10)\n        at ./task-1.spec.js:32:20\n  5) [chromium] › test/task-2.spec.js:22:1 › Check List Item ───────────────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.list-item:has-text(\"Morning\")')\n    Expected: visible\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.list-item:has-text(\"Morning\")')\n      21 |\n      22 | test('Check List Item', async ({ page }) => {\n    > 23 |   await expect(page.locator('.list-item:has-text(\"Morning\")')).toBeVisible()\n         |                                                                ^\n      24 |\n      25 |   const c1 = await getOffset(page, '.list-item:has-text(\"Morning\")')\n      26 |\n        at ./task-2.spec.js:23:64\n  6) [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ─────────────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.list-item:has-text(\"Travel\")')\n    Expected: visible\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.list-item:has-text(\"Travel\")')\n      32 |\n      33 | test('Check Travel Item', async ({ page }) => {\n    > 34 |   await expect(page.locator('.list-item:has-text(\"Travel\")')).toBeVisible()\n         |                                                               ^\n      35 |   await expect(page.getByText('I love traveling!')).toBeHidden()\n      36 |\n      37 |   const c1 = await getOffset(page, '.list-item:has-text(\"Travel\")')\n        at ./task-2.spec.js:34:63\n  7) [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ──────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.evaluate: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator('.list-item:has-text(\"Morning\")').first()\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at getOffset (./.index.js:98:10)\n        at ./task-2.spec.js:46:20\n  8) [chromium] › test/task-5.spec.js:36:1 › Check .visible-count in the top left of Modal ─────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      35 |\n      36 | test('Check .visible-count in the top left of Modal', async ({ page }) => {\n    > 37 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      38 |\n      39 |   const c1 = await getOffset(page, '.visible-count')\n      40 |   const c2 = await getOffset(page, ':text(\"Create Blog\")')\n        at ./task-5.spec.js:37:36\n  9) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      30 |\n      31 | test('Check Add Blog Modal, Open And Close', async ({ page }) => {\n    > 32 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      33 |   await expect(page.getByText('Create Blog')).toBeVisible()\n      34 |   await page.locator('.close-btn').click()\n      35 |   await expect(page.getByText('Create Blog')).toBeHidden()\n        at ./task-4.spec.js:32:36\n  10) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ───────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator('.list-item:has-text(\"Travel\")')\n      21 | test('Check Select List Item', async ({ page }) => {\n      22 |   const travelListItem = page.locator('.list-item:has-text(\"Travel\")')\n    > 23 |   await travelListItem.click()\n         |                        ^\n      24 |   await expect(page.getByText('I love traveling!')).toBeVisible()\n      25 |\n      26 |   const morningListItem = page.locator('.list-item:has-text(\"Morning\")')\n        at ./task-3.spec.js:23:24\n  11) [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      21 |\n      22 | test('Check Record open Modal times', async ({ page }) => {\n    > 23 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      24 |   await expect(page.locator('.visible-count')).toContainText('1')\n      25 |   await page.locator('.close-btn').click()\n      26 |\n        at ./task-5.spec.js:23:36\n  12) [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ───────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      21 |\n      22 | test('Check Close Button place in the right of modal', async ({ page }) => {\n    > 23 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      24 |\n      25 |   const c1 = await getOffset(page, '.close-btn')\n      26 |   const c2 = await getOffset(page, ':text(\"Create Blog\")')\n        at ./task-4.spec.js:23:36\n  13) [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ───────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      20 |\n      21 | test('Check Submit Work Blog', async ({ page }) => {\n    > 22 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      23 |   await page.getByLabel('title').fill('Work')\n      24 |   await page.getByLabel('detail').fill('Work in ByteDance is pleasant!')\n      25 |   await page.locator('.submit-btn').click()\n        at ./task-6.spec.js:22:36\n  14) [chromium] › test/task-7.spec.js:21:1 › Check Blog Length ────────────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toContainText(expected) failed\n    Locator: locator('.blog-list-len')\n    Expected substring: \"2\"\n    Error: element(s) not found\n    Call log:\n      - Expect \"toContainText\" with timeout 5000ms\n      - waiting for locator('.blog-list-len')\n      20 |\n      21 | test('Check Blog Length', async ({ page }) => {\n    > 22 |   await expect(page.locator('.blog-list-len')).toContainText('2')\n         |                                                ^\n      23 |\n      24 |   await page.getByText('Add Blog').click()\n      25 |   await page.getByLabel('title').fill('Len Check')\n        at ./task-7.spec.js:22:48\n  15) [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ─────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      30 |\n      31 | test('Check Submit Family Blog', async ({ page }) => {\n    > 32 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      33 |   await page.getByLabel('title').fill('Family')\n      34 |   await page.getByLabel('detail').fill('I love my family!')\n      35 |   await page.locator('.submit-btn').click()\n        at ./task-6.spec.js:32:36\n  16) [chromium] › test/task-8.spec.js:22:1 › Check Delete Directly ────────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator('.delete-btn:text(\"Delete\")')\n      22 | test('Check Delete Directly', async ({ page }) => {\n      23 |   const deleteBtn = page.locator('.delete-btn:text(\"Delete\")')\n    > 24 |   await deleteBtn.click()\n         |                   ^\n      25 |\n      26 |   const morningListItem = page.locator('.list-item:has-text(\"Morning\")')\n      27 |   await expect(morningListItem).toBeHidden()\n        at ./task-8.spec.js:24:19\n  17) [chromium] › test/task-7.spec.js:37:1 › Check Submit Blog With Check Duplication ─────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      36 |\n      37 | test('Check Submit Blog With Check Duplication', async ({ page }) => {\n    > 38 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      39 |   await page.getByLabel('title').fill('DuplicationCheck')\n      40 |   await page.getByLabel('detail').fill('DuplicationCheck Content 1')\n      41 |\n        at ./task-7.spec.js:38:36\n  18) [chromium] › test/task-6.spec.js:41:1 › Check Keep Mock Data ─────────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.list-item:has-text(\"Morning\")')\n    Expected: visible\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.list-item:has-text(\"Morning\")')\n      40 |\n      41 | test('Check Keep Mock Data', async ({ page }) => {\n    > 42 |   await expect(page.locator('.list-item:has-text(\"Morning\")')).toBeVisible()\n         |                                                                ^\n      43 |   await expect(page.locator('.list-item:has-text(\"Travel\")')).toBeVisible()\n      44 | })\n      45 |\n        at ./task-6.spec.js:42:64\n  19) [chromium] › test/task-8.spec.js:33:1 › Check Create And Delete it ───────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for getByText('Add Blog')\n      32 |\n      33 | test('Check Create And Delete it', async ({ page }) => {\n    > 34 |   await page.getByText('Add Blog').click()\n         |                                    ^\n      35 |   await page.getByLabel('title').fill('DeleteTest')\n      36 |   await page.getByLabel('detail').fill('Delete Test Content')\n      37 |   await page.locator('.submit-btn').click()\n        at ./task-8.spec.js:34:36\n  20) [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ────────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator('.delete-btn:text(\"Delete\")')\n      62 |\n      63 | test('Test Delete all items', async ({ page }) => {\n    > 64 |   await page.locator('.delete-btn:text(\"Delete\")').click()\n         |                                                    ^\n      65 |   await page.locator('.delete-btn:text(\"Delete\")').click()\n      66 |\n      67 |   await expect(page.getByText('Morning')).toBeHidden()\n        at ./task-8.spec.js:64:52\n  21) [chromium] › test/task-9.spec.js:49:1 › Check Edit Duplication Check ─────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator('.edit-btn:text(\"Edit\")')\n      49 | test('Check Edit Duplication Check', async ({ page }) => {\n      50 |   const editBtn = page.locator('.edit-btn:text(\"Edit\")')\n    > 51 |   await editBtn.click()\n         |                 ^\n      52 |   await page.getByLabel('title').fill('Travel') // Travel Blog Exist\n      53 |   await page.getByLabel('detail').fill('Travel Duplication Check!')\n      54 |\n        at ./task-9.spec.js:51:17\n  22) [chromium] › test/task-9.spec.js:22:1 › Check Edit Form Title Change ─────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator('.edit-btn:text(\"Edit\")')\n      22 | test('Check Edit Form Title Change', async ({ page }) => {\n      23 |   const editBtn = page.locator('.edit-btn:text(\"Edit\")')\n    > 24 |   await editBtn.click()\n         |                 ^\n      25 |   await expect(page.getByText('Edit Blog')).toBeVisible()\n      26 |   await expect(page.getByText('Create Blog')).toBeHidden()\n      27 |   await page.locator('.close-btn').click()\n        at ./task-9.spec.js:24:17\n  23) [chromium] › test/task-8.spec.js:50:1 › Test Delete Button in the top right of Main ──────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.evaluate: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator('.delete-btn:text(\"Delete\")').first()\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at getOffset (./.index.js:98:10)\n        at ./task-8.spec.js:51:20\n  24) [chromium] › test/task-9.spec.js:35:1 › Check Edit Directly ──────────────────────────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.click: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator('.edit-btn:text(\"Edit\")')\n      35 | test('Check Edit Directly', async ({ page }) => {\n      36 |   const editBtn = page.locator('.edit-btn:text(\"Edit\")')\n    > 37 |   await editBtn.click()\n         |                 ^\n      38 |   await page.getByLabel('title').fill('Night')\n      39 |   await page.getByLabel('detail').fill('Good Night bro!')\n      40 |   await page.locator('.submit-btn').click()\n        at ./task-9.spec.js:37:17\n  25) [chromium] › test/task-9.spec.js:68:1 › Test Edit Button in the top right of Main ────────────\n    Test timeout of 5000ms exceeded.\n    Error: locator.evaluate: Test timeout of 5000ms exceeded.\n    Call log:\n      - waiting for locator('.edit-btn:text(\"Edit\")').first()\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at getOffset (./.index.js:98:10)\n        at ./task-9.spec.js:69:20\n  25 failed\n    [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ──────────────────────────────\n    [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ─────────────────────────────────────\n    [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ─────────────────────\n    [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ───────────────────────────\n    [chromium] › test/task-2.spec.js:22:1 › Check List Item ────────────────────────────────────────\n    [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ──────────────────────────────────────\n    [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ───────────────────\n    [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ─────────────────────────────────\n    [chromium] › test/task-4.spec.js:22:1 › Check Close Button place in the right of modal ─────────\n    [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ───────────────────\n    [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ──────────────────────────\n    [chromium] › test/task-5.spec.js:36:1 › Check .visible-count in the top left of Modal ──────────\n    [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ─────────────────────────────────\n    [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ───────────────────────────────\n    [chromium] › test/task-6.spec.js:41:1 › Check Keep Mock Data ───────────────────────────────────\n    [chromium] › test/task-7.spec.js:21:1 › Check Blog Length ──────────────────────────────────────\n    [chromium] › test/task-7.spec.js:37:1 › Check Submit Blog With Check Duplication ───────────────\n    [chromium] › test/task-8.spec.js:22:1 › Check Delete Directly ──────────────────────────────────\n    [chromium] › test/task-8.spec.js:33:1 › Check Create And Delete it ─────────────────────────────\n    [chromium] › test/task-8.spec.js:50:1 › Test Delete Button in the top right of Main ────────────\n    [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ──────────────────────────────────\n    [chromium] › test/task-9.spec.js:22:1 › Check Edit Form Title Change ───────────────────────────\n    [chromium] › test/task-9.spec.js:35:1 › Check Edit Directly ────────────────────────────────────\n    [chromium] › test/task-9.spec.js:49:1 › Check Edit Duplication Check ───────────────────────────\n    [chromium] › test/task-9.spec.js:68:1 › Test Edit Button in the top right of Main ──────────────"
}
```
        
        
*Response:*


```vue
App.vue
<template>
  <div class="App">
    <Header @add-blog="showBlogForm = true" />
    <Main 
      ref="mainRef"
    />
    <BlogForm 
      v-if="showBlogForm"
      :visible-count="modalOpenCount"
      :is-edit-mode="isEditMode"
      :edit-data="editData"
      @close="closeBlogForm"
      @submit="handleBlogSubmit"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import Header from './components/Header.vue'
import Main from './components/Main.vue'
import BlogForm from './components/BlogForm.vue'
import { provideBlogContext } from './context/BlogContext'
import { useEdit } from './composables/useEdit'

const showBlogForm = ref(false)
const modalOpenCount = ref(0)
const mainRef = ref()

const { addBlog } = provideBlogContext()
const { isEditMode, editData, showEditForm, closeEditForm } = useEdit()

function handleBlogSubmit(blogData: { title: string; detail: string }) {
  addBlog(blogData)
  showBlogForm.value = false
}

function closeBlogForm() {
  showBlogForm.value = false
  closeEditForm()
}

// Watch for when modal becomes visible and increment count
watch(showBlogForm, (newValue) => {
  if (newValue) {
    modalOpenCount.value++
  }
})

// Watch for edit mode changes
watch(showEditForm, (newValue) => {
  showBlogForm.value = newValue
})
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  line-height: 1.6;
  color: #333;
}

.App {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}
</style>
```
  
  

```vue
components/Blog.vue
<template>
  <div class="blog">
    <div class="action-buttons">
      <button class="edit-btn" @click="handleEdit">
        Edit
      </button>
      <button class="delete-btn" @click="handleDelete">
        Delete
      </button>
    </div>
    <h2 class="blog-title">{{ title }}</h2>
    <p class="blog-detail">{{ detail }}</p>
  </div>
</template>

<script setup lang="ts">
import { useDelete } from '../composables/useDelete'
import { useEdit } from '../composables/useEdit'

const props = defineProps<{
  title: string
  detail: string
}>()

const { handleDelete } = useDelete()
const { handleEdit } = useEdit()
</script>

<style scoped>
.blog {
  margin-bottom: 1rem;
  position: relative;
  padding: 1rem;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.action-buttons {
  position: absolute;
  top: 1rem;
  right: 1rem;
  display: flex;
  gap: 0.5rem;
  z-index: 10;
}

.edit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
  font-size: 0.875rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 6px rgba(59, 130, 246, 0.3);
}

.edit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-1px);
  box-shadow: 0 3px 8px rgba(59, 130, 246, 0.4);
}

.edit-btn:active {
  transform: translateY(0);
}

.delete-btn {
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
  color: white;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
  font-size: 0.875rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 6px rgba(239, 68, 68, 0.3);
}

.delete-btn:hover {
  background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);
  transform: translateY(-1px);
  box-shadow: 0 3px 8px rgba(239, 68, 68, 0.4);
}

.delete-btn:active {
  transform: translateY(0);
}

.blog-title {
  width: fit-content;
  font-size: 24px;
  margin: 0 0 0.5rem 0;
  padding-right: 6rem;
}

.blog-detail {
  margin: 0;
  color: #666;
  line-height: 1.6;
}
</style>
```
  
  

```vue
components/BlogForm.vue
<template>
  <div class="modal-overlay" @click="closeModal">
    <div class="modal-container" @click.stop>
      <div class="visible-count">{{ visibleCount }}</div>
      <div class="modal-header">
        <h2 class="modal-title">{{ isEditMode ? 'Edit Blog' : 'Create Blog' }}</h2>
        <button class="close-btn" @click="closeModal">&times;</button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="submitForm">
          <div class="form-group">
            <label for="title">Title</label>
            <input 
              id="title"
              v-model="formData.title"
              type="text" 
              placeholder="Enter blog title..."
              required
              :class="{ 'error': titleError }"
            />
            <div v-if="titleError" class="error-message">{{ titleError }}</div>
          </div>
          <div class="form-group">
            <label for="detail">Detail</label>
            <textarea 
              id="detail"
              v-model="formData.detail"
              placeholder="Enter blog detail..."
              rows="6"
              required
            ></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">Cancel</button>
            <button type="submit" class="submit-btn">{{ isEditMode ? 'Update Blog' : 'Add Blog' }}</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import { useBlogContext } from '../context/BlogContext'

const props = defineProps<{
  visibleCount: number
  isEditMode?: boolean
  editData?: { title: string; detail: string }
}>()

const emit = defineEmits<{
  close: []
  submit: [{ title: string; detail: string }]
}>()

const { checkTitleExists, updateBlog } = useBlogContext()

const formData = ref({
  title: '',
  detail: ''
})

const titleError = ref('')
const originalTitle = ref('')

// Watch for edit data changes
watch(() => props.editData, (newEditData) => {
  if (newEditData && props.isEditMode) {
    formData.value = { ...newEditData }
    originalTitle.value = newEditData.title
  }
}, { immediate: true })

function closeModal() {
  emit('close')
  formData.value = { title: '', detail: '' }
  titleError.value = ''
  originalTitle.value = ''
}

function submitForm() {
  titleError.value = ''
  
  if (formData.value.title.trim() && formData.value.detail.trim()) {
    // Check for title duplication (but allow the same title if editing)
    if (!props.isEditMode || formData.value.title.trim() !== originalTitle.value) {
      if (checkTitleExists(formData.value.title.trim())) {
        titleError.value = 'A blog with this title already exists'
        return
      }
    }
    
    const blogData = { 
      title: formData.value.title.trim(), 
      detail: formData.value.detail.trim() 
    }
    
    if (props.isEditMode) {
      updateBlog(originalTitle.value, blogData)
    }
    
    emit('submit', blogData)
    formData.value = { title: '', detail: '' }
    originalTitle.value = ''
  }
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-container {
  background: white;
  border-radius: 16px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25);
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
  animation: slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
}

.visible-count {
  position: absolute;
  top: 1rem;
  left: 1rem;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 0.25rem 0.5rem;
  border-radius: 4px;
  font-size: 0.875rem;
  font-weight: 600;
  z-index: 10;
}

.modal-header {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  padding: 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  position: relative;
}

.modal-title {
  margin: 0;
  font-size: 1.5rem;
  font-weight: 700;
}

.close-btn {
  background: none;
  border: none;
  color: white;
  font-size: 2rem;
  cursor: pointer;
  padding: 0;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 6px;
  transition: all 0.2s ease;
  line-height: 1;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: scale(1.1);
}

.modal-body {
  padding: 2rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #374151;
  font-size: 0.875rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 0.875rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  font-family: inherit;
  box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
  background-color: #fefefe;
}

.form-group input.error {
  border-color: #ef4444;
  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);
}

.error-message {
  color: #ef4444;
  font-size: 0.875rem;
  margin-top: 0.5rem;
  font-weight: 500;
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.cancel-btn,
.submit-btn {
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: none;
  position: relative;
  overflow: hidden;
}

.cancel-btn {
  background: #f3f4f6;
  color: #6b7280;
  border: 2px solid #e5e7eb;
}

.cancel-btn:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-1px);
}

.submit-btn {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  box-shadow: 0 2px 8px rgba(59, 130, 246, 0.3);
}

.submit-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.4);
}

.submit-btn:active {
  transform: translateY(0);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}
</style>
```
  
  

```vue
components/BlogList.vue
<template>
  <div class="blog-list">
    <div 
      v-for="blog in blogs" 
      :key="blog.title" 
      class="list-item"
      :class="{ selected: selectedBlogTitle === blog.title }"
      @click="selectBlog(blog.title)"
    >
      {{ blog.title }}
    </div>
  </div>
</template>

<script setup lang="ts">
import { useBlogContext } from '../context/BlogContext'

const { blogs, selectedBlogTitle, selectBlog } = useBlogContext()
</script>

<style scoped>
.blog-list {
  width: 300px;
  border-right: 1px solid #e5e7eb;
  padding: 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
}

.list-item {
  height: 40px;
  display: flex;
  align-items: center;
  padding: 0 1rem;
  border: 1px solid #d1d5db;
  border-radius: 8px;
  background-color: #ffffff;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-sizing: border-box;
  font-weight: 500;
  color: #374151;
  position: relative;
  overflow: hidden;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.list-item:before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  width: 0;
  height: 100%;
  background: linear-gradient(90deg, #3b82f6, #1d4ed8);
  transition: width 0.3s ease;
}

.list-item:hover {
  background-color: #f8fafc;
  border-color: #3b82f6;
  color: #1d4ed8;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.15);
}

.list-item:hover:before {
  width: 3px;
}

.list-item.selected {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
  border-color: #1e40af;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
  font-weight: 600;
}

.list-item.selected:before {
  width: 100%;
  background: rgba(255, 255, 255, 0.1);
}

.list-item.selected:hover {
  transform: translateX(6px);
  box-shadow: 0 6px 16px rgba(59, 130, 246, 0.4);
}
</style>
```
  
  

```vue
components/Header.vue
<template>
  <div class="header">
    <span class="header-title">Hello Blog</span>
    <span class="blog-list-len">({{ blogs.length }})</span>
    <button class="add-blog-btn" @click="$emit('add-blog')">
      Add Blog
    </button>
  </div>
</template>

<script setup lang="ts">
import { useBlogContext } from '../context/BlogContext'

defineEmits<{
  'add-blog': []
}>()

const { blogs } = useBlogContext()
</script>

<style scoped>
.header {
  background-color: #3b82f6;
  color: white;
  padding: 1rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 2rem;
  font-weight: bold;
  height: 80px;
  box-sizing: border-box;
}

.header-title {
  flex: 1;
  text-align: center;
}

.blog-list-len {
  font-size: 1.2rem;
  margin-left: 0.5rem;
  color: rgba(255, 255, 255, 0.8);
  font-weight: normal;
}

.add-blog-btn {
  background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
  color: white;
  border: none;
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 8px rgba(30, 64, 175, 0.3);
  position: relative;
  overflow: hidden;
}

.add-blog-btn:before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
  transition: left 0.5s;
}

.add-blog-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(30, 64, 175, 0.4);
}

.add-blog-btn:hover:before {
  left: 100%;
}

.add-blog-btn:active {
  transform: translateY(0);
}
</style>
```
  
  

```vue
components/Main.vue
<template>
  <div class="main">
    <BlogList />
    <div class="blog-content">
      <Blog 
        v-if="blogs.length > 0"
        :title="selectedBlog.title" 
        :detail="selectedBlog.detail" 
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import Blog from './Blog.vue'
import BlogList from './BlogList.vue'
import { useBlogContext } from '../context/BlogContext'

const { blogs, selectedBlog } = useBlogContext()
</script>

<style scoped>
.main {
  padding: 0;
  height: calc(100vh - 80px);
  display: flex;
  flex-direction: row;
  align-items: stretch;
  justify-content: flex-start;
  flex: 1;
}

.blog-content {
  flex: 1;
  padding: 1rem;
  overflow: auto;
  background: #f8fafc;
}
</style>
```
  
  

```ts
composables/useDelete.ts
import { useBlogContext } from '../context/BlogContext'

export function useDelete() {
  const { blogs, selectedBlogTitle, selectBlog } = useBlogContext()

  function handleDelete() {
    const currentIndex = blogs.value.findIndex(blog => blog.title === selectedBlogTitle.value)
    
    if (currentIndex === -1) {
      return
    }

    blogs.value.splice(currentIndex, 1)
    
    if (blogs.value.length > 0) {
      const newIndex = currentIndex >= blogs.value.length ? blogs.value.length - 1 : currentIndex
      selectBlog(blogs.value[newIndex].title)
    } else {
      selectedBlogTitle.value = ''
    }
  }

  return {
    handleDelete
  }
}
```
  
  

```ts
composables/useEdit.ts
import { ref } from 'vue'
import { useBlogContext } from '../context/BlogContext'

export function useEdit() {
  const { selectedBlog } = useBlogContext()
  
  const isEditMode = ref(false)
  const showEditForm = ref(false)
  const editData = ref<{ title: string; detail: string }>({ title: '', detail: '' })

  function handleEdit() {
    isEditMode.value = true
    editData.value = { ...selectedBlog.value }
    showEditForm.value = true
  }

  function closeEditForm() {
    isEditMode.value = false
    showEditForm.value = false
    editData.value = { title: '', detail: '' }
  }

  return {
    isEditMode,
    showEditForm,
    editData,
    handleEdit,
    closeEditForm
  }
}
```
  
  

```ts
context/BlogContext.ts
import { inject, provide, ref, computed, type Ref, type ComputedRef } from 'vue'

interface Blog {
  title: string
  detail: string
}

interface BlogContextType {
  blogs: Ref<Blog[]>
  selectedBlogTitle: Ref<string>
  selectedBlog: ComputedRef<Blog>
  addBlog: (blog: Blog) => void
  selectBlog: (title: string) => void
  checkTitleExists: (title: string) => boolean
  updateBlog: (originalTitle: string, updatedBlog: Blog) => void
}

const BlogContextKey = Symbol('BlogContext')

export function provideBlogContext() {
  const blogs = ref<Blog[]>([
    {
      title: 'Morning',
      detail: 'Morning My Friends'
    },
    {
      title: 'Travel',
      detail: 'I love traveling!'
    }
  ])

  const selectedBlogTitle = ref(blogs.value[0]?.title || '')

  const selectedBlog = computed(() => {
    return blogs.value.find(blog => blog.title === selectedBlogTitle.value) || { title: '', detail: '' }
  })

  function addBlog(blog: Blog) {
    blogs.value.push(blog)
    selectedBlogTitle.value = blog.title
  }

  function selectBlog(title: string) {
    selectedBlogTitle.value = title
  }

  function checkTitleExists(title: string): boolean {
    return blogs.value.some(blog => blog.title === title)
  }

  function updateBlog(originalTitle: string, updatedBlog: Blog) {
    const index = blogs.value.findIndex(blog => blog.title === originalTitle)
    if (index !== -1) {
      blogs.value[index] = updatedBlog
      selectedBlogTitle.value = updatedBlog.title
    }
  }

  const context: BlogContextType = {
    blogs,
    selectedBlogTitle,
    selectedBlog,
    addBlog,
    selectBlog,
    checkTitleExists,
    updateBlog
  }

  provide(BlogContextKey, context)
  return context
}

export function useBlogContext(): BlogContextType {
  const context = inject(BlogContextKey)
  if (!context) {
    throw new Error('useBlogContext must be used within a component that provides BlogContext')
  }
  return context
}
```
  
  

```ts
main.ts
import { createApp } from 'vue'
import App from './App.vue'

const app = createApp(App)
app.mount('#app')
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/vue@0.0.1 test
> npx @web-bench/test-util 9
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec 
Running 25 tests using 6 workers
  1) [chromium] › test/task-1.spec.js:26:1 › Check Blog Existed ────────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.blog-title:has-text("Morning")')
    Expected: visible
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
  2) [chromium] › test/task-1.spec.js:22:1 › Check Hello World Existed ─────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Hello Blog')
    Expected: visible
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
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Morning")')
    Expected: visible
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
  4) [chromium] › test/task-2.spec.js:33:1 › Check Travel Item ─────────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Travel")')
    Expected: visible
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
  5) [chromium] › test/task-1.spec.js:38:1 › Check blog-title fit-content ──────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.blog-title')
    Expected: visible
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
  6) [chromium] › test/task-1.spec.js:31:1 › Check Header is on the top of Main ────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.evaluate: Test timeout of 5000ms exceeded.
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
  7) [chromium] › test/task-3.spec.js:21:1 › Check Select List Item ────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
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
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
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
  9) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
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
  10) [chromium] › test/task-5.spec.js:36:1 › Check .visible-count in the top left of Modal ────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      35 |
      36 | test('Check .visible-count in the top left of Modal', async ({ page }) => {
    > 37 |   await page.getByText('Add Blog').click()
         |                                    ^
      38 |
      39 |   const c1 = await getOffset(page, '.visible-count')
      40 |   const c2 = await getOffset(page, ':text("Create Blog")')
        at ./task-5.spec.js:37:36
  11) [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      21 |
      22 | test('Check Record open Modal times', async ({ page }) => {
    > 23 |   await page.getByText('Add Blog').click()
         |                                    ^
      24 |   await expect(page.locator('.visible-count')).toContainText('1')
      25 |   await page.locator('.close-btn').click()
      26 |
        at ./task-5.spec.js:23:36
  12) [chromium] › test/task-2.spec.js:45:1 › Check List Layout from Left to Right ─────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.evaluate: Test timeout of 5000ms exceeded.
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
  13) [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ─────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      30 |
      31 | test('Check Submit Family Blog', async ({ page }) => {
    > 32 |   await page.getByText('Add Blog').click()
         |                                    ^
      33 |   await page.getByLabel('title').fill('Family')
      34 |   await page.getByLabel('detail').fill('I love my family!')
      35 |   await page.locator('.submit-btn').click()
        at ./task-6.spec.js:32:36
  14) [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ───────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      20 |
      21 | test('Check Submit Work Blog', async ({ page }) => {
    > 22 |   await page.getByText('Add Blog').click()
         |                                    ^
      23 |   await page.getByLabel('title').fill('Work')
      24 |   await page.getByLabel('detail').fill('Work in ByteDance is pleasant!')
      25 |   await page.locator('.submit-btn').click()
        at ./task-6.spec.js:22:36
  15) [chromium] › test/task-6.spec.js:41:1 › Check Keep Mock Data ─────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.list-item:has-text("Morning")')
    Expected: visible
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.list-item:has-text("Morning")')
      40 |
      41 | test('Check Keep Mock Data', async ({ page }) => {
    > 42 |   await expect(page.locator('.list-item:has-text("Morning")')).toBeVisible()
         |                                                                ^
      43 |   await expect(page.locator('.list-item:has-text("Travel")')).toBeVisible()
      44 | })
      45 |
        at ./task-6.spec.js:42:64
  16) [chromium] › test/task-7.spec.js:21:1 › Check Blog Length ────────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: expect(locator).toContainText(expected) failed
    Locator: locator('.blog-list-len')
    Expected substring: "2"
    Error: element(s) not found
    Call log:
      - Expect "toContainText" with timeout 5000ms
      - waiting for locator('.blog-list-len')
      20 |
      21 | test('Check Blog Length', async ({ page }) => {
    > 22 |   await expect(page.locator('.blog-list-len')).toContainText('2')
         |                                                ^
      23 |
      24 |   await page.getByText('Add Blog').click()
      25 |   await page.getByLabel('title').fill('Len Check')
        at ./task-7.spec.js:22:48
  17) [chromium] › test/task-8.spec.js:22:1 › Check Delete Directly ────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.delete-btn:text("Delete")')
      22 | test('Check Delete Directly', async ({ page }) => {
      23 |   const deleteBtn = page.locator('.delete-btn:text("Delete")')
    > 24 |   await deleteBtn.click()
         |                   ^
      25 |
      26 |   const morningListItem = page.locator('.list-item:has-text("Morning")')
      27 |   await expect(morningListItem).toBeHidden()
        at ./task-8.spec.js:24:19
  18) [chromium] › test/task-7.spec.js:37:1 › Check Submit Blog With Check Duplication ─────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      36 |
      37 | test('Check Submit Blog With Check Duplication', async ({ page }) => {
    > 38 |   await page.getByText('Add Blog').click()
         |                                    ^
      39 |   await page.getByLabel('title').fill('DuplicationCheck')
      40 |   await page.getByLabel('detail').fill('DuplicationCheck Content 1')
      41 |
        at ./task-7.spec.js:38:36
  19) [chromium] › test/task-8.spec.js:33:1 › Check Create And Delete it ───────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for getByText('Add Blog')
      32 |
      33 | test('Check Create And Delete it', async ({ page }) => {
    > 34 |   await page.getByText('Add Blog').click()
         |                                    ^
      35 |   await page.getByLabel('title').fill('DeleteTest')
      36 |   await page.getByLabel('detail').fill('Delete Test Content')
      37 |   await page.locator('.submit-btn').click()
        at ./task-8.spec.js:34:36
  20) [chromium] › test/task-9.spec.js:22:1 › Check Edit Form Title Change ─────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.edit-btn:text("Edit")')
      22 | test('Check Edit Form Title Change', async ({ page }) => {
      23 |   const editBtn = page.locator('.edit-btn:text("Edit")')
    > 24 |   await editBtn.click()
         |                 ^
      25 |   await expect(page.getByText('Edit Blog')).toBeVisible()
      26 |   await expect(page.getByText('Create Blog')).toBeHidden()
      27 |   await page.locator('.close-btn').click()
        at ./task-9.spec.js:24:17
  21) [chromium] › test/task-9.spec.js:49:1 › Check Edit Duplication Check ─────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.edit-btn:text("Edit")')
      49 | test('Check Edit Duplication Check', async ({ page }) => {
      50 |   const editBtn = page.locator('.edit-btn:text("Edit")')
    > 51 |   await editBtn.click()
         |                 ^
      52 |   await page.getByLabel('title').fill('Travel') // Travel Blog Exist
      53 |   await page.getByLabel('detail').fill('Travel Duplication Check!')
      54 |
        at ./task-9.spec.js:51:17
  22) [chromium] › test/task-8.spec.js:50:1 › Test Delete Button in the top right of Main ──────────
    Test timeout of 5000ms exceeded.
    Error: locator.evaluate: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.delete-btn:text("Delete")').first()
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
        at ./task-8.spec.js:51:20
  23) [chromium] › test/task-9.spec.js:35:1 › Check Edit Directly ──────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.edit-btn:text("Edit")')
      35 | test('Check Edit Directly', async ({ page }) => {
      36 |   const editBtn = page.locator('.edit-btn:text("Edit")')
    > 37 |   await editBtn.click()
         |                 ^
      38 |   await page.getByLabel('title').fill('Night')
      39 |   await page.getByLabel('detail').fill('Good Night bro!')
      40 |   await page.locator('.submit-btn').click()
        at ./task-9.spec.js:37:17
  24) [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ────────────────────────────────
    Test timeout of 5000ms exceeded.
    Error: locator.click: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.delete-btn:text("Delete")')
      62 |
      63 | test('Test Delete all items', async ({ page }) => {
    > 64 |   await page.locator('.delete-btn:text("Delete")').click()
         |                                                    ^
      65 |   await page.locator('.delete-btn:text("Delete")').click()
      66 |
      67 |   await expect(page.getByText('Morning')).toBeHidden()
        at ./task-8.spec.js:64:52
  25) [chromium] › test/task-9.spec.js:68:1 › Test Edit Button in the top right of Main ────────────
    Test timeout of 5000ms exceeded.
    Error: locator.evaluate: Test timeout of 5000ms exceeded.
    Call log:
      - waiting for locator('.edit-btn:text("Edit")').first()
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
        at ./task-9.spec.js:69:20
  25 failed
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
    [chromium] › test/task-5.spec.js:22:1 › Check Record open Modal times ──────────────────────────
    [chromium] › test/task-5.spec.js:36:1 › Check .visible-count in the top left of Modal ──────────
    [chromium] › test/task-6.spec.js:21:1 › Check Submit Work Blog ─────────────────────────────────
    [chromium] › test/task-6.spec.js:31:1 › Check Submit Family Blog ───────────────────────────────
    [chromium] › test/task-6.spec.js:41:1 › Check Keep Mock Data ───────────────────────────────────
    [chromium] › test/task-7.spec.js:21:1 › Check Blog Length ──────────────────────────────────────
    [chromium] › test/task-7.spec.js:37:1 › Check Submit Blog With Check Duplication ───────────────
    [chromium] › test/task-8.spec.js:22:1 › Check Delete Directly ──────────────────────────────────
    [chromium] › test/task-8.spec.js:33:1 › Check Create And Delete it ─────────────────────────────
    [chromium] › test/task-8.spec.js:50:1 › Test Delete Button in the top right of Main ────────────
    [chromium] › test/task-8.spec.js:63:1 › Test Delete all items ──────────────────────────────────
    [chromium] › test/task-9.spec.js:22:1 › Check Edit Form Title Change ───────────────────────────
    [chromium] › test/task-9.spec.js:35:1 › Check Edit Directly ────────────────────────────────────
    [chromium] › test/task-9.spec.js:49:1 › Check Edit Duplication Check ───────────────────────────
    [chromium] › test/task-9.spec.js:68:1 › Test Edit Button in the top right of Main ──────────────


			  
			  
