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
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.height * 0.40,
            pinned: true,
            actions: [
              ListenableBuilder(
                listenable: viewModel,
                builder: (context, child) => IconButton(
                  tooltip: 'Favorite',
                  onPressed: () => viewModel.toggleFavoriteProduct(product),
                  icon: Icon(
                    viewModel.isFavorite(product.id)
                        ? Icons.favorite
                        : Icons.favorite_outline,
                  ),
                ),
              ),
            ],
            // IMAGEN DETALLE: cambia product.thumbnail si tu modelo usa otra URL.
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: product.id,
                child: Image.network(
                  product.thumbnail,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.error_outline, size: 64),
                ),
              ),
            ),
          ),
        ],
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TEXTOS DETALLE: añade o quita Text(product.campo) aquí.
              Text(
                product.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text('Category: ${product.category}'),
              Text(
                'Price: \$${product.price.toStringAsFixed(2)}',
                style: TextStyle(color: colors.primary),
              ),
              Text('Rating: ${product.rating}'),
              Text('Stock: ${product.stock}'),
              Text('Brand: ${product.brand ?? 'No brand'}'),
              const SizedBox(height: 16),
              Text(product.description),
              // CARRITO (caso 5): quita el botón si tu app no vende productos.
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () async {
                  await cartViewModel.addProduct(product);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to cart')),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Add to cart'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
