<template>
  <div>
    <h2>Lista de Usuários</h2>
    
    <!-- Campo de busca -->
    <input 
      v-model="termoBusca" 
      type="text" 
      placeholder="Buscar por nome..."
    />

    <!-- Lista filtrada -->
    <ul>
      <li v-for="usuario in usuariosFiltrados" :key="usuario.id">
        {{ usuario.nome }} - {{ usuario.email }}
      </li>
    </ul>

    <p v-if="usuariosFiltrados.length === 0">
      Nenhum usuário encontrado.
    </p>
  </div>
</template>

<script>
export default {
  name: 'ListaUsuarios',
  
  data() {
    return {
      termoBusca: '',
      usuarios: [
        { id: 1, nome: 'Ana Silva', email: 'ana@email.com' },
        { id: 2, nome: 'Bruno Santos', email: 'bruno@email.com' },
        { id: 3, nome: 'Carla Oliveira', email: 'carla@email.com' },
        { id: 4, nome: 'Daniel Costa', email: 'daniel@email.com' },
        { id: 5, nome: 'Eduarda Pereira', email: 'eduarda@email.com' }
      ]
    }
  },

  computed: {
    /**
     * Propriedade computada que filtra a lista de usuários
     * com base no termo de busca digitado pelo usuário.
     * @returns {Array} Lista de usuários filtrados
     */
    usuariosFiltrados() {
      if (!this.termoBusca) {
        return this.usuarios;
      }

      const termoNormalizado = this.termoBusca.toLowerCase().trim();
      
      return this.usuarios.filter(usuario => {
        return (
          usuario.nome.toLowerCase().includes(termoNormalizado) ||
          usuario.email.toLowerCase().includes(termoNormalizado)
        );
      });
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px 12px;
  font-size: 16px;
  width: 100%;
  max-width: 300px;
  margin-bottom: 16px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px 0;
  border-bottom: 1px solid #eee;
}

p {
  color: #666;
  font-style: italic;
}
</style>
