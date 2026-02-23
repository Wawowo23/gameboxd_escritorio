import 'package:escritorio_gameboxd/presentation/widgets/custom_navigation_bar.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_slider.dart';
import 'package:escritorio_gameboxd/presentation/widgets/juego_aleatorio.dart';
import 'package:escritorio_gameboxd/presentation/widgets/review_slider.dart';
import 'package:escritorio_gameboxd/providers/contenido_provider.dart';
import 'package:escritorio_gameboxd/search/busqueda_juegos.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contenidoProvider = Provider.of<ContenidoProvider>(context);
    final size = MediaQuery.of(context).size;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('GameBoxd', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 30)),
        actions: [
          IconButton(
            onPressed: () => showSearch(context: context, delegate: BuscadorJuegos()),
            icon: const Icon(Icons.search_outlined),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Centramos y limitamos el banner del juego aleatorio
                Center(
                  child: SizedBox(
                    width: 800, 
                    child: JuegoAleatorio(juego: contenidoProvider.juegoRandom),
                  ),
                ),
                const SizedBox(height: 20),
                // Sliders con padding lateral para que no toquen los bordes del navegador/ventana
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      ReviewSlider(titulo: 'Reviews Populares', nextPage: () {}, reviews: contenidoProvider.reviewsPopulares),
                      const SizedBox(height: 20),
                      GameSlider(titulo: 'Juegos Populares', nextPage: () {}, juegos: contenidoProvider.populares),
                      const SizedBox(height: 20),
                      ReviewSlider(titulo: 'Reviews Recientes', nextPage: () {}, reviews: contenidoProvider.reviewsPopulares),
                      const SizedBox(height: 20),
                      GameSlider(titulo: 'Nuevos Lanzamientos', nextPage: () {}, juegos: contenidoProvider.nuevosLanzamientos),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomNavigationBar(index: 0),
    );
  }
}
