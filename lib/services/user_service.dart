import 'dart:convert';

import 'package:escritorio_gameboxd/models/usuario_response.dart';
import 'package:http/http.dart';

class UserService {
  final _url = 'https://backend-gameboxd-1.onrender.com/api/v1/';

  Future<User?> login(String email, String pass) async {
    print('Entra servicio');
    print(email);
    print(pass);
   Uri uri = Uri.parse('${_url}usuarios/'); 
  final response = await post(
    uri,
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
    },
    body: jsonEncode({
      'email': email.trim(),
      'pass': pass.trim(),
    }),
  );

    print(response);

    print(response.body);

    if (response.statusCode != 200) return null;

    UsuarioResponse usuarioResponse = usuarioResponseFromJson(response.body);

    print(usuarioResponse);

    return usuarioResponse.user;
  }

  Future<User?> registro(String email, String pass, String usuario, String fecha_nacimiento) async {
    print('Entra servicio');
    
   Uri uri = Uri.parse('${_url}usuarios/new'); 

  final response = await post(
    uri,
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
    },
    body: jsonEncode({
      'email': email.trim(),
      'pass': pass.trim(),
      'fechaNacimiento': formatFecha(fecha_nacimiento.trim()),
      'nombre': usuario.trim(),
    }),
  );

    print(response);

    print(response.body);

    if (response.statusCode != 201) return null;

    UsuarioResponse usuarioResponse = usuarioResponseFromJson(response.body);

    print(usuarioResponse);

    return usuarioResponse.user;

  }

  String formatFecha(String fecha) {
  try {
    final partes = fecha.split('/');
    if (partes.length != 3) return fecha;
    
    return '${partes[2]}-${partes[1]}-${partes[0]}';
  } catch (e) {
    return fecha;
  }
}

  Future<void> actualizaUsuario(User? user) async{
      print('Entra servicio');
    
   Uri uri = Uri.parse('${_url}usuarios/${user!.id}'); 

  final response = await put(
    uri,
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
      'Accept': 'application/json',
      'Authorization':'Bearer ${user.token}'
    },
    body: jsonEncode(user.toJson()),
  );

    print(response); 
    print(response.body);

  }
}
