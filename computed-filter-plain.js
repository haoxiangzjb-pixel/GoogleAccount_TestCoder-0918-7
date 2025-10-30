// Exemplo de propriedade computada para filtrar uma lista e salvar em arquivo com nome aleatório

// Dados de exemplo
const items = [
  { id: 1, name: 'Ana', age: 25 },
  { id: 2, name: 'Carlos', age: 30 },
  { id: 3, name: 'Maria', age: 22 },
  { id: 4, name: 'Pedro', age: 28 },
  { id: 5, name: 'Juliana', age: 35 }
];

// Função que simula uma propriedade computada para filtrar a lista
function createComputedFilter(data, searchTerm) {
  // Em um ambiente real com Vue, isso seria uma propriedade computada reativa
  // Aqui, estamos simulando o comportamento com uma função
  return data.filter(item => 
    item.name.toLowerCase().includes(searchTerm.toLowerCase())
  );
}

// Função para gerar nome aleatório
function generateRandomFileName(extension = '.json') {
  return Math.random().toString(36).substring(2, 15) + extension;
}

// Função para "salvar" os dados (em um ambiente Node.js real, usaríamos fs)
function saveDataToFile(data, fileName) {
  // Simulando salvamento em arquivo
  console.log(`Conteúdo a ser salvo no arquivo "${fileName}":`);
  console.log(JSON.stringify(data, null, 2));
  
  // Em um ambiente Node.js real, usaríamos:
  // const fs = require('fs');
  // fs.writeFileSync(fileName, JSON.stringify(data, null, 2));
}

// Exemplo de uso
const searchTerm = 'ana'; // Filtro de exemplo
const filteredItems = createComputedFilter(items, searchTerm);

console.log('Lista original:', items);
console.log(`Lista filtrada por "${searchTerm}":`, filteredItems);

// Gerar nome aleatório e salvar
const randomFileName = generateRandomFileName('.json');
saveDataToFile(filteredItems, randomFileName);

// Demonstração de como seria em um objeto com propriedade computada (semelhante ao Vue)
const exampleObject = {
  items: [
    { id: 1, name: 'Ana', age: 25 },
    { id: 2, name: 'Carlos', age: 30 },
    { id: 3, name: 'Maria', age: 22 },
    { id: 4, name: 'Pedro', age: 28 },
    { id: 5, name: 'Juliana', age: 35 }
  ],
  _searchTerm: '',
  
  // Getter que simula uma propriedade computada
  get filteredItems() {
    if (!this._searchTerm) {
      return this.items;
    }
    return this.items.filter(item => 
      item.name.toLowerCase().includes(this._searchTerm.toLowerCase())
    );
  },
  
  set searchTerm(value) {
    this._searchTerm = value;
  },
  
  get searchTerm() {
    return this._searchTerm;
  }
};

// Exemplo de uso do objeto
exampleObject.searchTerm = 'car';
console.log('\nUsando objeto com propriedade computada simulada:');
console.log(`Termo de busca: "${exampleObject.searchTerm}"`);
console.log('Itens filtrados:', exampleObject.filteredItems);

// Salvar resultado com nome aleatório
const randomFileName2 = generateRandomFileName('.json');
saveDataToFile(exampleObject.filteredItems, randomFileName2);