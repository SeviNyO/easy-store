class ProductDto {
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

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    // CAMPOS (casos 9-10): adapta cada clave y extrae .name de objetos si hace falta.
    return ProductDto(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'],
      brand: json['brand'] as String?,
      thumbnail: json['thumbnail'],
    );
  }
}
