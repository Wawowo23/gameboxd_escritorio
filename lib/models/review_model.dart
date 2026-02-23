
import 'package:escritorio_gameboxd/models/juego_model.dart';

class Review {
  final String id;
  final String idUsuario;
  String nombreUsuario; 
  final String comentario;
  final int nota;
  final DateTime? fechaCreacion;
  final Juego? juego;
  final List<String> likes;

  Review({
    required this.id,
    required this.idUsuario,
    required this.nombreUsuario,
    required this.comentario,
    required this.nota,
    this.fechaCreacion,
    this.juego,
    this.likes = const [],
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json["id"] ?? '',
      idUsuario: json["idUsuario"] ?? '',
      nombreUsuario: json["nombreUsuario"] ?? 'Usuario desconocido',
      comentario: json["comentario"] ?? '',
      nota: json["nota"] ?? 0,
      // La review usa String ISO8601
      fechaCreacion: json["fechaCreacion"] == null 
          ? null 
          : DateTime.tryParse(json["fechaCreacion"]),
      juego: json["juego"] == null ? null : Juego.fromJson(json["juego"]),
      // Manejo de likes null -> lista vacía
      likes: json["likes"] == null 
          ? [] 
          : List<String>.from(json["likes"].map((x) => x.toString())),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "idUsuario": idUsuario,
    "idJuego": juego!.id, 
    "comentario": comentario,
    "nota": nota,
    "likes": likes, 
  };

  }
