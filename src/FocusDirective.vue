<template>
  <div class="focus-directive-demo">
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会在挂载时自动获得焦点" />
    <br><br>
    <input v-model="inputValue" type="text" placeholder="普通输入框" />
    <br><br>
    <button @click="focusInput">点击聚焦到第一个输入框</button>
    <input ref="focusableInput" type="text" placeholder="通过方法聚焦的输入框" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  data() {
    return {
      inputValue: ''
    }
  },
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 当被绑定的元素挂载到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus()
      }
    }
  },
  methods: {
    focusInput() {
      // 通过 ref 聚焦到特定输入框
      this.$refs.focusableInput.focus()
    }
  }
}
</script>

<style scoped>
.focus-directive-demo {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
button {
  padding: 8px 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  margin: 5px;
}
button:hover {
  background-color: #0056b3;
}
</style>