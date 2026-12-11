class FavoriteProductEntity {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double rating;
  final int stock;
  final String? brand;
  final String thumbnail;

  const new({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.thumbnail,
  });

  factory FavoriteProductEntity.fromMap(Map<String, dynamic> map) {
    return FavoriteProductEntity(
      id: map['id'],
      title: map['title'] as String? ?? '',
      description: map['description'] as String? ?? '',
      category: map['category'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      stock: map['stock'] as int? ?? 0,
      brand: map['brand'] as String?,
      thumbnail: map['thumbnail'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'price': price,
      'rating': rating,
      'stock': stock,
      'brand': brand,
      'thumbnail': thumbnail,
    };
  }
}
