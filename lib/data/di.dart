import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../domain/repository/libro_repository.dart';
import '../domain/usecases/crear_libro_usecase.dart';
import '../domain/usecases/eliminar_libro_usecase.dart';
import '../domain/usecases/obtener_libros_usecase.dart';
import '../presentation/providers/libros_provider.dart';
import 'datasource/remote/libro_remote_datasource.dart';
import 'repository/libro_repository_impl.dart';

// Cliente HTTP persistente
late http.Client _httpClient;

// URL base de tu API - tu IP real
const String _baseUrl = 'http://my-ip:9000';

void setupDependencies() {
  _httpClient = http.Client();
}

List<SingleChildWidget> getProviders() {
  // Data Source
  final libroRemoteDataSource = LibroRemoteDataSource(
    client: _httpClient,
    baseUrl: _baseUrl,
  );

  // Repository
  final LibroRepository libroRepository = LibroRepositoryImpl(
    libroRemoteDataSource,
  );

  // Use Cases
  final obtenerLibrosUseCase = ObtenerLibrosUseCase(libroRepository);
  final crearLibroUseCase = CrearLibroUseCase(libroRepository);
  final eliminarLibroUseCase = EliminarLibroUseCase(libroRepository);

  return [
    ChangeNotifierProvider(
      create: (_) => LibrosProvider(
        obtenerLibrosUseCase: obtenerLibrosUseCase,
        crearLibroUseCase: crearLibroUseCase,
        eliminarLibroUseCase: eliminarLibroUseCase,
      )..cargarLibros(),
    ),
  ];
}