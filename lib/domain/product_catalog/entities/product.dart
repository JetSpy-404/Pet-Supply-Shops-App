// Entity: Product
// Represents a product in the catalog. Extends Equatable for value equality.
// Fields include id, name, description, price, images, category, brand,
// petType (dog, cat, etc.), size, and stockCount.
// This is a plain domain model used across repository and usecases.
//
// Note: adjust imports if your package name differs. The file intentionally
// uses only `equatable` from pub.dev which is already in `pubspec.yaml`.
import 'package:equatable/equatable.dart';

class Product extends Equatable {
  // Unique identifier for the product
  final String id;

  // Human-readable name
  final String name;

  // Longer description of the product
  final String? description;

  // Price in the smallest currency unit or as double depending on app convention
  final double price;

  // Optional list of image URLs or asset paths
  final List<String> images;

  // Category (food, treats, grooming, medicine, accessories)
  final String category;

  // Brand name
  final String? brand;

  // Intended pet type (dog, cat, bird, etc.)
  final String? petType;

  // Size variant (small, medium, large) or product size string
  final String? size;

  // Current stock count (>=0)
  final int stockCount;

  // Helper to mark availability quickly
  bool get isAvailable => stockCount > 0;

  const Product({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    this.images = const [],
    required this.category,
    this.brand,
    this.petType,
    this.size,
    this.stockCount = 0,
  });

  // Optionally add fromJson/toJson helpers if needed by data layer
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'price': price,
        'images': images,
        'category': category,
        'brand': brand,
        'petType': petType,
        'size': size,
        'stockCount': stockCount,
      };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as String,
        name: json['name'] as String,
        description: json['description'] as String?,
        price: (json['price'] as num).toDouble(),
        images: (json['images'] as List?)?.cast<String>() ?? [],
        category: json['category'] as String,
        brand: json['brand'] as String?,
        petType: json['petType'] as String?,
        size: json['size'] as String?,
        stockCount: (json['stockCount'] as int?) ?? 0,
      );

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        price,
        images,
        category,
        brand,
        petType,
        size,
        stockCount
      ];
}
