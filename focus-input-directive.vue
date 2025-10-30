<template>
  <div>
    <h2>Vue 自定义指令 - 聚焦输入框示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义自定义指令 'focus'
    focus: {
      // 当被绑定的元素挂载到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus()
      }
    }
  },
  mounted() {
    // 也可以在组件挂载后手动聚焦
    // this.$nextTick(() => {
    //   const input = this.$el.querySelector('input')
    //   if (input) {
    //     input.focus()
    //   }
    // })
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px 12px;
  margin: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

input:focus {
  border-color: #409eff;
  outline: none;
  box-shadow: 0 0 5px rgba(64, 158, 255, 0.5);
}
</style>