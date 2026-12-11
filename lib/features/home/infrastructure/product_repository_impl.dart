import 'package:easy_store/features/home/domain/category.dart';
import 'package:easy_store/features/home/domain/product.dart';
import 'package:easy_store/features/home/domain/product_repository.dart';
import 'package:easy_store/features/home/infrastructure/remote/category_dto.dart';
import 'package:easy_store/features/home/infrastructure/remote/product_api.dart';
import 'package:easy_store/features/home/infrastructure/remote/product_dto.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductApi api;

  const new({required this.api});

  @override
  Future<List<Product>> getProducts() async {
    final List<ProductDto> dtos = await api.getProducts();
    return dtos.map(_toProduct).toList();
  }

  @override
  Future<List<Category>> getCategories() async {
    final List<CategoryDto> dtos = await api.getCategories();
    return dtos.map((dto) => Category(slug: dto.slug, name: dto.name)).toList();
  }

  @override
  Future<List<Product>> getProductsByCategory(String category) async {
    final List<ProductDto> dtos = await api.getProductsByCategory(category);
    return dtos.map(_toProduct).toList();
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    if (query.trim().isEmpty) {
      return getProducts();
    }

    final List<ProductDto> dtos = await api.searchProducts(query.trim());
    return dtos.map(_toProduct).toList();
  }

  Product _toProduct(ProductDto dto) {
    return Product(
      id: dto.id,
      title: dto.title,
      description: dto.description,
      category: dto.category,
      price: dto.price,
      rating: dto.rating,
      stock: dto.stock,
      brand: dto.brand,
      thumbnail: dto.thumbnail,
    );
  }
}
