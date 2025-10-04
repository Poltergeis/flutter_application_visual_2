import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/libros_provider.dart';
import '../widgets/libro_card.dart';
import '../widgets/agregar_libro_dialog.dart';

class LibrosPage extends StatelessWidget {
  const LibrosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Biblioteca'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<LibrosProvider>().cargarLibros();
            },
          ),
        ],
      ),
      body: Consumer<LibrosProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.libros.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${provider.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.cargarLibros(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (provider.libros.isEmpty) {
            return const Center(
              child: Text('No hay libros. ¡Agrega uno!'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: provider.libros.length,
            itemBuilder: (context, index) {
              return LibroCard(libro: provider.libros[index]);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const AgregarLibroDialog(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}