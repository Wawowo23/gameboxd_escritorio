import 'package:escritorio_gameboxd/models/collection_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

class CollectionsList extends StatelessWidget {
  const CollectionsList({super.key, required this.colecciones});

  final List<Collection> colecciones;

  @override
  Widget build(BuildContext context) {
    final miniaturasColecciones = colecciones.map((coleccion) {
      return Column(
        children: [
          _CollectionMiniatura(coleccion: coleccion),
          const Divider(),
        ],
      );
    }).toList();

    return Column(children: miniaturasColecciones);
  }
}

class _CollectionMiniatura extends StatelessWidget {
  const _CollectionMiniatura({super.key, required this.coleccion});

  final Collection coleccion;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
      child: GestureDetector(
        onTap: () {
          context.push('/detalle_coleccion', extra: coleccion);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fila Superior: Usuario y Nombre de la colección
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coleccion.nombre!,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Por ${coleccion.nombreUsuario}',
                        style: const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Share.share('¡Echale un vistazo a la nueva coleccion de ${coleccion.nombreUsuario} "${coleccion.nombre}"!');
                  },
                  icon: const Icon(Icons.share_outlined, size: 20),
                ),
              ],
            ),
            
            const SizedBox(height: 12),

            // Contenedor de las miniaturas
            // Usamos un LayoutBuilder para que las fotos no se vuelvan locas en PC
            LayoutBuilder(
              builder: (context, constraints) {
                // Limitamos el ancho de la tira de imágenes en escritorio
                final double rowWidth = constraints.maxWidth > 600 ? 600 : constraints.maxWidth;
                final int huecos = 5;
                
                return Center(
                  child: SizedBox(
                    width: rowWidth,
                    height: 100, // Altura fija para que todas las filas sean iguales
                    child: Builder(
                      builder: (context) {
                        List<Widget> portadas = List.generate(huecos, (index) {
                          bool tieneJuego = coleccion.juegos != null && coleccion.juegos!.length > index;
                          final juego = tieneJuego ? coleccion.juegos![index] : null;

                          return Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  right: index < huecos - 1
                                      ? const BorderSide(color: Colors.black26, width: 0.5)
                                      : BorderSide.none,
                                ),
                              ),
                              child: FadeInImage(
                                placeholder: const AssetImage('assets/images/no-image.jpg'),
                                image: NetworkImage(
                                  (tieneJuego && juego?.urlPortada != null)
                                      ? juego!.urlPortada!
                                      : 'https://placehold.co/400x600.png?text=""',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        });

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Row(children: portadas),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}