// Model untuk data destinasi wisata
class Destination {
  final String id;
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final List<String> tags; // contoh: ['Pantai', 'Sejarah', 'Kuliner']
  final double price; // estimasi biaya masuk
  final String openHours; // jam buka
  final double latitude;
  final double longitude;

  Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.tags,
    required this.price,
    required this.openHours,
    required this.latitude,
    required this.longitude,
  });

  // Factory constructor untuk membuat dari JSON (jika nanti pakai API)
  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      tags: List<String>.from(json['tags'] as List),
      price: (json['price'] as num).toDouble(),
      openHours: json['openHours'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  // Method untuk convert ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'tags': tags,
      'price': price,
      'openHours': openHours,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}