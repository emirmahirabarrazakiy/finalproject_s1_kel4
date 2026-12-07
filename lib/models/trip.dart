import 'package:flutter/material.dart';
import 'budget_item.dart';

// Model untuk item itinerary perjalanan
class TripItem {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String time; // format "08:00"
  final String location;
  final String? destinationId; // referensi ke Destination
  final TripItemType type;

  TripItem({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.location,
    this.destinationId,
    required this.type,
  });

  // Factory constructor untuk membuat dari JSON
  factory TripItem.fromJson(Map<String, dynamic> json) {
    return TripItem(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      date: DateTime.parse(json['date'] as String),
      time: json['time'] as String,
      location: json['location'] as String,
      destinationId: json['destinationId'] as String?,
      type: TripItemType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => TripItemType.activity,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'time': time,
      'location': location,
      'destinationId': destinationId,
      'type': type.name,
    };
  }
}

// Enum untuk tipe aktivitas perjalanan
enum TripItemType {
  activity,
  transport,
  meal,
  accommodation,
  rest,
}

// Extension untuk mendapatkan icon dan warna berdasarkan type
extension TripItemTypeExtension on TripItemType {
  IconData get icon {
    switch (this) {
      case TripItemType.activity:
        return Icons.place_outlined;
      case TripItemType.transport:
        return Icons.directions_bus_outlined;
      case TripItemType.meal:
        return Icons.restaurant_outlined;
      case TripItemType.accommodation:
        return Icons.hotel_outlined;
      case TripItemType.rest:
        return Icons.bed_outlined;
    }
  }

  Color get color {
    switch (this) {
      case TripItemType.activity:
        return Colors.blue;
      case TripItemType.transport:
        return Colors.orange;
      case TripItemType.meal:
        return Colors.green;
      case TripItemType.accommodation:
        return Colors.purple;
      case TripItemType.rest:
        return Colors.grey;
    }
  }

  String get label {
    switch (this) {
      case TripItemType.activity:
        return 'Aktivitas';
      case TripItemType.transport:
        return 'Transport';
      case TripItemType.meal:
        return 'Makan';
      case TripItemType.accommodation:
        return 'Penginapan';
      case TripItemType.rest:
        return 'Istirahat';
    }
  }
}

// Model untuk perjalanan (Trip)
class Trip {
  final String id;
  final String title;
  final String destination;
  final DateTime startDate;
  final DateTime endDate;
  final List<TripItem> items;
  final List<BudgetItem> budgetItems;

  Trip({
    required this.id,
    required this.title,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.items,
    required this.budgetItems,
  });

  // Total hari perjalanan
  int get totalDays => endDate.difference(startDate).inDays + 1;

  // Total budget
  double get totalBudget => budgetItems.fold(0, (sum, item) => sum + item.amount);

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'] as String,
      title: json['title'] as String,
      destination: json['destination'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      items: (json['items'] as List)
          .map((e) => TripItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      budgetItems: (json['budgetItems'] as List)
          .map((e) => BudgetItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'destination': destination,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'items': items.map((e) => e.toJson()).toList(),
      'budgetItems': budgetItems.map((e) => e.toJson()).toList(),
    };
  }
}