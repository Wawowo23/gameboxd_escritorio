import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_cover.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class JuegoAleatorio extends StatelessWidget {
  const JuegoAleatorio({super.key, required this.juego});

  final Juego? juego;

  @override
  Widget build(BuildContext context) {
    String tags = '';
    if (juego != null) {
      juego!.tags.forEach((tag) {tags+= '$tag ';});
    }
    if (juego != null) juego!.heroId = 'random-${juego!.id}';
    
    final size = MediaQuery.of(context).size;
    return Hero(
      tag: juego == null ? '':juego!.heroId!,
      child: GestureDetector(
        onTap: () => context.push('/detalle_juego',extra: juego),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 30),
            Text(
              'Expande tus horizontes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Container(
              width: size.width - 60,
              height: 220,
              margin: EdgeInsets.only(bottom: 35),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.red,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      GameCover(width: 120, height: 180, juego: juego,),
        
                      SizedBox(width: 20),
                      Expanded(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: size.width - 200),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    juego == null ? 'Título':juego!.titulo,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineMedium,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                  ),
                                  Text(
                                    tags,
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontStyle: FontStyle.italic,
                                      fontSize: 13,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star_outline,
                                    size: 15,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    juego == null ? '0':juego!.notaMedia.toString(),
                                    style: Theme.of(context).textTheme.labelMedium,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
