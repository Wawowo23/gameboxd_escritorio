import 'package:escritorio_gameboxd/presentation/widgets/collections_list.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_navigation_bar.dart';
import 'package:escritorio_gameboxd/providers/contenido_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CollectionListScreen extends StatelessWidget {
  const CollectionListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contenidoProvider = Provider.of<ContenidoProvider>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('GameBoxd', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 30)),
      ),
      body: Center(
        child: ConstrainedBox(
          // Limitamos el ancho a 900 para que la lista se vea como una columna central
          constraints: const BoxConstraints(maxWidth: 900),
          child: SingleChildScrollView(
            child: CollectionsList(
              colecciones: contenidoProvider.coleccionesRecientes
            )
          ),
        ),
      ),
      bottomNavigationBar: const CustomNavigationBar(index: 1),
    );
  }
}