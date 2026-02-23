// To parse this JSON data, do
//
//     final usuarioResponse = usuarioResponseFromJson(jsonString);

import 'dart:convert';

import 'package:escritorio_gameboxd/models/collection_model.dart';
import 'package:escritorio_gameboxd/models/juego_model.dart';
import 'package:escritorio_gameboxd/models/review_model.dart';



UsuarioResponse usuarioResponseFromJson(String str) =>
    UsuarioResponse.fromJson(json.decode(str));

String usuarioResponseToJson(UsuarioResponse data) =>
    json.encode(data.toJson());

class UsuarioResponse {
  User? user;
  String? status;

  UsuarioResponse({this.user, this.status});

  factory UsuarioResponse.fromJson(Map<String, dynamic> json) =>
      UsuarioResponse(
        user: json["data"] == null ? null : User.fromJson(json["data"]),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {"data": user?.toJson(), "status": status};
}

class User {
  List<Collection>? colecciones;
  List<Review>? reviews;
  List<Juego>? favoritos;
  String? id;
  String? nombre;
  String? email;
  String? token;
  List<Juego>? deseados;

  User({
    this.colecciones,
    this.reviews,
    this.favoritos,
    this.id,
    this.nombre,
    this.email,
    this.token,
    this.deseados,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    colecciones: json["colecciones"] == null
        ? []
        : List<Collection>.from(
            json["colecciones"]!.map((x) => Collection.fromJson(x)),
          ),
    reviews: json["reviews"] == null
        ? []
        : List<Review>.from(json["reviews"]!.map((x) => Review.fromJson(x))),
    favoritos: json["favoritos"] == null ? [] : List<Juego>.from(json["favoritos"]!.map((x) => Juego.fromJson(x))),
    id: json["id"],
    nombre: json["nombre"],
    email: json["email"],
    token: json["token"],
    deseados: json["deseados"] == null
        ? []
        : List<Juego>.from(json["deseados"]!.map((x) => Juego.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "nombre": nombre,
    "email": email,
    "token": token,
    "colecciones": colecciones == null 
        ? [] 
        : List<dynamic>.from(colecciones!.map((x) => x.id)), 
    "reviews": reviews == null 
        ? [] 
        : List<dynamic>.from(reviews!.map((x) => x.id)),     
    "favoritos": favoritos == null 
        ? [] 
        : List<dynamic>.from(favoritos!.map((x) => x.id)),   
    "deseados": deseados == null 
        ? [] 
        : List<dynamic>.from(deseados!.map((x) => x.id)),    
  };

  double notaMedia() {
    double media = 0;
    if (reviews == null || reviews!.isEmpty) return 0;
    reviews!.forEach((review) {
      media += review.nota!;
    });
    return media / reviews!.length;
  }

  @override
  String toString() {
    return 'User(id: $id, nombre: $nombre, email: $email, '
        'colecciones: ${colecciones?.length ?? 0}, '
        'reviews: ${reviews?.length ?? 0}, '
        'favoritos: ${favoritos?.length ?? 0}, '
        'deseados: ${deseados?.length ?? 0}, '
        'notaMedia: ${reviews != null && reviews!.isNotEmpty ? notaMedia().toStringAsFixed(1) : "N/A"})';
  }
}

class Fecha {
  int? seconds;
  int? nanos;

  Fecha({this.seconds, this.nanos});

  factory Fecha.fromJson(Map<String, dynamic> json) =>
      Fecha(seconds: json["seconds"], nanos: json["nanos"]);

  Map<String, dynamic> toJson() => {"seconds": seconds, "nanos": nanos};
}
