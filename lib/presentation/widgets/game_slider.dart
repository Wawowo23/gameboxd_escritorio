import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_cover.dart';
import 'package:escritorio_gameboxd/presentation/widgets/review_slider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GameSlider extends StatefulWidget {
  const GameSlider({super.key,  required  this.titulo, required this.nextPage, required this.juegos});

  
  final Function nextPage;
  final String titulo;
  final List<Juego> juegos;

  @override
  State<GameSlider> createState() => _GameSliderState();
}

class _GameSliderState extends State<GameSlider> {

  final ScrollController scrollController = ScrollController();


  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent) {
       widget.nextPage(); 
      }
    });
  }

  @override
  void dispose() {
    
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    
    return Container(
      width: double.infinity,
      height: 270,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(widget.titulo,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              physics: BouncingScrollPhysics(),
              controller: scrollController,
              scrollDirection: Axis.horizontal,
              itemCount: widget.juegos.length,
              itemBuilder: (_, index) {
                //final Movie movie = widget.movies[index];
                return _GamePoster(titulo:widget.titulo,index,juego: widget.juegos[index],);
              }
              )
            )
        ],
      ),
    );
  }
}

class _GamePoster extends StatelessWidget {
  int? pos;
  _GamePoster(int index, {required this.juego, required  this.titulo}) {
    pos = index;
  }

  final Juego juego;
  final String titulo;

  @override
  Widget build(BuildContext context) {
    juego.heroId = '${titulo}-${juego.id}';
    return Container(
      width: 130,
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: [
          Hero(
            tag: juego.heroId!,
            child: GestureDetector(
              onTap: () => {context.push('/detalle_juego',extra: juego)},
              child: GameCover(width: 130, height: 190,juego: juego,)
              
            ),
          ),
            
        ],
      ),
    );
  }
}