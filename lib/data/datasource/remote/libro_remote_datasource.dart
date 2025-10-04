import 'dart:convert';
import 'package:http/http.dart' as http;

class LibroRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  LibroRemoteDataSource({
    required this.client,
    required this.baseUrl,
  });

  Future<List<Map<String, dynamic>>> obtenerLibros() async {
    final response = await client.get(Uri.parse('$baseUrl/libros'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      throw Exception('Error al obtener libros: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> crearLibro(String nombre, String autor) async {
    final response = await client.post(
      Uri.parse('$baseUrl/libros'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'nombre': nombre, 'autor': autor}),
    );

    if (response.statusCode == 201) {
      return json.decode(response.body);
    } else {
      throw Exception('Error al crear libro: ${response.statusCode}');
    }
  }

  Future<void> eliminarLibro(int id) async {
    final response = await client.delete(
      Uri.parse('$baseUrl/libros/$id'),
    );

    if (response.statusCode != 200) {
      throw Exception('Error al eliminar libro: ${response.statusCode}');
    }
  }
}