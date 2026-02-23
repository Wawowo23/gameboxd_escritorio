import 'dart:convert';

import 'package:escritorio_gameboxd/models/collection_model.dart';
import 'package:escritorio_gameboxd/models/collection_response.dart';
import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/models/juego_response.dart';
import 'package:escritorio_gameboxd/models/random_response.dart';
import 'package:escritorio_gameboxd/models/review_model.dart';
import 'package:escritorio_gameboxd/models/review_response.dart';
import 'package:escritorio_gameboxd/models/usuario_response.dart';
import 'package:http/http.dart';

class ContenidoService {
  final _url = 'https://backend-gameboxd-1.onrender.com/api/v1/';

  Future<List<Juego>> getJuegosPopulares() async {
    print('Entra servicio');
    List<Juego> populares = [];
    
    Uri uri = Uri.parse(
      '${_url}juegos/?limit=20&order=asc&sort=popularity',
    ); 

    final response = await get(uri);


    print(response.body);

    if (response.statusCode != 200) return populares;

    JuegoResponse juegoResponse = juegoResponseFromJson(response.body);

    print(juegoResponse);

    return juegoResponse.data!;
  }

  Future<Juego> getJuegoRandom() async {
   
    
    Uri uri = Uri.parse(
      '${_url}juegos/random',
    ); 

    final response = await get(uri);


    print(response.body);


    RandomResponse randomResponse = randomResponseFromJson(response.body);

    print(randomResponse);

    return randomResponse.juego!;
  }

  Future<List<Juego>> getNuevosLanzamientos() async {
    print('Entra servicio');
    List<Juego> populares = [];
    
    Uri uri = Uri.parse(
      '${_url}juegos/?limit=20&order=desc&sort=date',
    ); 

    final response = await get(uri);


    print(response.body);

    if (response.statusCode != 200) return populares;

    JuegoResponse juegoResponse = juegoResponseFromJson(response.body);

    print(juegoResponse);

    return juegoResponse.data!;
  }

  Future<List<Review>> getReviewsRecientes() async {
    List<Review> recientes = [];
    
    Uri uri = Uri.parse(
      '${_url}reviews/?limit=20&order=desc&sort=date',
    ); 

    final response = await get(uri);


    print(response.body);

    if (response.statusCode != 200) return recientes;

    ReviewResponse reviewResponse = reviewResponseFromJson(response.body);

    print(reviewResponse);

    return reviewResponse.data!;
  }

  Future<List<Review>> getReviewsPopulares() async {
    List<Review> recientes = [];
    
    Uri uri = Uri.parse(
      '${_url}reviews/?limit=20&order=asc&sort=popularity',
    );

    final response = await get(uri);


    print(response.body);

    if (response.statusCode != 200) return recientes;

    ReviewResponse reviewResponse = reviewResponseFromJson(response.body);

    print(reviewResponse);

    return reviewResponse.data!;
  }

  Future<List<Collection>> getColeccionesRecientes() async {
    List<Collection> colecciones = [];

    Uri uri = Uri.parse(
      '${_url}colecciones/?limit=20&sort=date',
    );

    final response = await get(uri);


    print(response.body);

    if (response.statusCode != 200) return colecciones;

    ColeccionResponse coleccionResponse = coleccionResponseFromJson(response.body);

    print(coleccionResponse);

    colecciones = coleccionResponse.colecciones!;

    return colecciones;

  }

  Future<void> actualizaLikes(Review review, User? usuario) async{
    Uri uri = Uri.parse('${_url}reviews/like/${review.id}'); 

  Map<String,String> mapaId = {"idUsuario":"${usuario!.id}"};

  final response = await patch(
    uri,
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
      'Authorization':'Bearer ${usuario.token}'
    },
    body: jsonEncode(mapaId),
  );

    print(response); 
    print(response.body);
  }

  Future<Review> postReview(String comentario, int nota, Juego juego, User? user) async {
    Uri uri = Uri.parse('${_url}reviews/'); 

  Map<String,dynamic> mapaReview = {
    "comentario":comentario,
    "idUsuario":user!.id,
    "idJuego":juego.id,
    "nota":nota
    };

  final Response response = await post(
    uri,
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
      'Authorization':'Bearer ${user.token}'
    },
    body: jsonEncode(mapaReview),
  );

  print(response.body);

  Map<String,dynamic> mapaRespuesta = jsonDecode(response.body);

  print(mapaRespuesta);

  Review nuevaReview = Review.fromJson(mapaRespuesta['data']);

  return nuevaReview;
  }

  Future<Collection> postCollection(String titulo, String descripcion, User? user) async {
    Uri uri = Uri.parse('${_url}colecciones/'); 

  Map<String,dynamic> mapaColeccion = {
    "descripcion":descripcion,
    "idUsuario":user!.id,
    "nombre":titulo,
    };

  final Response response = await post(
    uri,
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
      'Authorization':'Bearer ${user.token}'
    },
    body: jsonEncode(mapaColeccion),
  );

  print(response.body);

  Map<String,dynamic> mapaRespuesta = jsonDecode(response.body);

  print(mapaRespuesta);

  Collection nuevaColeccion = Collection.fromJson(mapaRespuesta['data']);

  return nuevaColeccion;
  }

  Future<void> modificaColeccion(Collection coleccionModificada, User usuario) async{
    Uri uri = Uri.parse('${_url}colecciones/');
    print('Entra') ;

  

  final Response response = await put(
    uri,
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
      'Authorization':'Bearer ${usuario.token}'
    },
    body: jsonEncode(coleccionModificada.toJson()),
  );

  print(response.body);
  }

  Future<List<Juego>> buscaJuegos(String query) async {
    List<Juego> encontrados = [];
    
    Uri uri = Uri.parse(
      '${_url}juegos/?nombre=$query&limit=20&order=asc&sort=popularity',
    ); 

    print(uri);

    Response response = await get(uri);


    print(response.body);

    if (response.statusCode != 200) return encontrados;

    JuegoResponse juegoResponse = juegoResponseFromJson(response.body);

    print(juegoResponse);

    return juegoResponse.data!;
  }
  
}
