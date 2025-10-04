import 'package:flutter/foundation.dart';
import '../../domain/entities/libro.dart';
import '../../domain/usecases/crear_libro_usecase.dart';
import '../../domain/usecases/eliminar_libro_usecase.dart';
import '../../domain/usecases/obtener_libros_usecase.dart';

class LibrosProvider extends ChangeNotifier {
  final ObtenerLibrosUseCase obtenerLibrosUseCase;
  final CrearLibroUseCase crearLibroUseCase;
  final EliminarLibroUseCase eliminarLibroUseCase;

  List<Libro> _libros = [];
  bool _isLoading = false;
  String? _error;

  LibrosProvider({
    required this.obtenerLibrosUseCase,
    required this.crearLibroUseCase,
    required this.eliminarLibroUseCase,
  });

  List<Libro> get libros => _libros;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> cargarLibros() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _libros = await obtenerLibrosUseCase.execute();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> agregarLibro(String nombre, String autor) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final nuevoLibro = await crearLibroUseCase.execute(nombre, autor);
      _libros.add(nuevoLibro);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> eliminarLibro(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await eliminarLibroUseCase.execute(id);
      _libros.removeWhere((libro) => libro.id == id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}