import 'package:escritorio_gameboxd/models/collection_model.dart';
import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/models/review_model.dart';
import 'package:escritorio_gameboxd/models/usuario_response.dart';
import 'package:escritorio_gameboxd/services/contenido_service.dart';
import 'package:escritorio_gameboxd/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ContenidoProvider extends ChangeNotifier {

  bool cargaPeticion = false;

  ContenidoService contenidoService = ContenidoService();
  List<Juego> populares = [];
  List<Juego> nuevosLanzamientos = [];
  List<Review> reviewsPopulares = [];
  List<Review> reviewsReciente = [];
  List<Collection> coleccionesRecientes = [];
  Juego? juegoRandom = null;


  ContenidoProvider(){
    getJuegosPopulares();
    getUltimosLanzamientos();
    getReviewsRecientes();
    getReviewsPopulares();
    getJuegoRandom();
    getColeccionesRecientes();

  }

  getJuegosPopulares() async {
    populares = await contenidoService.getJuegosPopulares();
    notifyListeners();

  }
  
  getUltimosLanzamientos() async {
    nuevosLanzamientos = await contenidoService.getNuevosLanzamientos();
    notifyListeners();
  }
  
  getReviewsRecientes() async {
    reviewsReciente = await contenidoService.getReviewsRecientes();
    notifyListeners();
  }

  getReviewsPopulares() async {
    reviewsPopulares = await contenidoService.getReviewsPopulares();
    notifyListeners();
  }
  
  getJuegoRandom() async{
    juegoRandom = await contenidoService.getJuegoRandom();
    notifyListeners();
  }
  
  getColeccionesRecientes() async{
    coleccionesRecientes = await contenidoService.getColeccionesRecientes();
    notifyListeners();
  }

  actualizaLikesReview(User? usuario, Review review) {
    if (existeEnLikes(usuario!.id!,review)) review.likes.remove(usuario.id);
    else review.likes.add(usuario.id!);

    contenidoService.actualizaLikes(review,usuario);
    notifyListeners();
  }

  bool existeEnLikes(String id,Review review) {
    return review.likes.contains(id);
  }

  nuevaReview(String comentario, int nota, Juego juego, User? user) async{
    Review nuevaReview = await contenidoService.postReview(comentario,nota,juego,user);
    user!.reviews!.add(nuevaReview);
    reviewsReciente.add(nuevaReview);
    reviewsPopulares.add(nuevaReview);
    notifyListeners();
    
  }

  nuevaColeccion(String titulo, String descripcion, User? user) async{
    Collection nuevaColeccion = await contenidoService.postCollection(titulo,descripcion,user);
    user!.colecciones!.add(nuevaColeccion);
    coleccionesRecientes.add(nuevaColeccion);
    
    notifyListeners();
  }

  insertaJuegoLista(User usuario, Collection coleccionModificada, Juego juego) {
    coleccionModificada.juegos!.add(juego);
    usuario.colecciones!.forEach((coleccion) {
      if (coleccion.id == coleccionModificada.id) coleccion.juegos!.add(juego);
    });
    contenidoService.modificaColeccion(coleccionModificada,usuario);
    notifyListeners();
  }

  Future<List<Juego>>? buscaJuegos(String query) async {
    return await contenidoService.buscaJuegos(query);
  }

  
}