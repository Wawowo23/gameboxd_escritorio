
import 'package:escritorio_gameboxd/models/usuario_response.dart';

class Juego {
  final String id;
  final String titulo;
  final String subtitulo;
  final String descripcion;
  final String? urlPortada; // Añadido
  final String? urlFondo;   // Añadido
  final int minutosDuracion;
  final int minutosDuracionCompleto;
  final List<String> plataformas;
  final List<String> generos;
  final List<String> tags;
  final double notaMedia;
  final int numNotas;       // Añadido
  final DateTime? fechaLanzamiento;
  final DateTime? fechaCreacion;      // Añadido
  final DateTime? fechaActualizacion; // Añadido
  final Desarrolladora? desarrolladora; // Añadido
  final Publisher? publisher;          
  String? heroId; 

  Juego({
    required this.id,
    required this.titulo,
    required this.subtitulo,
    required this.descripcion,
    this.urlPortada,
    this.urlFondo,
    this.minutosDuracion = 0,
    this.minutosDuracionCompleto = 0,
    this.plataformas = const [],
    this.generos = const [],
    this.tags = const [],
    this.notaMedia = 0.0,
    this.numNotas = 0,
    this.fechaLanzamiento,
    this.fechaCreacion,
    this.fechaActualizacion,
    this.desarrolladora,
    this.publisher,
    this.heroId
  });

  factory Juego.fromJson(Map<String, dynamic> json) {
    return Juego(
      id: json["id"] ?? '',
      titulo: json["titulo"] ?? 'Sin título',
      subtitulo: json["subtitulo"] ?? '',
      descripcion: json["descripcion"] ?? '',
      urlPortada: json["urlPortada"],
      urlFondo: json["urlFondo"],
      minutosDuracion: json["minutosDuracion"] ?? 0,
      minutosDuracionCompleto: json["minutosDuracionCompleto"] ?? 0,
      plataformas: List<String>.from(json["plataformas"] ?? []),
      generos: List<String>.from(json["generos"] ?? []),
      tags: List<String>.from(json["tags"] ?? []),
      notaMedia: _parseNotaMedia(json["notaMedia"]),
      numNotas: json["numNotas"] ?? 0,
      fechaLanzamiento: _parseFechaGeneral(json["fechaLanzamiento"]),
      fechaCreacion: _parseFechaGeneral(json["fechaCreacion"]),
      fechaActualizacion: _parseFechaGeneral(json["fechaActualizacion"]),
      desarrolladora: json["desarrolladora"] != null 
          ? Desarrolladora.fromJson(json["desarrolladora"]) 
          : null,
      publisher: json["publisher"] != null 
          ? Publisher.fromJson(json["publisher"]) 
          : null,
    );
  }

  // Helper polivalente: detecta si la fecha viene como String ISO o como objeto Firestore
  static DateTime? _parseFechaGeneral(dynamic fecha) {
    if (fecha == null) return null;
    
    // Si viene como String (ej: "2024-02-20T...")
    if (fecha is String) {
      return DateTime.tryParse(fecha);
    }
    
    // Si viene como Map (ej: {"seconds": 12345, "nanos": 0})
    if (fecha is Map) {
      final seconds = fecha["seconds"] as int?;
      if (seconds != null) {
        return DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
      }
    }
    return null;
  }

  static double _parseNotaMedia(dynamic nota) {
    if (nota == null || nota == "NaN") return 0.0;
    if (nota is num) return nota.toDouble();
    if (nota is String) return double.tryParse(nota) ?? 0.0;
    return 0.0;
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "titulo": titulo,
    "subtitulo": subtitulo,
    "descripcion": descripcion,
    "urlPortada": urlPortada,
    "urlFondo": urlFondo,
    "notaMedia": notaMedia,
    "numNotas": numNotas,
    "plataformas": plataformas,
    "generos": generos,
    "tags": tags,
    "minutosDuracion": minutosDuracion,
    "minutosDuracionCompleto": minutosDuracionCompleto,
    "fechaLanzamiento": fechaLanzamiento?.toIso8601String(),
    "desarrolladora": desarrolladora?.toJson(),
    "publisher": publisher?.toJson(),
  };
}

class Desarrolladora {
    Fecha? fechaFundacion;
    List<String>? desarrollados;
    List<dynamic>? publicados;
    Fecha? fechaActualizacion;
    Fecha? fechaCreacion;
    String? id;
    String? urlLogo;
    String? nombre;
    String? nacionalidad;

    Desarrolladora({
        this.fechaFundacion,
        this.desarrollados,
        this.publicados,
        this.fechaActualizacion,
        this.fechaCreacion,
        this.id,
        this.urlLogo,
        this.nombre,
        this.nacionalidad,
    });

    factory Desarrolladora.fromJson(Map<String, dynamic> json) => Desarrolladora(
        fechaFundacion: json["fechaFundacion"] == null ? null : Fecha.fromJson(json["fechaFundacion"]),
        desarrollados: json["desarrollados"] == null ? [] : List<String>.from(json["desarrollados"]!.map((x) => x)),
        publicados: json["publicados"] == null ? [] : List<dynamic>.from(json["publicados"]!.map((x) => x)),
        fechaActualizacion: json["fechaActualizacion"] == null ? null : Fecha.fromJson(json["fechaActualizacion"]),
        fechaCreacion: json["fechaCreacion"] == null ? null : Fecha.fromJson(json["fechaCreacion"]),
        id: json["id"],
        urlLogo: json["urlLogo"],
        nombre: json["nombre"],
        nacionalidad: json["nacionalidad"],
    );

    Map<String, dynamic> toJson() => {
        "fechaFundacion": fechaFundacion?.toJson(),
        "desarrollados": desarrollados == null ? [] : List<dynamic>.from(desarrollados!.map((x) => x)),
        "publicados": publicados == null ? [] : List<dynamic>.from(publicados!.map((x) => x)),
        "fechaActualizacion": fechaActualizacion?.toJson(),
        "fechaCreacion": fechaCreacion?.toJson(),
        "id": id,
        "urlLogo": urlLogo,
        "nombre": nombre,
        "nacionalidad": nacionalidad,
    };
}



class Publisher {
    Fecha? fechaFundacion;
    List<dynamic>? desarrollados;
    Fecha? fechaCreacion;
    List<String>? publicados;
    Fecha? fechaActualizacion;
    String? id;
    String? urlLogo;
    String? nombre;
    String? nacionalidad;

    Publisher({
        this.fechaFundacion,
        this.desarrollados,
        this.fechaCreacion,
        this.publicados,
        this.fechaActualizacion,
        this.id,
        this.urlLogo,
        this.nombre,
        this.nacionalidad,
    });

    factory Publisher.fromJson(Map<String, dynamic> json) => Publisher(
        fechaFundacion: json["fechaFundacion"] == null ? null : Fecha.fromJson(json["fechaFundacion"]),
        desarrollados: json["desarrollados"] == null ? [] : List<dynamic>.from(json["desarrollados"]!.map((x) => x)),
        fechaCreacion: json["fechaCreacion"] == null ? null : Fecha.fromJson(json["fechaCreacion"]),
        publicados: json["publicados"] == null ? [] : List<String>.from(json["publicados"]!.map((x) => x)),
        fechaActualizacion: json["fechaActualizacion"] == null ? null : Fecha.fromJson(json["fechaActualizacion"]),
        id: json["id"],
        urlLogo: json["urlLogo"],
        nombre: json["nombre"],
        nacionalidad: json["nacionalidad"],
    );

    Map<String, dynamic> toJson() => {
        "fechaFundacion": fechaFundacion?.toJson(),
        "desarrollados": desarrollados == null ? [] : List<dynamic>.from(desarrollados!.map((x) => x)),
        "fechaCreacion": fechaCreacion?.toJson(),
        "publicados": publicados == null ? [] : List<dynamic>.from(publicados!.map((x) => x)),
        "fechaActualizacion": fechaActualizacion?.toJson(),
        "id": id,
        "urlLogo": urlLogo,
        "nombre": nombre,
        "nacionalidad": nacionalidad,
    };
}