<template>
  <div class="container">
    <h2>Vue自定义聚焦指令示例</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会自动获得焦点" 
      class="input-field"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框没有聚焦指令" 
      class="input-field"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 当被绑定的元素挂载到DOM时...
      mounted(el) {
        // 聚焦元素
        el.focus();
      },
      // 在元素的父组件更新后调用
      updated(el) {
        // 可选：在更新后再次聚焦
        // el.focus();
      }
    }
  }
}
</script>

<style scoped>
.container {
  padding: 20px;
  font-family: Arial, sans-serif;
}

.input-field {
  padding: 10px;
  font-size: 16px;
  border: 2px solid #ccc;
  border-radius: 4px;
  margin: 5px 0;
}

.input-field:focus {
  border-color: #007bff;
  outline: none;
  box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
}
</style>