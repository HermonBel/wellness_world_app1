// lib/models/product_model.dart
class Product {
  final String id;
  final String name;
  final String? description;
  final String? price;
  final String trackingLink;
  final String asin;
  final String imageUrl;
  final String subcategoryId;
  final DateTime createdAt;
  final bool isTrending;
  final String slug;
  final String? wellnessCategory; // New field for wellness categories
  final String? benefits; // New field for product benefits
  final String? usage; // New field for how to use

  Product({
    required this.id,
    required this.name,
    this.description,
    this.price,
    required this.trackingLink,
    required this.asin,
    required this.imageUrl,
    required this.subcategoryId,
    required this.createdAt,
    required this.isTrending,
    required this.slug,
    this.wellnessCategory,
    this.benefits,
    this.usage,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unnamed Product',
      description: json['description']?.toString(),
      price: json['price']?.toString(),
      trackingLink: json['tracking_link']?.toString() ?? '',
      asin: json['asin']?.toString() ?? '',
      imageUrl: json['image_url']?.toString() ?? '',
      subcategoryId: json['subcategory_id']?.toString() ?? '',
      createdAt: DateTime.parse(
          json['created_at'] ?? DateTime.now().toIso8601String()),
      isTrending: json['is_trending'] == '1',
      slug: json['slug']?.toString() ?? '',
      wellnessCategory: json['wellness_category']?.toString(),
      benefits: json['benefits']?.toString(),
      usage: json['usage']?.toString(),
    );
  }

  String get formattedPrice {
    if (price == null || price!.isEmpty) return 'Price unavailable';
    if (price!.startsWith('\$')) return price!;
    if (price == '0.00' || price == '0') return 'Check Price';
    return '\$$price';
  }
}
