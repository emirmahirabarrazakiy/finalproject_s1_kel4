import 'package:flutter/material.dart';

// Model untuk barang bawaan (packing list)
class PackingItem {
  final String id;
  final String name;
  final String category;
  final int quantity;
  final bool isChecked;
  final String? notes;

  PackingItem({
    required this.id,
    required this.name,
    required this.category,
    this.quantity = 1,
    this.isChecked = false,
    this.notes,
  });

  // Copy with untuk immutable update
  PackingItem copyWith({
    String? id,
    String? name,
    String? category,
    int? quantity,
    bool? isChecked,
    String? notes,
  }) {
    return PackingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      isChecked: isChecked ?? this.isChecked,
      notes: notes ?? this.notes,
    );
  }

  factory PackingItem.fromJson(Map<String, dynamic> json) {
    return PackingItem(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      quantity: json['quantity'] as int? ?? 1,
      isChecked: json['isChecked'] as bool? ?? false,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'quantity': quantity,
      'isChecked': isChecked,
      'notes': notes,
    };
  }
}

// Kategori packing list
class PackingCategory {
  static const List<String> categories = [
    'Pakaian',
    'Perlengkapan Mandi',
    'Elektronik',
    'Dokumen & Uang',
    'Obat & Kesehatan',
    'Makanan & Minuman',
    'Aksesoris',
    'Lainnya',
  ];

  static IconData getIcon(String category) {
    switch (category) {
      case 'Pakaian':
        return Icons.checkroom_outlined;
      case 'Perlengkapan Mandi':
        return Icons.bathtub_outlined;
      case 'Elektronik':
        return Icons.devices_outlined;
      case 'Dokumen & Uang':
        return Icons.credit_card_outlined;
      case 'Obat & Kesehatan':
        return Icons.medical_services_outlined;
      case 'Makanan & Minuman':
        return Icons.fastfood_outlined;
      case 'Aksesoris':
        return Icons.watch_outlined;
      default:
        return Icons.inventory_2_outlined;
    }
  }

  static Color getColor(String category) {
    switch (category) {
      case 'Pakaian':
        return Colors.blue;
      case 'Perlengkapan Mandi':
        return Colors.cyan;
      case 'Elektronik':
        return Colors.orange;
      case 'Dokumen & Uang':
        return Colors.green;
      case 'Obat & Kesehatan':
        return Colors.red;
      case 'Makanan & Minuman':
        return Colors.amber;
      case 'Aksesoris':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}