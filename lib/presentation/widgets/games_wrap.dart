import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_cover.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GamesWrap extends StatelessWidget {
  const GamesWrap({
    super.key,
    required this.juegos
    
  });

  final List<Juego> juegos;
  

  @override
  Widget build(BuildContext context) {
    
    
     // Nueva lógica de cálculo para el Wrap
    final double screenWidth = MediaQuery.of(context).size.width;
    final double availableWidth = screenWidth > 1000 ? 1000 : screenWidth; // Limitamos el cálculo
    final int crossAxisCount = screenWidth > 1200 ? 6 : (screenWidth > 800 ? 4 : 3);
    final double spacing = 8.0;
    final double itemWidth = (availableWidth - 32 - (spacing * (crossAxisCount - 1))) / crossAxisCount;

    List<Widget> portadas = juegos.map((juego) {
      juego.heroId = 'wrap-${juego.id}';
      return GestureDetector(
        onTap: () => context.push('/detalle_juego', extra: juego),
        child: Hero(
          tag: juego.heroId!,
          child: GameCover(
            width: itemWidth, 
            height: itemWidth * 1.5, 
            juego: juego,
          ),
        ),
      );
    }).toList();

    return Center( // Centramos el Wrap para que no se pegue a la izquierda
      child: Wrap(
        spacing: spacing,    
        runSpacing: 12,      
        children: portadas
      ),
    );
  }
}