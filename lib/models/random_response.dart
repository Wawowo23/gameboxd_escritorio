// To parse this JSON data, do
//
//     final randomResponse = randomResponseFromJson(jsonString);

import 'dart:convert';

import 'package:escritorio_gameboxd/models/juego_model.dart';


RandomResponse randomResponseFromJson(String str) => RandomResponse.fromJson(json.decode(str));

String randomResponseToJson(RandomResponse data) => json.encode(data.toJson());

class RandomResponse {
    Juego? juego;
    String? status;

    RandomResponse({
        this.juego,
        this.status,
    });

    factory RandomResponse.fromJson(Map<String, dynamic> json) => RandomResponse(
        juego: json["data"] == null ? null : Juego.fromJson(json["data"]),
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "data": juego?.toJson(),
        "status": status,
    };
}

