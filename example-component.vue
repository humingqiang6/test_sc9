<template>
  <div class="example-container">
    <h2>Vue 自定义聚焦指令示例</h2>
    
    <!-- 使用基础聚焦指令 -->
    <div class="input-group">
      <label>基础聚焦指令:</label>
      <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    </div>
    
    <!-- 条件聚焦 -->
    <div class="input-group">
      <label>条件聚焦:</label>
      <input v-focus="shouldFocus" type="text" placeholder="根据条件决定是否聚焦" />
      <button @click="toggleFocus">切换聚焦状态</button>
    </div>
    
    <!-- 聚焦并选择内容 -->
    <div class="input-group">
      <label>聚焦并选择内容:</label>
      <input v-focus:select="true" type="text" value="这段文字会被自动选中" />
    </div>
    
    <p>说明：v-focus 指令会在元素挂载时自动聚焦到输入框</p>
  </div>
</template>

<script>
export default {
  name: 'ExampleComponent',
  directives: {
    focus: {
      mounted(el, binding) {
        // 默认聚焦行为
        if (binding.value !== false) {
          setTimeout(() => {
            el.focus();
            
            // 如果参数是 'select'，则选择文本
            if (binding.arg === 'select') {
              el.select();
            }
          }, 0);
        }
      },
      updated(el, binding) {
        // 当绑定值更新时，根据值决定是否聚焦
        if (binding.value) {
          setTimeout(() => el.focus(), 0);
        }
      }
    }
  },
  data() {
    return {
      shouldFocus: true
    }
  },
  methods: {
    toggleFocus() {
      this.shouldFocus = !this.shouldFocus
    }
  }
}
</script>

<style scoped>
.example-container {
  max-width: 600px;
  margin: 20px auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.input-group {
  margin-bottom: 20px;
}

.input-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.input-group input {
  padding: 8px 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  width: 100%;
  max-width: 300px;
}

.input-group button {
  margin-top: 5px;
  padding: 6px 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.input-group button:hover {
  background-color: #0056b3;
}
</style>