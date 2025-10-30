<template>
  <div>
    <h1>Vue自定义指令示例 - 聚焦输入框</h1>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-on-click type="text" placeholder="点击按钮来聚焦这个输入框" />
    <button @click="focusInput">聚焦输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  data() {
    return {
      focused: false
    }
  },
  methods: {
    focusInput() {
      this.focused = true;
    }
  },
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 点击时聚焦的指令
    'focus-on-click': {
      mounted(el, binding) {
        el.focusHandler = () => {
          if (binding.instance.focused) {
            el.focus();
          }
        };
        // 监听组件的更新事件来决定是否聚焦
        binding.instance.$watch('focused', (newVal) => {
          if (newVal) {
            el.focus();
          }
        });
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 10px;
  margin: 10px;
  border: 2px solid #ccc;
  border-radius: 4px;
}

input:focus {
  border-color: #409eff;
  outline: none;
}

button {
  padding: 10px 15px;
  background-color: #409eff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #66b1ff;
}
</style>