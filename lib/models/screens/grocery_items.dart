import 'package:flutter/material.dart';

enum Importance { low, medium, high }

class GroceryItems {
  final String? name;
  final String? id;
  final Importance? importance;
  final Color? color;
  final int? quantity;
  final DateTime? date;
  final bool? IsComplete;

  GroceryItems({
    required this.name,
    required this.id,
    required this.importance,
    required this.color,
    required this.quantity,
    required this.date,
    required this.IsComplete,
  });
  GroceryItems copyWith({
    String? name,
    String? id,
    Importance? importance,
    Color? color,
    int? quantity,
    DateTime? date,
    bool? IsComplete,
  }) {
    return GroceryItems(
      name: name ?? this.name,
      id: id ?? this.id,
      importance: importance ?? this.importance,
      color: color ?? this.color,
      quantity: quantity ?? this.quantity,
      date: date ?? this.date,
      IsComplete: IsComplete ?? this.IsComplete,
    );
  }
}
