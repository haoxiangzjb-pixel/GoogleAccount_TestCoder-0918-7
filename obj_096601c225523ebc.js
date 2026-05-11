const persona = {
  _nombre: '',
  
  getNombre() {
    return this._nombre;
  },
  
  setNombre(nombre) {
    this._nombre = nombre;
  }
};

module.exports = persona;
