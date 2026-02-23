// To parse this JSON data, do
//
//     final ruta = rutaFromJson(jsonString);

import 'dart:convert';

List<Ruta> rutaFromJson(String str) => List<Ruta>.from(json.decode(str).map((x) => Ruta.fromJson(x)));

String rutaToJson(List<Ruta> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Ruta {
    bool active;
    String icon;
    String page;
    String? subtitle;
    String title;

    Ruta({
        required this.active,
        required this.icon,
        required this.page,
        this.subtitle,
        required this.title,
    });

    factory Ruta.fromJson(Map<String, dynamic> json) => Ruta(
        active: json["active"],
        icon: json["icon"],
        page: json["page"],
        subtitle: json["subtitle"],
        title: json["title"],
    );

    Map<String, dynamic> toJson() => {
        "active": active,
        "icon": icon,
        "page": page,
        "subtitle": subtitle,
        "title": title,
    };
}
