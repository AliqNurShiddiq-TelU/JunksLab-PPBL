class WasteItem {
  final int? id;
  final String category; // 'Sisa Makanan Matang' atau 'Potongan Sayur Mentah'
  final double weightKg;
  final String description;
  final String? imagePath;
  final DateTime createdAt;
  final bool isListed; // Apakah sudah di-listing untuk penjemputan

  WasteItem({
    this.id,
    required this.category,
    required this.weightKg,
    required this.description,
    this.imagePath,
    required this.createdAt,
    this.isListed = false,
  });

  // Convert to Map untuk SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'weight_kg': weightKg,
      'description': description,
      'image_path': imagePath,
      'created_at': createdAt.toIso8601String(),
      'is_listed': isListed ? 1 : 0,
    };
  }

  // Convert dari Map SQLite
  factory WasteItem.fromMap(Map<String, dynamic> map) {
    return WasteItem(
      id: map['id'] as int?,
      category: map['category'] as String,
      weightKg: map['weight_kg'] as double,
      description: map['description'] as String,
      imagePath: map['image_path'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      isListed: (map['is_listed'] as int) == 1,
    );
  }
}
