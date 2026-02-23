// To parse this JSON data, do
//
//     final usuario = usuarioFromJson(jsonString);

import 'dart:convert';

List<Usuario> usuarioFromJson(String str) => List<Usuario>.from(json.decode(str).map((x) => Usuario.fromJson(x)));

String usuarioToJson(List<Usuario> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Usuario {
    String pass;
    String user;
    List<String>? reservas;
    List<String>? favoritos;

    Usuario({
        required this.pass,
        required this.user,
        required this.reservas,
        required this.favoritos
    });

    factory Usuario.fromJson(Map<String, dynamic> json) => Usuario(
        pass: json["pass"].toString(),
        user: json["user"],
        reservas: json["reservas"] ?? [],
        favoritos: json["favoritos"] ?? []
    );

    Map<String, dynamic> toJson() => {
        "pass": pass,
        "user": user,
        "reservas":reservas,
        "favoritos":favoritos
    };
}
