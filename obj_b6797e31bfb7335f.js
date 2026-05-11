const persona = {
  _nombre: '',

  getNombre: function() {
    return this._nombre;
  },

  setNombre: function(nombre) {
    this._nombre = nombre;
  }
};

module.exports = persona;
