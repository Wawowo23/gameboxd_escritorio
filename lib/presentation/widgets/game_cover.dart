import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/utils/utils.dart';
import 'package:flutter/material.dart';

class GameCover extends StatelessWidget {
  const GameCover({super.key,required this.width,required this.height,required this.juego});

  final Juego? juego;
  final double width;
  final double height;


  @override
  Widget build(BuildContext context) {
    String titulo = juego == null ? 'Título' : juego!.titulo;
    
   String textoFormateado = Utils.formateoPlaceholder(titulo);
    final String hexColor = Utils.formateaColor(juego!.generos);
    
    final url = juego?.urlPortada ?? 
        'https://placehold.co/400x600/222222/FFF.png?text=$textoFormateado';
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: width,
        height: height,
        color: Color(int.parse('0xFF$hexColor')),
        child: FadeInImage(
          placeholder: AssetImage('assets/images/no-image.jpg'),
          image: NetworkImage(url),
          width: width,
          height: height,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}