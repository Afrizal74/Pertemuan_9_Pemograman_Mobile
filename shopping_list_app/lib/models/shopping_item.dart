// lib/models/shopping_item.dart

class ShoppingItem {
  String id;
  String name;
  int quantity;
  String category;
  bool isPurchased;
  DateTime createdAt;

  ShoppingItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.category,
    this.isPurchased = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Konversi dari Map ke Object (untuk membaca dari SharedPreferences)
  factory ShoppingItem.fromMap(Map<String, dynamic> map) {
    return ShoppingItem(
      id: map['id'],
      name: map['name'],
      quantity: map['quantity'],
      category: map['category'],
      isPurchased: map['isPurchased'] ?? false,
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  // Konversi dari Object ke Map (untuk menyimpan ke SharedPreferences)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'category': category,
      'isPurchased': isPurchased,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Copy with method untuk update data
  ShoppingItem copyWith({
    String? id,
    String? name,
    int? quantity,
    String? category,
    bool? isPurchased,
    DateTime? createdAt,
  }) {
    return ShoppingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      category: category ?? this.category,
      isPurchased: isPurchased ?? this.isPurchased,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
