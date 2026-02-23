import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/models/usuario_response.dart';
import 'package:escritorio_gameboxd/services/user_service.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {

  bool cargaPeticion = false;

  UserService userService = UserService();
  User? user = null;

  UserProvider(){

  }

  void cargando() {
    cargaPeticion = !cargaPeticion;
  }

  Future<bool> login(String email, String pass) async {
    print('Entra provider');
    user = await userService.login(email,pass);
    if (user == null) return false;
    print(user);
    return true;
  }

  Future<bool> registro(String email, String pass, String usuario, String fecha_nacimiento) async {
    user = await userService.registro(email,pass,usuario,fecha_nacimiento);
    if (user == null) return false;
    return true;
  }

  actualizaFavoritos(Juego juego) {
    
    if (estaEnFavoritos(juego.id)) user!.favoritos!.removeWhere((juegoLista) => juegoLista.id == juego.id);
    else user!.favoritos!.add(juego);

    userService.actualizaUsuario(user);
    notifyListeners();
  }
  
  bool estaEnFavoritos(String id) {
    bool existe = false;
    user!.favoritos!.forEach((juego) {
      if (juego.id == id) existe = true;
    });

    return existe;
  }

  void actualizaDeseados(Juego juego) {
    if (estaEnDeseados(juego.id)) user!.deseados!.removeWhere((juegoLista) => juegoLista.id == juego.id);
    else user!.deseados!.add(juego);

    userService.actualizaUsuario(user);
    notifyListeners();
  }

  bool estaEnDeseados(String id) {
    bool existe = false;
    user!.deseados!.forEach((juego) {
      if (juego.id == id) existe = true;
    });

    return existe;
  }

  cierraSesion() {
    user = null;
  }
}