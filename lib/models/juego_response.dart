// To parse this JSON data, do
//
//     final juegoResponse = juegoResponseFromJson(jsonString);

import 'dart:convert';

import 'package:escritorio_gameboxd/models/juego_model.dart';


JuegoResponse juegoResponseFromJson(String str) => JuegoResponse.fromJson(json.decode(str));

String juegoResponseToJson(JuegoResponse data) => json.encode(data.toJson());

class JuegoResponse {
    int? total;
    List<Juego>? data;
    int? limit;
    int? page;
    String? status;

    JuegoResponse({
        this.total,
        this.data,
        this.limit,
        this.page,
        this.status,
    });

    factory JuegoResponse.fromJson(Map<String, dynamic> json) => JuegoResponse(
        total: json["total"],
        data: json["data"] == null ? [] : List<Juego>.from(json["data"]!.map((x) => Juego.fromJson(x))),
        limit: json["limit"],
        page: json["page"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "total": total,
        "data": data == null ? [] : List<Juego>.from(data!.map((x) => x.toJson())),
        "limit": limit,
        "page": page,
        "status": status,
    };
}




