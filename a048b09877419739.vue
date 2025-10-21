<template>
  <div id="app">
    <h2>Vue自定义指令 - 聚焦输入框示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <button @click="toggleFocus">切换聚焦状态</button>
    <input v-focus="shouldFocus" type="text" placeholder="条件聚焦输入框" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 定义名为 'focus' 的自定义指令
    focus: {
      // 当被绑定元素插入到DOM中时...
      mounted(el, binding) {
        // 聚焦元素
        if (binding.value !== false) {
          el.focus();
        }
      },
      // 每次更新时...
      updated(el, binding) {
        if (binding.value) {
          el.focus();
        }
      }
    }
  },
  data() {
    return {
      shouldFocus: false
    }
  },
  methods: {
    toggleFocus() {
      this.shouldFocus = !this.shouldFocus;
    }
  }
}
</script>

<style scoped>
#app {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

button {
  padding: 8px 16px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
</style>