class ProductModel {
  final String id;
  final String name;
  final double price;
  final String image;
  final String description;
  final List<String> sizes;
  final bool isFeatured;
  final String category;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    required this.sizes,
    this.isFeatured = false,
    required this.category,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map, String id) {
    return ProductModel(
      id: id,
      name: map['name'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      image: map['image'] ?? '',
      description: map['description'] ?? '',
      sizes: List<String>.from(map['sizes'] ?? []),
      isFeatured: map['isFeatured'] ?? false,
      category: map['category'] ?? 'General',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'image': image,
      'description': description,
      'sizes': sizes,
      'isFeatured': isFeatured,
      'category': category,
    };
  }
}
