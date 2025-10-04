import '../entities/libro.dart';

abstract class LibroRepository {
  Future<List<Libro>> obtenerLibros();
  Future<Libro> crearLibro(String nombre, String autor);
  Future<void> eliminarLibro(int id);
}