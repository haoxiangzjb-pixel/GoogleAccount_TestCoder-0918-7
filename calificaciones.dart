import 'dart:io';
import 'dart:math';

void main() {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 85.5,
    'Ciencias': 92.0,
    'Historia': 78.5,
    'Literatura': 88.0,
    'Arte': 95.5
  };

  // Mostrar las calificaciones almacenadas
  print('Calificaciones almacenadas:');
  calificaciones.forEach((materia, calificacion) {
    print('$materia: $calificacion');
  });

  // Generar un nombre de archivo aleatorio
  String nombreArchivo = generarNombreAleatorio();
  
  // Guardar el Map en un archivo
  File archivo = File(nombreArchivo);
  StringBuffer contenido = StringBuffer();
  
  calificaciones.forEach((materia, calificacion) {
    contenido.writeln('$materia: $calificacion');
  });
  
  archivo.writeAsStringSync(contenido.toString());
  
  print('\nCalificaciones guardadas en el archivo: $nombreArchivo');
}

String generarNombreAleatorio() {
  Random random = Random();
  String letras = 'abcdefghijklmnopqrstuvwxyz';
  String numeros = '0123456789';
  String caracteres = letras + numeros;
  
  StringBuffer nombre = StringBuffer();
  nombre.write('calificaciones_');
  
  for (int i = 0; i < 10; i++) {
    int indice = random.nextInt(caracteres.length);
    nombre.write(caracteres[indice]);
  }
  
  nombre.write('.txt');
  return nombre.toString();
}