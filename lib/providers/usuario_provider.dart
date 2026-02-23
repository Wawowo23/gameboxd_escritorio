import 'package:examen_t3_programacion/models/alojamiento_model.dart';
import 'package:examen_t3_programacion/models/usuario_model.dart';
import 'package:examen_t3_programacion/services/fernanBNB_service.dart';
import 'package:flutter/material.dart';

class UsuarioProvider extends ChangeNotifier {

  FernanbnbService fernanbnbService = FernanbnbService();
  List<Usuario> usuarios = [];
  Usuario? loggedUser;

  void logOut() {
    loggedUser = null;
    notifyListeners();
  }

  void login(Usuario usuario) {
    loggedUser = usuario;
    notifyListeners();
  }

  registro(String user, String pass) {
    Usuario usuarioNuevo = Usuario(pass: pass, user: user, reservas: [], favoritos: []);
    fernanbnbService.registro(usuarioNuevo);
    usuarios.add(usuarioNuevo);
    notifyListeners();
  }

  bool estaFavorito(Alojamiento alojamiento) {
    return loggedUser!.favoritos!.contains(alojamiento.titulo);
  }

  void actualizaFavoritos(Alojamiento alojamiento) {
    bool favorito = false;
    if (estaFavorito(alojamiento)) loggedUser!.favoritos!.remove(alojamiento.titulo);
    else {
      loggedUser!.favoritos!.add(alojamiento.titulo);
      favorito = true;
    }
    fernanbnbService.actualizaFavorito(loggedUser!.user,alojamiento.titulo,favorito);
    notifyListeners();
  }

}