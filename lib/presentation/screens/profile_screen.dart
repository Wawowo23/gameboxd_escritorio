import 'package:escritorio_gameboxd/models/collection_model.dart';
import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/models/review_model.dart';
import 'package:escritorio_gameboxd/models/usuario_response.dart';
import 'package:escritorio_gameboxd/presentation/widgets/collections_list.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_app_bar.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_navigation_bar.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_text_form_field.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_slider.dart';
import 'package:escritorio_gameboxd/presentation/widgets/games_wrap.dart';
import 'package:escritorio_gameboxd/presentation/widgets/review_list.dart';
import 'package:escritorio_gameboxd/providers/contenido_provider.dart';
import 'package:escritorio_gameboxd/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final contenidoProvider = Provider.of<ContenidoProvider>(context);

    void _creaLista() {
      final _formKey = GlobalKey<FormState>();
      String titulo = '';
      String descripcion = '';
      int nota = 0;

      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
                      title: Text('Nueva Colección'),
                      content: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomTextFormField(
                              hint: "Título",
                              onChanged: (value) {
                                titulo = value;
                              },
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) return 'Este campo es obligatorio';
                                return '';
                              },
                            ),

                            const SizedBox(height: 30),
                            CustomTextFormField(
                              hint: "Descripción",
                              onChanged: (value) {
                                descripcion = value;
                              },
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) return 'Este campo es obligatorio';
                                return '';
                              },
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
                            contenidoProvider.nuevaColeccion(
                              titulo,
                              descripcion,
                              userProvider.user
                            );

                            Navigator.pop(context);
                          },

                          child: Text("Guardar"),
                        ),
                      ],
                    );
            },
          );
        
    }

    if (userProvider.user == null) {
      return Scaffold(
        body: _VistaSinInicioSesion(),
        bottomNavigationBar: const CustomNavigationBar(index: 3),
      );
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              // La AppBar ahora sí ocupa todo el ancho, evitando el efecto "cortado"
              CustomAppBar(texto: userProvider.user!.nombre!, url: ''),
              SliverList(
                delegate: SliverChildListDelegate([
                  // Centramos solo el contenido de la cabecera
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1000),
                      child: _AvatarNombreStats(user: userProvider.user!),
                    ),
                  ),
                  const SizedBox(height: 30),
                  // Centramos el slider de favoritos
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1000),
                      child: GameSlider(
                        titulo: 'Favoritos',
                        nextPage: () {},
                        juegos: userProvider.user!.favoritos!,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ]),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverAppBarDelegate(
                  // La TabBar también se verá mejor si la centramos un poco
                  TabBar(
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.grey,
                        indicatorColor: Colors.red,
                        tabs: [
                          Tab(text: 'Reviews'),
                          Tab(text: 'Listas'),
                          Tab(text: 'Deseados'),
                        ],
                      ),
                    ),
              )
            ];
          },
          // El cuerpo de las pestañas también centrado
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: TabBarView(
                children: [
                  _ReviewsTab(
                    reviews: userProvider.user!.reviews!,
                    nombreUsuario: userProvider.user!.nombre!,
                  ),
                  _ListasTab(
                    listas: userProvider.user!.colecciones!,
                    nombreUsuario: userProvider.user!.nombre!,
                  ),
                  _DeseadosTab(deseados: userProvider.user!.deseados!),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: SpeedDial(
          icon: Icons.settings_outlined,
          children: [
            SpeedDialChild(
              child: const Icon(Icons.list),
              label: 'Crear lista',
              onTap: () => _creaLista(),
            ),
            SpeedDialChild(
              child: const Icon(Icons.logout_outlined),
              label: 'Cerrar Sesión',
              onTap: () {
                userProvider.cierraSesion();
                context.pushReplacement('/');
              },
            ),
          ],
        ),
        bottomNavigationBar: const CustomNavigationBar(index: 3),
      ),
    );
  }
}

class _ReviewsTab extends StatelessWidget {
  const _ReviewsTab({
    super.key,
    required this.reviews,
    required this.nombreUsuario,
  });

  final List<Review> reviews;
  final String nombreUsuario;

  @override
  Widget build(BuildContext context) {
    reviews.forEach((review) {
      review.nombreUsuario = nombreUsuario;
    });
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate([
            ReviewList(vistaPerfil: true, reviews: reviews),
          ]),
        ),
      ],
    );
  }
}

class _ListasTab extends StatelessWidget {
  const _ListasTab({
    super.key,
    required this.listas,
    required this.nombreUsuario,
  });

  final String nombreUsuario;

  final List<Collection> listas;

  @override
  Widget build(BuildContext context) {
    listas.forEach((lista) {
      lista.nombreUsuario = nombreUsuario;
    });

    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate([
            CollectionsList(colecciones: listas),
          ]),
        ),
      ],
    );
  }
}

class _DeseadosTab extends StatelessWidget {
  const _DeseadosTab({super.key, required this.deseados});

  final List<Juego> deseados;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate([
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: GamesWrap(juegos: deseados),
              ),
            ),
          ]),
        ),
      ],
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);
  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}

class _AvatarNombreStats extends StatelessWidget {
  const _AvatarNombreStats({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Separación equilibrada
        children: [
          // Sección Avatar y Nombre
          Row(
            children: [
              CircleAvatar(
                radius: 35,
                child: Text(
                  user.nombre!.substring(0, 2).toUpperCase(),
                  style: const TextStyle(fontSize: 25),
                ),
              ),
              const SizedBox(width: 15),
              Text(
                user.nombre!,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),

          // Sección Estadísticas (Ahora con ancho controlado)
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300), // Evita que se estiren
            child: Container(
              height: 80,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: const Color.fromARGB(255, 60, 60, 60), // Un tono más oscuro y elegante
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _StatItem(label: 'Reviews', value: user.reviews!.length.toString()),
                  VerticalDivider(color: Colors.white24, indent: 20, endIndent: 20),
                  _StatItem(label: 'Media', value: user.notaMedia().toString().substring(0, 3)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget auxiliar para no repetir código en las stats
class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}

class _VistaSinInicioSesion extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_circle_outlined, size: 100, color: Colors.grey),
            const SizedBox(height: 20),
            const Text(
              "Únete a la comunidad",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              "Inicia sesión para llevar el control de tus juegos, hacer reviews y crear tus propias listas.",
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red, 
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () => context.pushReplacement('/'), 
                child: const Text("Iniciar Sesión", style: TextStyle(color: Colors.white)),
              ),
            ),
            
            const SizedBox(height: 15),
            
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () => context.pushReplacement('/registro'),
                child: const Text("Crear una cuenta", style: TextStyle(color: Colors.red)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}