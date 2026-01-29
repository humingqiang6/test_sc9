<template>
  <div>
    <h2>自定义 v-focus 指令示例</h2>
    <input type="text" v-focus placeholder="页面加载后自动聚焦" />
    <button @click="manualFocus">点击聚焦输入框</button>
    <input
      type="text"
      ref="manualInput"
      placeholder="通过方法聚焦"
    />
  </div>
</template>

<script>
// 定义自定义指令 - 聚焦
const focusDirective = {
  // 指令第一次绑定到元素时调用
  mounted(el) {
    el.focus()
  },
  // 组件更新时调用
  updated(el) {
    el.focus()
  }
}

export default {
  name: 'FocusDirectiveExample',
  directives: {
    focus: focusDirective
  },
  methods: {
    manualFocus() {
      this.$refs.manualInput.focus()
    }
  }
}
</script>

<style scoped>
h2 {
  color: #333;
}
input {
  margin: 10px 0;
  padding: 8px 12px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
button {
  padding: 8px 16px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
button:hover {
  background-color: #369870;
}
</style>
