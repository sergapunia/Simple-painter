import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:painter_test_project/src/modules/painter/domain/models/driwing_point.dart';

// Модель объекта галереи с метаданными , изображением в виде чанков с байтами и точками с координатами нарисованными на холсте.

class GaleryItemModel {
  final String id;
  final List<DriwingPoint> points;
  final List<String>? image;
  final Size? originalSize;
  final String userId;
  final int createdAt;
  final int updatedAt;

  GaleryItemModel({
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
    required this.id,
    required this.points,
    this.image,
    required this.originalSize,
  });

  GaleryItemModel copyWith({
    String? id,
    List<DriwingPoint>? points,
    List<String>? image,
    Size? originalSize,
    int? createdAt,
    int? updatedAt,
    String? userId,
  }) {
    return GaleryItemModel(
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      points: points ?? this.points,
      image: image ?? this.image,
      originalSize: originalSize ?? this.originalSize,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      "userId": userId,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      'points': points.map((x) => x.toMap()).toList(),
      'image': image,
      'originalSize': originalSize != null
          ? {'width': originalSize!.width, 'height': originalSize!.height}
          : null,
    };
  }

  factory GaleryItemModel.fromMap(Map<String, dynamic> map) {
    int currentTime = DateTime.now().millisecondsSinceEpoch;
    return GaleryItemModel(
      updatedAt: map["updatedAt"] ?? currentTime,
      createdAt: map["createdAt"] ?? currentTime,
      userId: map["userId"] ?? "",
      id: map['id'] ?? "",
      points: List<Map<String, dynamic>>.from(
        map["points"] ?? [],
      ).map((e) => DriwingPoint.fromMap(e)).toList(),
      image: map['image'] != null ? List<String>.from(map["image"]) : null,
      originalSize: map["originalSize"] != null
          ? Size(
              (map['originalSize']['width'] as num).toDouble(),
              (map['originalSize']['height'] as num).toDouble(),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory GaleryItemModel.fromJson(String source) =>
      GaleryItemModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'GaleryItemModel(id: $id, points: $points, image: $image, originalSize: $originalSize)';

  @override
  bool operator ==(covariant GaleryItemModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        listEquals(other.points, points) &&
        other.image == image &&
        other.originalSize == originalSize;
  }

  @override
  int get hashCode =>
      id.hashCode ^ points.hashCode ^ image.hashCode ^ originalSize.hashCode;
}
