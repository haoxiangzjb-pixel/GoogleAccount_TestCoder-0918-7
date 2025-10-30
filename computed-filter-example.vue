<template>
  <div>
    <h2>Lista Original:</h2>
    <ul>
      <li v-for="item in items" :key="item.id">{{ item.name }} - {{ item.age }}</li>
    </ul>
    
    <h2>Filtro:</h2>
    <input v-model="searchTerm" placeholder="Filtrar por nome..." />
    
    <h2>Lista Filtrada (via propriedade computada):</h2>
    <ul>
      <li v-for="item in filteredItems" :key="item.id">{{ item.name }} - {{ item.age }}</li>
    </ul>
    
    <button @click="saveFilteredItems">Salvar Lista Filtrada em Arquivo</button>
  </div>
</template>

<script>
export default {
  name: 'ComputedFilterExample',
  data() {
    return {
      searchTerm: '',
      items: [
        { id: 1, name: 'Ana', age: 25 },
        { id: 2, name: 'Carlos', age: 30 },
        { id: 3, name: 'Maria', age: 22 },
        { id: 4, name: 'Pedro', age: 28 },
        { id: 5, name: 'Juliana', age: 35 }
      ]
    }
  },
  computed: {
    // Propriedade computada para filtrar a lista com base no termo de busca
    filteredItems() {
      if (!this.searchTerm) {
        return this.items;
      }
      return this.items.filter(item => 
        item.name.toLowerCase().includes(this.searchTerm.toLowerCase())
      );
    }
  },
  methods: {
    // Função para salvar os itens filtrados em um arquivo com nome aleatório
    saveFilteredItems() {
      // Converter os itens filtrados para JSON
      const dataStr = JSON.stringify(this.filteredItems, null, 2);
      const dataUri = 'data:application/json;charset=utf-8,'+ encodeURIComponent(dataStr);
      
      // Gerar nome aleatório para o arquivo
      const randomName = Math.random().toString(36).substring(2, 15) + '.json';
      
      // Criar elemento de link e simular clique para download
      const exportFileDefaultName = randomName;
      
      const linkElement = document.createElement('a');
      linkElement.setAttribute('href', dataUri);
      linkElement.setAttribute('download', exportFileDefaultName);
      linkElement.click();
      
      console.log(`Arquivo salvo com nome: ${randomName}`);
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

h2 {
  margin-top: 20px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 5px 0;
  border-bottom: 1px solid #eee;
}

input {
  padding: 8px;
  margin: 10px 0;
  width: 200px;
}

button {
  padding: 10px 15px;
  background-color: #4CAF50;
  color: white;
  border: none;
  cursor: pointer;
  margin-top: 10px;
}

button:hover {
  background-color: #45a049;
}
</style>