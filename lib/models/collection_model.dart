
import 'package:escritorio_gameboxd/models/juego_model.dart';

class Collection {
    String? descripcion;
    List<Juego>? juegos;
    int? cantidadMeGusta;
    String? idUsuario;
    String? nombreUsuario;
    DateTime? fechaCreacion;
    DateTime? fechaActualizacion;
    String? id;
    String? nombre;

    Collection({
        this.descripcion,
        this.juegos,
        this.cantidadMeGusta,
        this.idUsuario,
        this.nombreUsuario,
        this.fechaCreacion,
        this.fechaActualizacion,
        this.id,
        this.nombre,
    });

    factory Collection.fromJson(Map<String, dynamic> json) => Collection(
        descripcion: json["descripcion"],
        juegos: json["juegos"] == null ? [] : List<Juego>.from(json["juegos"]!.map((x) => Juego.fromJson(x))),
        cantidadMeGusta: json["cantidadMeGusta"],
        idUsuario: json["idUsuario"],
        nombreUsuario: json["nombreUsuario"],
        fechaCreacion: json["fechaCreacion"] == null ? null : DateTime.parse(json["fechaCreacion"]),
        fechaActualizacion: json["fechaActualizacion"] == null ? null : DateTime.parse(json["fechaActualizacion"]),
        id: json["id"],
        nombre: json["nombre"],
    );

    Map<String, dynamic> toJson() => {
        "descripcion": descripcion,
        "juegos": juegos == null ? [] : List<dynamic>.from(juegos!.map((x) => x.toJson())),
        "cantidadMeGusta": cantidadMeGusta,
        "idUsuario": idUsuario,
        "nombreUsuario": nombreUsuario,
        "fechaCreacion": fechaCreacion?.toIso8601String(),
        "fechaActualizacion": fechaActualizacion?.toIso8601String(),
        "id": id,
        "nombre": nombre,
    };
}