import 'package:examen_t3_programacion/models/alojamiento_model.dart';
import 'package:examen_t3_programacion/presentation/widgets/custom_navigation_bar.dart';
import 'package:examen_t3_programacion/providers/bnb_provider.dart';
import 'package:examen_t3_programacion/providers/usuario_provider.dart';
import 'package:examen_t3_programacion/services/fernanBNB_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final alojaProvider = Provider.of<BnbProvider>(context);

    final colors = Theme.of(context).colorScheme;
    FernanbnbService fernanbnbService = FernanbnbService();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.primary,
        centerTitle: true,
        title: Text('Explora alojamientos', style: TextStyle(color: Colors.white),),

      ),
      body: Center(
        child: ListaAlojamientos(alojamientos: alojaProvider.alojamientos),
      ),
      bottomNavigationBar: CustomNavigationBar(index: 0),
    );
  }
}

class ListaAlojamientos extends StatelessWidget {
  const ListaAlojamientos({super.key, required this.alojamientos});

  final List<Alojamiento> alojamientos;

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UsuarioProvider>(context);

    return Container(
      width: MediaQuery.of(context).size.width - 50,
      child: ListView.builder(
        itemCount: alojamientos.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              SizedBox(height: 20,),
              Container(
                width: MediaQuery.of(context).size.width - 50,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Stack(children: [
                      Image(image: NetworkImage(alojamientos[index].img)),
                      IconButton(onPressed: () {
                        userProvider.actualizaFavoritos(alojamientos[index]);
                      }, 
                      icon: userProvider.estaFavorito(alojamientos[index]) 
                      ? Icon(Icons.favorite)
                      : Icon(Icons.favorite_border_outlined))
                      ]),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text('${alojamientos[index].tipo} en ${alojamientos[index].ciudad}',style: TextStyle(fontWeight: FontWeight.bold),),
                        Row(
                          children: [
                            Icon(Icons.star),
                            Text(alojamientos[index].puntuacin.toString()),
                            Text('(${alojamientos[index].votos})')
                          ],
                        )
                      ],
                    ),
                    Text(alojamientos[index].titulo),
                    Text('${alojamientos[index].camas} camas'),
                    Text(alojamientos[index].tipoPropietario),
                    Text('${alojamientos[index].precioNoche}€ noche', style: TextStyle(fontWeight: FontWeight.bold),),

                  ],
                ),
              )
              ],
          );
        },),
    );
  }
}