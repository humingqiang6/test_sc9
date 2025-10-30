// focus-directive-plugin.js
// Vue 自定义聚焦指令插件

import { nextTick } from 'vue'

const FocusDirective = {
  // Vue 3 的写法
  mounted(el, binding) {
    // 等待下一帧再聚焦，确保DOM已渲染完成
    nextTick(() => {
      el.focus()
      
      // 如果有绑定值，可以控制是否聚焦
      if (binding.value !== undefined && binding.value !== true) {
        return
      }
      
      // 如果有设置选择内容
      if (binding.arg === 'select') {
        el.select()
      }
    })
  },
  // 当绑定元素更新时
  updated(el, binding) {
    if (binding.value) {
      nextTick(() => el.focus())
    }
  }
}

// Vue 2 的写法
const FocusDirectiveV2 = {
  inserted(el, binding) {
    this.$nextTick(() => {
      el.focus()
      
      if (binding.value !== undefined && binding.value !== true) {
        return
      }
      
      if (binding.arg === 'select') {
        el.select()
      }
    })
  },
  componentUpdated(el, binding) {
    if (binding.value) {
      this.$nextTick(() => el.focus())
    }
  }
}

// 为了兼容性，这里提供一个基础版本
const FocusDirectiveUniversal = {
  mounted(el) {
    // 延迟聚焦，确保DOM渲染完成
    setTimeout(() => {
      el.focus()
    }, 0)
  },
  // Vue 2
  inserted(el) {
    setTimeout(() => {
      el.focus()
    }, 0)
  }
}

export default {
  install(Vue) {
    Vue.directive('focus', FocusDirectiveUniversal)
  },
  directive: FocusDirectiveUniversal
}