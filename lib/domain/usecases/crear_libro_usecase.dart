import '../entities/libro.dart';
import '../repository/libro_repository.dart';

class CrearLibroUseCase {
  final LibroRepository repository;

  CrearLibroUseCase(this.repository);

  Future<Libro> execute(String nombre, String autor) async {
    if (nombre.isEmpty || autor.isEmpty) {
      throw Exception('El nombre y el autor son obligatorios');
    }
    return await repository.crearLibro(nombre, autor);
  }
}