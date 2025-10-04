import '../repository/libro_repository.dart';

class EliminarLibroUseCase {
  final LibroRepository repository;

  EliminarLibroUseCase(this.repository);

  Future<void> execute(int id) async {
    await repository.eliminarLibro(id);
  }
}