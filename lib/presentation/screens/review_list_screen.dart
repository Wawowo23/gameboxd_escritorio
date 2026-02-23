import 'package:escritorio_gameboxd/presentation/widgets/custom_navigation_bar.dart';
import 'package:escritorio_gameboxd/presentation/widgets/review_list.dart';
import 'package:escritorio_gameboxd/providers/contenido_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReviewListScreen extends StatelessWidget {
  const ReviewListScreen({super.key});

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
          constraints: const BoxConstraints(maxWidth: 800), // Ancho ideal para lectura de listas
          child: SingleChildScrollView(
            child: ReviewList(
              vistaPerfil: false,
              reviews: contenidoProvider.reviewsPopulares,
            )
          ),
        ),
      ),
      bottomNavigationBar: const CustomNavigationBar(index: 2),
    );
  }
}