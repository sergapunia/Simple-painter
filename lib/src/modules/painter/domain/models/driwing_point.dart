import 'package:flutter/material.dart';
import 'dart:convert';

// Модель объекта точки с её координатами,толщиной и цветом.

class DriwingPoint {
  final Offset? point;
  final Color color;
  final double strokeWidth;

  DriwingPoint({
    this.point,
    required this.color,
    required this.strokeWidth,
  });

  DriwingPoint copyWith({
    Offset? point,
    Color? color,
    double? strokeWidth,
  }) {
    return DriwingPoint(
      point: point ?? this.point,
      color: color ?? this.color,
      strokeWidth: strokeWidth ?? this.strokeWidth,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'point': point?.toMap(),
      'color': color.toARGB32(), 
      'strokeWidth': strokeWidth,
    };
  }

  factory DriwingPoint.fromMap(Map<String, dynamic> map) {
    return DriwingPoint(
      point: map['point'] != null
          ? OffsetExtension.fromMap(map['point'] as Map<String, dynamic>)
          : null,
      color: Color(map['color'] as int),
      strokeWidth: map['strokeWidth'] as double,
    );
  }

  String toJson() => json.encode(toMap());

  factory DriwingPoint.fromJson(String source) =>
      DriwingPoint.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'DriwingPoint(point: $point, color: $color, strokeWidth: $strokeWidth)';

  @override
  bool operator ==(covariant DriwingPoint other) {
    if (identical(this, other)) return true;

    return other.point == point &&
        other.color == color &&
        other.strokeWidth == strokeWidth;
  }

  @override
  int get hashCode => point.hashCode ^ color.hashCode ^ strokeWidth.hashCode;
}

extension OffsetExtension on Offset {
  Map<String, dynamic> toMap() {
    return {
      'dx': dx,
      'dy': dy,
    };
  }

  static Offset fromMap(Map<String, dynamic> map) {
    return Offset(
      map['dx'] as double,
      map['dy'] as double,
    );
  }
}
