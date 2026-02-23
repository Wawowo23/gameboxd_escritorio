import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_app_bar.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_navigation_bar.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_text_form_field.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_cover.dart';
import 'package:escritorio_gameboxd/presentation/widgets/review_list.dart';
import 'package:escritorio_gameboxd/providers/contenido_provider.dart';
import 'package:escritorio_gameboxd/providers/user_provider.dart';
import 'package:escritorio_gameboxd/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class GameDetailScreen extends StatelessWidget {
  const GameDetailScreen({super.key, required this.juego});

  final Juego juego;

  @override
  Widget build(BuildContext context) {
    final contenidoProvider = Provider.of<ContenidoProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    void logueaJuego() {
      final _formKey = GlobalKey<FormState>();
      String comentario = '';
      int nota = 0;

      showDialog(
        context: context,
        builder: (context) {
          // Uso el statefulBuilder por lo de las estrllas si no es mas sencillo un AlertDialog sencillo
          return StatefulBuilder(
            builder: (context, setStateDialog) {
              return userProvider.user == null
                  ? AlertDialog(
                      title: Text("Sesión no iniciada"),
                      content: Text(
                        'Debe iniciar sesión para poder loguear este juego',
                      ),
                      actions: [
                        ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text("OK"),
                        ),
                      ],
                    )
                  : AlertDialog(
                      title: Text('Review ${juego.titulo}'),
                      content: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomTextFormField(
                              hint: "Comentario",
                              onChanged: (value) {
                                comentario = value;
                              },
                            ),

                            const SizedBox(height: 30),

                            Column(
                              children: [
                                Text(
                                  "Nota: ${nota.toInt()}/10",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Slider(
                                  value: nota.toDouble(),
                                  min: 0,
                                  max: 10,
                                  divisions: 10,
                                  label: nota.toString(),
                                  activeColor: Colors.red,
                                  onChanged: (value) {
                                    setStateDialog(() {
                                      nota = value.toInt();
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      actions: [
                        ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text("Cancelar"),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            contenidoProvider.nuevaReview(
                              comentario,
                              nota,
                              juego,
                              userProvider.user,
                            );

                            Navigator.pop(context);
                          },

                          child: Text("Guardar"),
                        ),
                      ],
                    );
            },
          );
        },
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomAppBar(texto: juego.titulo, url: juego.urlFondo),
          
          // SliverPadding para que el contenido no toque los bordes en PC
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width > 1000 
                ? (MediaQuery.of(context).size.width - 1000) / 2 
                : 0
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Mantenemos tus widgets originales exactamente como estaban
                _CabeceraDetalleJuego(
                  juego: juego, 
                  
                ),
                _CoverDescription(juego: juego),
                
                const SizedBox(height: 24),
                _Tags(tags: juego.generos, titulo: 'Géneros'),
                const SizedBox(height: 16),
                _Tags(tags: juego.plataformas, titulo: 'Plataformas'),
                const SizedBox(height: 24),
                
                FloatingActionButton.extended(
        onPressed: () => logueaJuego(),
        label: const Text('LOG', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        icon: const Icon(Icons.edit_note_outlined),
        backgroundColor: Colors.red,
      ),
                
                
                const SizedBox(height: 50),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomNavigationBar(index: 0),
    );
  }
}

class _GenerosPlataformas extends StatelessWidget {
  const _GenerosPlataformas({super.key, required this.juego});

  final Juego juego;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _Tags(tags: juego.generos, titulo: 'GENEROS'),
        ),
        Expanded(
          child: _Tags(tags: juego.plataformas, titulo: 'PLATAFORMAS'),
        ),
      ],
    );
  }
}

class _Duraciones extends StatelessWidget {
  const _Duraciones({super.key, required this.juego});

  final Juego juego;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DURACION PRINCIPAL',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  Utils.formateaDuracion(juego.minutosDuracion),
                  style: TextStyle(fontSize: 15),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DURACION COMPLETA',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  Utils.formateaDuracion(juego.minutosDuracionCompleto),
                  style: TextStyle(fontSize: 15),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CabeceraDetalleJuego extends StatelessWidget {
  const _CabeceraDetalleJuego({super.key, required this.juego});

  final Juego juego;

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final contenidoProvider = Provider.of<ContenidoProvider>(context);

    void _insertaEnLista() {
      final List<Widget> filasColecciones = userProvider.user!.colecciones!.map(
        (coleccion) {
          return ListTile(
            leading: const Icon(Icons.library_books_outlined),
            title: Text(coleccion.nombre!),
            trailing: IconButton(
              icon: const Icon(Icons.add_circle_outline, color: Colors.red),
              onPressed: () {
                contenidoProvider.insertaJuegoLista(
                  userProvider.user!,
                  coleccion,
                  juego,
                );
                Navigator.pop(context);
              },
            ),
          );
        },
      ).toList();

      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Añade - ${juego.titulo}'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: filasColecciones,
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  context.pop();
                },
                child: Text('Terminar'),
              ),
            ],
          );
        },
      );
    }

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

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Rating con estilo compacto
              Row(
                children: [
                  const Icon(Icons.star_border, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    juego.notaMedia.toString(),
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      if (userProvider.user == null) {
                        mensajeSesion();
                      } else
                        _insertaEnLista();
                    },
                    icon: Icon(Icons.add_box_outlined),
                  ),
                  AnimatedScale(
                    scale: 0.8,
                    duration: Duration(milliseconds: 400),
                    child: IconButton(
                      onPressed: () {
                        if (userProvider.user == null) {
                          mensajeSesion();
                        } else
                          userProvider.actualizaDeseados(juego);
                      },
                      icon: userProvider.user == null
                          ? Icon(Icons.access_time_outlined)
                          : userProvider.estaEnDeseados(juego.id)
                          ? Icon(Icons.access_time_filled)
                          : Icon(Icons.access_time_outlined),
                    ),
                  ),
                  AnimatedScale(
                    scale: 0.8,
                    duration: Duration(milliseconds: 400),
                    child: IconButton(
                      onPressed: () {
                        if (userProvider.user == null) {
                          mensajeSesion();
                        } else
                          userProvider.actualizaFavoritos(juego);
                      },
                      icon: userProvider.user == null
                          ? Icon(Icons.favorite_outline)
                          : userProvider.estaEnFavoritos(juego.id)
                          ? Icon(Icons.favorite)
                          : Icon(Icons.favorite_outline),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Share.share(
                        '¡Si te interesan los ${juego.generos[0]} echale un vistazo a "${juego.titulo}"!',
                      );
                    },
                    icon: const Icon(Icons.share_outlined),
                  ),
                ],
              ),
            ],
          ),
          Text(
            juego.titulo,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
          Text(
            juego.subtitulo,
            style: TextStyle(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: Colors.grey,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

class _Tags extends StatelessWidget {
  const _Tags({super.key, required this.tags, required this.titulo});

  final String titulo;
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 8),
          Wrap(
            spacing: 8.0,
            runSpacing: 4.0,
            children: Utils.formateaTags(tags),
          ),
        ],
      ),
    );
  }
}



class _CoverDescription extends StatelessWidget {
  const _CoverDescription({super.key, required this.juego});

  final Juego juego;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              // Poster un poco más grande para escritorio
              GameCover(width: 150, height: 220, juego: juego),
              const SizedBox(height: 12),
              Text(
                Utils.formateaFecha(juego.fechaLanzamiento),
                style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(width: 30), // Más espacio entre póster y texto
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sinopsis',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
                ),
                const SizedBox(height: 15),
                Text(
                  juego.descripcion,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}