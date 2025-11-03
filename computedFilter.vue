<template>
  <div>
    <h1>Exemplo de Propriedade Computada para Filtrar Lista</h1>
    
    <input v-model="searchTerm" placeholder="Filtrar itens..." />
    
    <ul>
      <li v-for="item in filteredItems" :key="item.id">
        {{ item.name }} - {{ item.category }}
      </li>
    </ul>
    
    <p>Total de itens filtrados: {{ filteredItems.length }}</p>
    <button @click="saveToFile">Salvar Lista Filtrada em Arquivo</button>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'ComputedFilterExample',
  setup() {
    // Lista original de itens
    const items = ref([
      { id: 1, name: 'Maçã', category: 'Fruta' },
      { id: 2, name: 'Banana', category: 'Fruta' },
      { id: 3, name: 'Cenoura', category: 'Legume' },
      { id: 4, name: 'Brócolis', category: 'Legume' },
      { id: 5, name: 'Laranja', category: 'Fruta' },
      { id: 6, name: 'Batata', category: 'Legume' },
      { id: 7, name: 'Pera', category: 'Fruta' }
    ])
    
    // Termo de busca para filtragem
    const searchTerm = ref('')
    
    // Propriedade computada para filtrar a lista
    const filteredItems = computed(() => {
      if (!searchTerm.value) {
        return items.value
      }
      
      return items.value.filter(item => 
        item.name.toLowerCase().includes(searchTerm.value.toLowerCase()) ||
        item.category.toLowerCase().includes(searchTerm.value.toLowerCase())
      )
    })
    
    // Função para salvar a lista filtrada em um arquivo
    const saveToFile = () => {
      // Gerar nome aleatório para o arquivo
      const randomName = Math.random().toString(36).substring(2, 15) + 
                        Math.random().toString(36).substring(2, 15) + 
                        '.json'
      
      // Converter a lista filtrada para JSON
      const dataStr = JSON.stringify(filteredItems.value, null, 2)
      const dataUri = 'data:application/json;charset=utf-8,'+ encodeURIComponent(dataStr)
      
      // Criar elemento de link e simular clique para download
      const exportFileDefaultName = randomName
      const linkElement = document.createElement('a')
      linkElement.setAttribute('href', dataUri)
      linkElement.setAttribute('download', exportFileDefaultName)
      linkElement.click()
    }
    
    return {
      items,
      searchTerm,
      filteredItems,
      saveToFile
    }
  }
}
</script>

<style>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin-bottom: 20px;
  width: 300px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 5px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}

button {
  margin-top: 15px;
  padding: 10px 15px;
  background-color: #4CAF50;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #45a049;
}
</style>