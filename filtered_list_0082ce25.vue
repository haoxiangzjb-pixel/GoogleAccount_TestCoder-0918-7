<template>
  <div>
    <h1>Lista Filtrada</h1>
    <input v-model="filtro" placeholder="Digite para filtrar..." />
    <ul>
      <li v-for="item in listaFiltrada" :key="item.id">
        {{ item.nome }}
      </li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'ListaFiltrada',
  data() {
    return {
      filtro: '',
      itens: [
        { id: 1, nome: 'Maçã' },
        { id: 2, nome: 'Banana' },
        { id: 3, nome: 'Laranja' },
        { id: 4, nome: 'Uva' },
        { id: 5, nome: 'Melancia' }
      ]
    }
  },
  computed: {
    listaFiltrada() {
      if (!this.filtro) {
        return this.itens;
      }
      return this.itens.filter(item =>
        item.nome.toLowerCase().includes(this.filtro.toLowerCase())
      );
    }
  }
}
</script>

<style scoped>
ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 4px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}
</style>
