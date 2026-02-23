import 'package:escritorio_gameboxd/models/collection_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_app_bar.dart';
import 'package:escritorio_gameboxd/models/collection_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_navigation_bar.dart';
import 'package:escritorio_gameboxd/presentation/widgets/games_wrap.dart';
import 'package:escritorio_gameboxd/utils/utils.dart';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class CollectionDetailScreen extends StatelessWidget {
  const CollectionDetailScreen({super.key, required this.collection});

  final Collection collection;

  @override
  Widget build(BuildContext context) {
    String url = '';
    if (collection.juegos != null && collection.juegos!.isNotEmpty) url = collection.juegos![0].urlFondo ?? '';
    
   

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomAppBar(texto: collection.nombre!, url: url),
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width > 1000 
                ? (MediaQuery.of(context).size.width - 1000) / 2 
                : 0
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeaderUsuario(coleccion: collection),
                      const SizedBox(height: 16),
                      _TituloDescripcion(coleccion: collection),
                      const SizedBox(height: 24),
                      GamesWrap(juegos: collection.juegos!),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Share.share('¡Mira esta colección en GameBoxd: ${collection.nombre}!'),
        child: const Icon(Icons.share_outlined),
      ),
      bottomNavigationBar: const CustomNavigationBar(index: 1),
    );
  }
}



class _TituloDescripcion extends StatelessWidget {
  const _TituloDescripcion({
    super.key, required this.coleccion,
  });

  final Collection coleccion;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          coleccion.nombre!,
          style: TextStyle(
            fontSize: 32, 
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 12),
    
    
     Text(
      coleccion.descripcion!,
      style: TextStyle(color: Colors.grey, height: 1.4, fontSize: 15),
    ),
      ],
    );
  }
}

class _HeaderUsuario extends StatelessWidget {
  const _HeaderUsuario({
    super.key, required this.coleccion,
  });

  final Collection coleccion;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
         CircleAvatar(
          radius: 12,
          child: Text(coleccion.nombreUsuario!.substring(0,2)),
        ),
        const SizedBox(width: 8),
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 14, color: Colors.white70),
            children: [
              const TextSpan(text: 'Colección de '),
              TextSpan(
                text: coleccion.nombreUsuario,
                style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  color: Colors.white
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        Text(
          Utils.formateaFecha(coleccion.fechaCreacion) ,
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
      ],
    );
  }
}