import 'package:easy_store/features/cart/presentation/cart_view_model.dart';
import 'package:easy_store/features/home/domain/product.dart';
import 'package:easy_store/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  final HomeViewModel viewModel;
  final CartViewModel cartViewModel;

  const new({
    super.key,
    required this.product,
    required this.viewModel,
    required this.cartViewModel,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        return Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                expandedHeight: MediaQuery.of(context).size.height * 0.40,
                pinned: true,
                actions: [
                  IconButton(
                    onPressed: () => viewModel.toggleFavoriteProduct(product),
                    icon: Icon(
                      viewModel.isFavorite(product.id)
                          ? Icons.favorite
                          : Icons.favorite_outline,
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: product.id,
                    child: Image.network(
                      product.thumbnail,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.error, size: 64),
                    ),
                  ),
                ),
              ),
            ],
            body: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  product.title,
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(product.category),
                SizedBox(height: 10),
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      size: 18,
                      color: Theme.of(context).colorScheme.tertiary,
                    ),
                    Text(product.rating.toStringAsFixed(1)),
                    SizedBox(width: 16),
                    Text('Stock: ${product.stock}'),
                  ],
                ),
                SizedBox(height: 18),
                Text(product.description),
                SizedBox(height: 18),
                Text('Brand: ${product.brand ?? 'No brand'}'),
                SizedBox(height: 26),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    onPressed: () async {
                      await cartViewModel.addProduct(product);

                      if (!context.mounted) {
                        return;
                      }

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('Added to cart')));
                    },
                    icon: Icon(Icons.add_shopping_cart),
                    label: Text('Add to cart'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
