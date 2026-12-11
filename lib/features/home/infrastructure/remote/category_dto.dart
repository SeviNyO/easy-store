class CategoryDto {
  final String slug;
  final String name;

  const new({required this.slug, required this.name});

  factory CategoryDto.fromJson(Map<String, dynamic> json) {
    return CategoryDto(slug: json['slug'], name: json['name']);
  }
}
