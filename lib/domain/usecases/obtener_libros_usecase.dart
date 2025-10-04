import '../entities/libro.dart';
import '../repository/libro_repository.dart';

class ObtenerLibrosUseCase {
  final LibroRepository repository;

  ObtenerLibrosUseCase(this.repository);

  Future<List<Libro>> execute() async {
    return await repository.obtenerLibros();
  }
}