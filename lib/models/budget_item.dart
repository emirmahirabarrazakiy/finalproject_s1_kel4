import 'package:flutter/material.dart';

// Model untuk item anggaran perjalanan
class BudgetItem {
  final String id;
  final String name;
  final BudgetCategory category;
  final double amount;
  final String? notes;
  final DateTime date;

  BudgetItem({
    required this.id,
    required this.name,
    required this.category,
    required this.amount,
    this.notes,
    required this.date,
  });

  BudgetItem copyWith({
    String? id,
    String? name,
    BudgetCategory? category,
    double? amount,
    String? notes,
    DateTime? date,
  }) {
    return BudgetItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      notes: notes ?? this.notes,
      date: date ?? this.date,
    );
  }

  factory BudgetItem.fromJson(Map<String, dynamic> json) {
    return BudgetItem(
      id: json['id'] as String,
      name: json['name'] as String,
      category: BudgetCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => BudgetCategory.other,
      ),
      amount: (json['amount'] as num).toDouble(),
      notes: json['notes'] as String?,
      date: DateTime.parse(json['date'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category.name,
      'amount': amount,
      'notes': notes,
      'date': date.toIso8601String(),
    };
  }
}

// Enum untuk kategori anggaran
enum BudgetCategory {
  transport,
  accommodation,
  food,
  activity,
  shopping,
  other,
}

// Extension untuk BudgetCategory
extension BudgetCategoryExtension on BudgetCategory {
  String get label {
    switch (this) {
      case BudgetCategory.transport:
        return 'Transport';
      case BudgetCategory.accommodation:
        return 'Penginapan';
      case BudgetCategory.food:
        return 'Makanan';
      case BudgetCategory.activity:
        return 'Aktivitas';
      case BudgetCategory.shopping:
        return 'Belanja';
      case BudgetCategory.other:
        return 'Lainnya';
    }
  }

  IconData get icon {
    switch (this) {
      case BudgetCategory.transport:
        return Icons.directions_car_outlined;
      case BudgetCategory.accommodation:
        return Icons.hotel_outlined;
      case BudgetCategory.food:
        return Icons.restaurant_outlined;
      case BudgetCategory.activity:
        return Icons.local_activity_outlined;
      case BudgetCategory.shopping:
        return Icons.shopping_bag_outlined;
      case BudgetCategory.other:
        return Icons.more_horiz_outlined;
    }
  }

  Color get color {
    switch (this) {
      case BudgetCategory.transport:
        return Colors.blue;
      case BudgetCategory.accommodation:
        return Colors.purple;
      case BudgetCategory.food:
        return Colors.green;
      case BudgetCategory.activity:
        return Colors.orange;
      case BudgetCategory.shopping:
        return Colors.pink;
      case BudgetCategory.other:
        return Colors.grey;
    }
  }
}