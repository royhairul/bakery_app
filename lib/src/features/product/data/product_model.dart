class ProductModel {
  final String id;
  final String name;
  final double price;
  final String? imageUrl;
  final bool isNew;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
    this.isNew = false,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id']?.toString() ?? '',
      name: map['name'] ?? 'Produk',
      price: (map['price'] is int)
          ? (map['price'] as int).toDouble()
          : (map['price'] ?? 0.0),
      imageUrl: map['image_url'],
      isNew: map['is_new'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image_url': imageUrl,
      'is_new': isNew,
    };
  }
}
