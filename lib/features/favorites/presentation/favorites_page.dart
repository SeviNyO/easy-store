import 'package:easy_store/features/cart/presentation/cart_view_model.dart';
import 'package:easy_store/features/home/domain/product.dart';
import 'package:easy_store/features/home/presentation/home_view_model.dart';
import 'package:easy_store/features/home/presentation/product_card.dart';
import 'package:easy_store/features/home/presentation/product_detail_page.dart';
import 'package:flutter/material.dart';

class FavoritesPage extends StatelessWidget {
  final HomeViewModel viewModel;
  final CartViewModel cartViewModel;

  const new({super.key, required this.viewModel, required this.cartViewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (viewModel.errorMessage != null) {
          return Center(child: Text(viewModel.errorMessage!));
        }

        if (viewModel.favorites.isEmpty) {
          return Center(child: Text('No favorites yet'));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 12),
                itemCount: viewModel.favorites.length,
                itemBuilder: (context, index) {
                  final Product product = viewModel.favorites[index];

                  // DESLIZAR (caso 6): quita Dismissible, conserva GestureDetector.
                  return Dismissible(
                    key: ValueKey(product.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: Theme.of(context).colorScheme.error,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      child: Icon(
                        Icons.delete,
                        color: Theme.of(context).colorScheme.onError,
                      ),
                    ),
                    onDismissed: (direction) {
                      viewModel.removeFavoriteProduct(product.id);
                    },
                    child: GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            product: product,
                            viewModel: viewModel,
                            cartViewModel: cartViewModel,
                          ),
                        ),
                      ),
                      child: ProductCard(
                        product: product,
                        onDelete: () =>
                            viewModel.removeFavoriteProduct(product.id),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text('Total favorites: ${viewModel.favorites.length}'),
            ),
          ],
        );
      },
    );
  }
}
