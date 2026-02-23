import 'package:escritorio_gameboxd/models/review_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_cover.dart';
import 'package:escritorio_gameboxd/providers/contenido_provider.dart';
import 'package:escritorio_gameboxd/providers/user_provider.dart';
import 'package:escritorio_gameboxd/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class ReviewList extends StatelessWidget {
  const ReviewList({super.key, required this.vistaPerfil, required this.reviews});

  final bool vistaPerfil;
  final List<Review> reviews;

  @override
  Widget build(BuildContext context) {
    final List<Widget> reviewsWidgets = (vistaPerfil 
    ? reviews.map((Review review) {return Column(
      children: [
        GestureDetector(
          onTap: () => context.push('/detalle_review',extra: review),
          child: ListTile(
                          title: Text(review.nombreUsuario),
                          trailing: Container(
                            width: 60,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: Utils.formateaEstrellas(review.nota),
                            ),
                          ),
                          subtitle: Text(
                            review.comentario,
                            style: TextStyle(color: Colors.grey),
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                          ),
                          leading: GameCover(width: 40, height: 120, juego: review.juego!,)
                        ),
        ),
                      Divider()
      ],
    );}).toList()
    : reviews.map((review) {return _ReviewMiniatura(review: review);}).toList()).cast<Widget>();
    return Column(
      children: reviewsWidgets
        
      
    );
  }
}

class _ReviewMiniatura extends StatelessWidget {
  const _ReviewMiniatura({super.key, required  this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    final contenidoProvider = Provider.of<ContenidoProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    return Center(
      child: GestureDetector(
        onTap: () => context.push('/detalle_review',extra: review),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          child: Column(
            children: [
              // Usuario y menú extra
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        CircleAvatar(child: Text(review.nombreUsuario.substring(0,2).toUpperCase())),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              review.nombreUsuario,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            Text(Utils.formateaFecha(review.fechaCreacion),style: TextStyle(color: Colors.grey,fontStyle: FontStyle.italic),),
                          ],
                        ),
                      ],
                    ),
                  ),
        
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.more_horiz_outlined),
                  ),
                ],
              ),
              // Portada y texto
              SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GameCover(width: 80, height: 120,juego: review.juego!,),              
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              Utils.formateaCadena(review.juego!.titulo),
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            SizedBox(
                              child: Row(children: Utils.formateaEstrellas(review.nota))),
                            
                          ],
                        ),
                        SizedBox(height: 10),
        
                        Text(
                          review.comentario,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 3,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // Like y compartir
              SizedBox(height: 10,),
              Row(
                children: [
                  AnimatedScale(
                    scale: 0.8,
                    duration: Duration(milliseconds: 400),
                    child: IconButton(onPressed: () {
                      if (userProvider.user != null)
                        contenidoProvider.actualizaLikesReview(userProvider.user,review);
                            
                    }, 
                    icon: (userProvider.user == null)
                        ? const Icon(
                            Icons.favorite_border_outlined,
                          ) 
                        : contenidoProvider.existeEnLikes(
                            userProvider.user!.id!,
                            review,
                          )
                        ? const Icon(
                            Icons.favorite,
                          ) 
                        : const Icon(Icons.favorite_border_outlined),
                    ),
                  ),
                  Text(review.likes.length.toString()),
                  SizedBox(width: 15),
                  IconButton(onPressed: () {
                  Share.share('¡Echale un vistazo a la nueva reseña del usuario ${review.nombreUsuario} de "${review.juego!.titulo}"!');

                  }, icon: Icon(Icons.share)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
