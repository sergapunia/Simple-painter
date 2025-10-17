import 'dart:io';

import 'package:flutter/material.dart';
import 'package:painter_test_project/src/modules/painter/domain/models/driwing_point.dart';

// модель состояния пэинтера.
// Храним точки на экране, выбранный цвет, изображение на бэкграунде, режим стриание/рисование и id редактироваемого объекта если он есть

class Painter {
  final List<DriwingPoint> points;
  final Color drawingColor;
  final double strokeWidth;
  final File? image;
  final bool isCleaner;
  final String? editingItemId;

  Painter({
    required this.points,
    required this.drawingColor,
    required this.strokeWidth,
    required this.image,
    required this.isCleaner,
    required this.editingItemId,
  });

  factory Painter.defaultConfig() {
    return Painter(
      editingItemId: null,
      points: [],
      drawingColor: Colors.black,
      strokeWidth: 5,
      image: null,
      isCleaner: false,
    );
  }

  Painter copyWith({
    List<DriwingPoint>? points,
    Color? drawingColor,
    double? strokeWidth,
    File? image,
    bool? isCleaner,
    String? editingItemId,
  }) {
    return Painter(
      editingItemId: editingItemId ?? this.editingItemId,
      image: image ?? this.image,
      points: points ?? this.points,
      drawingColor: drawingColor ?? this.drawingColor,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      isCleaner: isCleaner ?? this.isCleaner,
    );
  }
}
