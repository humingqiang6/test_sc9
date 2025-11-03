import 'dart:io';
import 'dart:math';

void main() {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 85.5,
    'Ciencias': 92.0,
    'Historia': 78.5,
    'Literatura': 88.0,
    'Arte': 95.5,
  };

  // Imprimir las calificaciones
  print('Calificaciones:');
  calificaciones.forEach((materia, calificacion) {
    print('$materia: $calificacion');
  });

  // Crear un nombre de archivo aleatorio
  String nombreArchivo = generarNombreAleatorio();
  
  // Guardar el Map en un archivo
  String contenido = '';
  calificaciones.forEach((materia, calificacion) {
    contenido += '$materia: $calificacion\n';
  });

  // Escribir el contenido en el archivo
  File(nombreArchivo).writeAsStringSync(contenido);
  print('\nCalificaciones guardadas en el archivo: $nombreArchivo');
}

String generarNombreAleatorio() {
  const caracteres = 'abcdefghijklmnopqrstuvwxyz0123456789';
  final random = Random();
  String nombre = 'calificaciones_';
  
  for (int i = 0; i < 10; i++) {
    nombre += caracteres[random.nextInt(caracteres.length)];
  }
  
  nombre += '.txt';
  return nombre;
}