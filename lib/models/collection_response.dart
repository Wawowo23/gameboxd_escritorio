// To parse this JSON data, do
//
//     final coleccionResponse = coleccionResponseFromJson(jsonString);

import 'dart:convert';

import 'package:escritorio_gameboxd/models/collection_model.dart';


ColeccionResponse coleccionResponseFromJson(String str) => ColeccionResponse.fromJson(json.decode(str));

String coleccionResponseToJson(ColeccionResponse data) => json.encode(data.toJson());

class ColeccionResponse {
    int? totalResults;
    List<Collection>? colecciones;
    int? page;
    String? status;

    ColeccionResponse({
        this.totalResults,
        this.colecciones,
        this.page,
        this.status,
    });

    factory ColeccionResponse.fromJson(Map<String, dynamic> json) => ColeccionResponse(
        totalResults: json["totalResults"],
        colecciones: json["data"] == null ? [] : List<Collection>.from(json["data"]!.map((x) => Collection.fromJson(x))),
        page: json["page"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "totalResults": totalResults,
        "data": colecciones == null ? [] : List<dynamic>.from(colecciones!.map((x) => x.toJson())),
        "page": page,
        "status": status,
    };
}


