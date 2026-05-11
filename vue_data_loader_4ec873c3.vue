<template>
  <div class="data-loader">
    <h2>Cargador de Datos</h2>
    
    <!-- Estado de carga -->
    <div v-if="loading" class="loading">
      <p>Cargando datos...</p>
    </div>
    
    <!-- Estado de error -->
    <div v-else-if="error" class="error">
      <p>Error: {{ error }}</p>
      <button @click="loadData">Reintentar</button>
    </div>
    
    <!-- Datos cargados exitosamente -->
    <div v-else-if="data.length > 0" class="data-container">
      <h3>Datos cargados ({{ data.length }})</h3>
      <ul>
        <li v-for="item in data" :key="item.id">
          <strong>{{ item.title }}</strong>
          <p>{{ item.body }}</p>
        </li>
      </ul>
    </div>
    
    <!-- Sin datos -->
    <div v-else class="no-data">
      <p>No hay datos disponibles</p>
    </div>
  </div>
</template>

<script>
export default {
  name: 'DataLoaderComponent',
  
  data() {
    return {
      loading: false,
      error: null,
      data: []
    };
  },
  
  // Gancho created: se ejecuta cuando la instancia del componente ha sido creada
  created() {
    console.log('Componente creado, iniciando carga de datos...');
    this.loadData();
  },
  
  methods: {
    async loadData() {
      this.loading = true;
      this.error = null;
      
      try {
        // Simulación de llamada a API (puedes reemplazar con tu endpoint real)
        const response = await fetch('https://jsonplaceholder.typicode.com/posts?_limit=5');
        
        if (!response.ok) {
          throw new Error(`Error HTTP: ${response.status}`);
        }
        
        const result = await response.json();
        this.data = result;
        
        console.log('Datos cargados exitosamente:', this.data.length, 'registros');
      } catch (err) {
        this.error = err.message || 'Error al cargar los datos';
        console.error('Error en loadData:', err);
      } finally {
        this.loading = false;
      }
    }
  }
};
</script>

<style scoped>
.data-loader {
  max-width: 800px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

h2 {
  color: #333;
  border-bottom: 2px solid #42b983;
  padding-bottom: 10px;
}

.loading,
.error,
.no-data {
  text-align: center;
  padding: 40px 20px;
  background-color: #f9f9f9;
  border-radius: 8px;
  margin-top: 20px;
}

.loading p {
  color: #666;
  font-size: 18px;
}

.error {
  background-color: #ffe6e6;
  border: 1px solid #ffcccc;
}

.error p {
  color: #cc0000;
  margin-bottom: 15px;
}

.error button {
  background-color: #42b983;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 4px;
  cursor: pointer;
  font-size: 14px;
}

.error button:hover {
  background-color: #3aa876;
}

.data-container {
  margin-top: 20px;
}

.data-container h3 {
  color: #42b983;
}

.data-container ul {
  list-style: none;
  padding: 0;
}

.data-container li {
  background-color: #fff;
  border: 1px solid #e0e0e0;
  border-radius: 6px;
  padding: 15px;
  margin-bottom: 15px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.data-container li strong {
  display: block;
  color: #2c3e50;
  margin-bottom: 8px;
  font-size: 16px;
}

.data-container li p {
  color: #666;
  margin: 0;
  line-height: 1.5;
}
</style>
