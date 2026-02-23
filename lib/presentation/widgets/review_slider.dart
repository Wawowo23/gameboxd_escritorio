import 'package:escritorio_gameboxd/models/review_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_cover.dart';
import 'package:escritorio_gameboxd/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ReviewSlider extends StatefulWidget {
  const ReviewSlider({super.key, required this.titulo, required this.nextPage, required this.reviews});

  final List<Review> reviews;
  final Function nextPage;
  final String titulo;

  @override
  State<ReviewSlider> createState() => _ReviewSliderState();
}

class _ReviewSliderState extends State<ReviewSlider> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent) {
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
      height: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              widget.titulo,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              physics: BouncingScrollPhysics(),
              controller: scrollController,
              scrollDirection: Axis.horizontal,
              itemCount: widget.reviews.length,
              itemBuilder: (_, index) {
                //final Movie movie = widget.movies[index];
                return _ReviewPoster(index, review: widget.reviews[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewPoster extends StatelessWidget {
  int? pos;
  _ReviewPoster(int index, { required this.review}) {
    pos = index;
  }

  final Review review;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    //movie.heroId = '${titulo}-${movie.id}';
    return Container(
      width: 130,
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => {context.push('/detalle_review',extra: review)},
            child: GameCover(width: 130,height: 190,juego: review.juego!),
          ),
          SizedBox(height: 5),
          Container(
            width: 130,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(radius: 15, child: Text(review.nombreUsuario.substring(0,2).toUpperCase())),
                SizedBox(width: 5),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.nombreUsuario, overflow: TextOverflow.ellipsis, maxLines: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 70,
                          child: Row(children: Utils.formateaEstrellas(review.nota)),
                        ),
                        Icon(Icons.text_snippet_outlined, size: 12),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


