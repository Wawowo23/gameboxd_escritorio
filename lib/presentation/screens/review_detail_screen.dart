import 'package:escritorio_gameboxd/models/review_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_app_bar.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_navigation_bar.dart';
import 'package:escritorio_gameboxd/providers/contenido_provider.dart';
import 'package:escritorio_gameboxd/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_cover.dart';
import 'package:escritorio_gameboxd/utils/utils.dart';
import 'package:provider/provider.dart';

class ReviewDetailScreen extends StatelessWidget {
  const ReviewDetailScreen({super.key, required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomAppBar(texto: review.juego!.titulo, url: review.juego!.urlFondo),
          
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width > 900 
                ? (MediaQuery.of(context).size.width - 900) / 2 
                : 0
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 10),
                _HeaderUsuario(review: review),
                const SizedBox(height: 20),
                _CoverTitle(review: review),
                const SizedBox(height: 24),
                _Rating(review: review),
                const SizedBox(height: 16),
                
                // El texto de la review ahora tendrá un ancho máximo de lectura cómodo
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    review.comentario,
                    style: const TextStyle(
                      fontSize: 18, 
                      height: 1.6, // Mayor interlineado para lectura en PC
                      letterSpacing: 0.5
                    ),
                  ),
                ),
                
                
                
                
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomNavigationBar(index: 0),
    );
  }
}

class _HeaderUsuario extends StatelessWidget {
  const _HeaderUsuario({super.key, required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            child: Text(review.nombreUsuario.substring(0, 2).toUpperCase()),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                review.nombreUsuario,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                'Review escrita el ${Utils.formateaFecha(review.fechaCreacion)}',
                style: TextStyle(color: Colors.grey[400], fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CoverTitle extends StatelessWidget {
  const _CoverTitle({super.key, required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    review.juego!.heroId = 'review-${review.juego!.id}';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Hero(
            tag: review.juego!.heroId!,
            child: GameCover(width: 80, height: 120, juego: review.juego!)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  review.juego!.titulo,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  review.fechaCreacion.toString(),
                  style: TextStyle(color: Colors.grey[500], fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Rating extends StatelessWidget {
  const _Rating({super.key, required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    final contenidoProvider = Provider.of<ContenidoProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    void mensajeSesion() {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Sesión no iniciada"),
            content: Text('Debe iniciar sesión para poder loguear este juego'),
            actions: [
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    }



    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Row(children: Utils.formateaEstrellas(review.nota)),

              const SizedBox(width: 8),
              Text(
                '${review.nota * 0.5} / 5',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  if (userProvider.user != null)
                    contenidoProvider.actualizaLikesReview(
                      userProvider.user,
                      review,
                    );
                    else mensajeSesion();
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
              Text(review.likes.length.toString()),
            ],
          ),
        ],
      ),
    );
  }
}
