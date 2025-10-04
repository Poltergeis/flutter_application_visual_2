import 'package:flutter/material.dart';
import 'presentation/pages/libros_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión de Libros',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true
      ),
      debugShowCheckedModeBanner: false,
      home: const LibrosPage(),
    );
  }
}