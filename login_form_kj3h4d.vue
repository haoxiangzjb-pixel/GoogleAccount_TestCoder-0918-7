<template>
  <div class="login-container">
    <form @submit.prevent="login" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input 
          type="email" 
          id="email" 
          v-model="email" 
          required 
          :class="{ 'error': errors.email }"
        />
        <span v-if="errors.email" class="error-message">{{ errors.email }}</span>
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          type="password" 
          id="password" 
          v-model="password" 
          required 
          :class="{ 'error': errors.password }"
        />
        <span v-if="errors.password" class="error-message">{{ errors.password }}</span>
      </div>
      
      <button type="submit" :disabled="loading" class="login-button">
        {{ loading ? 'Вход...' : 'Войти' }}
      </button>
      
      <div v-if="error" class="error-message error-general">{{ error }}</div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      loading: false,
      error: '',
      errors: {}
    }
  },
  methods: {
    validateForm() {
      const newErrors = {}
      
      if (!this.email) {
        newErrors.email = 'Email обязателен'
      } else if (!this.validateEmail(this.email)) {
        newErrors.email = 'Некорректный email'
      }
      
      if (!this.password) {
        newErrors.password = 'Пароль обязателен'
      } else if (this.password.length < 6) {
        newErrors.password = 'Пароль должен быть не менее 6 символов'
      }
      
      this.errors = newErrors
      return Object.keys(newErrors).length === 0
    },
    validateEmail(email) {
      const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return re.test(email)
    },
    async login() {
      if (!this.validateForm()) {
        return
      }
      
      this.loading = true
      this.error = ''
      
      try {
        // Здесь будет логика аутентификации
        // await authenticateUser(this.email, this.password)
        console.log('Login attempt with:', { email: this.email, password: this.password })
        
        // Имитация успешного входа
        setTimeout(() => {
          this.loading = false
          alert('Вход выполнен успешно!')
        }, 1000)
      } catch (err) {
        this.loading = false
        this.error = err.message || 'Ошибка при входе'
      }
    }
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

input.error {
  border-color: #e74c3c;
}

.login-button {
  width: 100%;
  padding: 0.75rem;
  background-color: #3498db;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.3s;
}

.login-button:hover:not(:disabled) {
  background-color: #2980b9;
}

.login-button:disabled {
  background-color: #bdc3c7;
  cursor: not-allowed;
}

.error-message {
  color: #e74c3c;
  font-size: 0.875rem;
  margin-top: 0.25rem;
}

.error-general {
  margin-top: 1rem;
  padding: 0.5rem;
  background-color: #fdeded;
  border: 1px solid #e74c3c;
  border-radius: 4px;
}
</style>