// To parse this JSON data, do
//
//     final reviewResponse = reviewResponseFromJson(jsonString);

import 'dart:convert';

import 'package:escritorio_gameboxd/models/review_model.dart';


ReviewResponse reviewResponseFromJson(String str) => ReviewResponse.fromJson(json.decode(str));

String reviewResponseToJson(ReviewResponse data) => json.encode(data.toJson());

class ReviewResponse {
    int? totalResults;
    List<Review>? data;
    int? page;
    String? status;

    ReviewResponse({
        this.totalResults,
        this.data,
        this.page,
        this.status,
    });

    factory ReviewResponse.fromJson(Map<String, dynamic> json) => ReviewResponse(
        totalResults: json["totalResults"],
        data: json["data"] == null ? [] : List<Review>.from(json["data"]!.map((x) => Review.fromJson(x))),
        page: json["page"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "totalResults": totalResults,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "page": page,
        "status": status,
    };
}



