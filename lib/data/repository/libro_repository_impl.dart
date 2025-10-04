import '../../domain/entities/libro.dart';
import '../../domain/repository/libro_repository.dart';
import '../datasource/remote/libro_remote_datasource.dart';

class LibroRepositoryImpl implements LibroRepository {
  final LibroRemoteDataSource remoteDataSource;

  LibroRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Libro>> obtenerLibros() async {
    try {
      final data = await remoteDataSource.obtenerLibros();
      return data.map((json) => _libroFromJson(json)).toList();
    } catch (e) {
      throw Exception('Error al obtener libros: $e');
    }
  }

  @override
  Future<Libro> crearLibro(String nombre, String autor) async {
    try {
      final data = await remoteDataSource.crearLibro(nombre, autor);
      return _libroFromJson(data);
    } catch (e) {
      throw Exception('Error al crear libro: $e');
    }
  }

  @override
  Future<void> eliminarLibro(int id) async {
    try {
      await remoteDataSource.eliminarLibro(id);
    } catch (e) {
      throw Exception('Error al eliminar libro: $e');
    }
  }

  Libro _libroFromJson(Map<String, dynamic> json) {
    return Libro(
      id: json['id'] as int,
      nombre: json['nombre'] as String,
      autor: json['autor'] as String,
    );
  }
}