import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/presentation/widgets/game_cover.dart';
import 'package:escritorio_gameboxd/providers/contenido_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class BuscadorJuegos extends SearchDelegate {
  @override
  String? get searchFieldLabel => 'Buscar Juego';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },
        icon: Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Container();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final contenidoProvider = Provider.of<ContenidoProvider>(context);
    if (query.isEmpty || query.length <= 2) {
      return Container(
        child: Center(
          child: Icon(
            Icons.gamepad_outlined,
            color: Colors.black38,
            size: 100,
          ),
        ),
      );
    } else {
      return FutureBuilder(
        future: contenidoProvider.buscaJuegos(query),
        builder: (context, AsyncSnapshot<List<Juego>> snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          print(snapshot.data);
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (_, index) {
              return _SuggestionItem(juego: snapshot.data![index]);
            },
          );
        },
      );
    }
  }
}

class _SuggestionItem extends StatelessWidget {
  final Juego juego;
  const _SuggestionItem({super.key, required this.juego});

  @override
  Widget build(BuildContext context) {
    juego.heroId = 'search-${juego.id}';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
      child: Row(
        children: [
          Hero(
            tag: juego.heroId!,
            child: GameCover(width: 50, height: 90, juego: juego),
          ),
          SizedBox(width: 15,),
          Text(juego.titulo,style: TextStyle(fontWeight: FontWeight.bold),),
          SizedBox(width: 5,),
          Text(juego.fechaLanzamiento!.year.toString(),style: TextStyle(color: Colors.grey),),
        ],
      ),
    );
  }
}
