<template>
  <div>
    <h1>Vue Focus Input Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    <br><br>
    <input type="text" placeholder="This input will not be focused automatically" />
    <br><br>
    <input v-focus-delay="1000" type="text" placeholder="This input will be focused after a delay" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // Basic focus directive
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // Focus directive with delay option
    'focus-delay': {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>