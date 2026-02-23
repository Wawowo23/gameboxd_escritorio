import 'dart:convert';

import 'package:examen_t3_programacion/models/alojamiento_model.dart';
import 'package:examen_t3_programacion/models/ruta_model.dart';
import 'package:examen_t3_programacion/models/usuario_model.dart';
import 'package:http/http.dart';

class FernanbnbService {
  
  final String _url = 'https://examen-t3-2022-default-rtdb.europe-west1.firebasedatabase.app/';
  final String _urlFirebase = 'https://examen-cc9fa-default-rtdb.europe-west1.firebasedatabase.app/';


  Future<List<Usuario>> getUsuarios() async {
    Uri uri = Uri.parse('${_url}usuarios.json');
    List<Usuario> usuarios = [];

    Response response = await get(uri);

    if (response.statusCode != 200) return usuarios;

    print(response.body);
    usuarios = usuarioFromJson(response.body);
    usuarios.forEach((user) async{
      user.favoritos!.addAll(await getFavoritos(user.user));
    });
    print(usuarios);

    return usuarios;
  }

  Future<List<Usuario>> getUsuariosPropios() async {
    Uri uri = Uri.parse('$_urlFirebase/usuarios.json');
    List<Usuario> usuarios = [];

    Response response = await get(uri);
    

    if (response.statusCode != 200 || response.body.isEmpty || response.body == '""') return usuarios;
    
    Map<String,dynamic> mapaUsers = jsonDecode(response.body);

    mapaUsers.forEach((id,user) async {
      Usuario usuario = Usuario.fromJson(user); 
      usuarios.add(usuario);
      List<String> favoritos = await getFavoritos(usuario.user);
      usuario.favoritos!.addAll(favoritos);
    });
    print(usuarios);

    return usuarios;
  }

  Future<List<Alojamiento>> getAlojamientos() async {
    Uri uri = Uri.parse('${_url}alojamientos.json');

    print('Entra');
    List<Alojamiento> alojamientos = [];

    Response response = await get(uri);
    print('Entra');
    if (response.statusCode != 200) return alojamientos;
    print(jsonDecode(response.body));
    Map<String,dynamic> mapaAlojamientos = jsonDecode(response.body);
    mapaAlojamientos.forEach((id,alojamiento) {
      print(alojamiento);
      if (alojamiento['Puntuación'] == 'Nuevo') alojamiento['Puntuación'] = 0;
      alojamientos.add(Alojamiento.fromJson(alojamiento));
    });
    print('Alojamientos');
    print(alojamientos);

    return alojamientos;
  }

  void registro(Usuario usuarioNuevo) async {
    Uri uri = Uri.parse('$_urlFirebase/usuarios.json');
    List<Usuario> usuarios = [];

    Response response = await post(uri,body: jsonEncode(usuarioNuevo.toJson()));
    
  }

  actualizaFavorito(String user, String titulo, bool favorito) async {
    Uri uri = Uri.parse('$_urlFirebase/favoritos/$user/$titulo.json');
    Map<String,bool> mapaValor = {
      'valor':favorito
    };

    Response response = await put(uri,body: jsonEncode(mapaValor));
  }
  
  Future<List<String>> getFavoritos(String user) async {
    List<String> favs = [];
    Uri uri = Uri.parse('$_urlFirebase/favoritos/$user.json');
    Response response = await get(uri);

    Map<String,dynamic> mapFavs = jsonDecode(response.body);

    mapFavs.forEach((nombre,valor) {
      favs.add(nombre);
    });

    return favs;

  }
}