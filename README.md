# Vue 聚焦指令

这个项目包含了一个Vue自定义指令，用于在元素挂载时自动聚焦到输入框。

## 文件说明

- `focus-input-directive.vue` - 包含基本聚焦指令的Vue组件示例
- `focus-directive-plugin.js` - 包含多种Vue版本兼容的聚焦指令实现
- `register-focus-directive.js` - 用于全局注册聚焦指令的插件
- `example-component.vue` - 使用聚焦指令的示例组件

## 使用方法

### 方法1：在组件内部定义指令

```vue
<template>
  <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
</template>

<script>
export default {
  directives: {
    focus: {
      mounted(el) {
        el.focus()
      }
    }
  }
}
</script>
```

### 方法2：全局注册指令

```javascript
// main.js
import { createApp } from 'vue'
import App from './App.vue'
import FocusDirectivePlugin from './register-focus-directive.js'

const app = createApp(App)
app.use(FocusDirectivePlugin)
app.mount('#app')
```

然后在任何组件中使用：

```vue
<template>
  <input v-focus type="text" />
</template>
```

### 方法3：高级用法

```vue
<template>
  <!-- 基础聚焦 -->
  <input v-focus type="text" />
  
  <!-- 条件聚焦 -->
  <input v-focus="shouldFocus" type="text" />
  
  <!-- 聚焦并选择全部文本 -->
  <input v-focus:select type="text" value="预填充文本" />
  
  <!-- 带修饰符的聚焦（滚动到中心） -->
  <input v-focus.center type="text" />
</template>
```

## 指令功能

- 自动聚焦到输入框、文本域或其他可聚焦元素
- 支持条件聚焦（根据绑定值决定是否聚焦）
- 支持聚焦时选择全部文本
- 支持聚焦时滚动到元素中心
- 兼容Vue 2和Vue 3