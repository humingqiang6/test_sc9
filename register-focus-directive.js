// register-focus-directive.js
// 全局注册聚焦指令

// 定义聚焦指令
const focusDirective = {
  mounted(el, binding) {
    // 确保元素是可聚焦的
    if (el && typeof el.focus === 'function') {
      // 默认情况下，如果未提供绑定值或绑定值为真，则聚焦
      const shouldFocus = binding.value !== undefined ? binding.value : true;
      
      if (shouldFocus) {
        // 使用 setTimeout 确保 DOM 已完全渲染
        setTimeout(() => {
          el.focus();
          
          // 如果指令有参数且为 'select'，则选择输入框中的所有文本
          if (binding.arg === 'select') {
            if (el.select) {
              el.select();
            }
          }
          
          // 如果有修饰符 'center'，可以滚动到元素中心
          if (binding.modifiers.center) {
            el.scrollIntoView({ block: 'center', behavior: 'smooth' });
          }
        }, 0);
      }
    }
  },
  updated(el, binding) {
    // 在更新时，根据绑定值决定是否聚焦
    if (binding.value) {
      setTimeout(() => {
        if (el && typeof el.focus === 'function') {
          el.focus();
        }
      }, 0);
    }
  }
};

// 导出指令定义
export { focusDirective };

// 如果要作为插件使用，可以这样导出
export default {
  install(app) {
    app.directive('focus', focusDirective);
  }
};