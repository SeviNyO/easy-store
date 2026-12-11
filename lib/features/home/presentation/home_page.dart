import 'package:easy_store/features/cart/presentation/cart_view_model.dart';
import 'package:easy_store/features/home/domain/product.dart';
import 'package:easy_store/features/home/presentation/home_view_model.dart';
import 'package:easy_store/features/home/presentation/product_card.dart';
import 'package:easy_store/features/home/presentation/product_detail_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final HomeViewModel viewModel;
  final CartViewModel cartViewModel;

  const new({super.key, required this.viewModel, required this.cartViewModel});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, child) {
        return Column(
          children: [
            // BUSCADOR (caso 7): quita este Padding y sigue la guía para limpiar referencias.
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hint: Text('Search products'),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                      ),
                      onSubmitted: (value) => widget.viewModel.search(value),
                    ),
                  ),
                  SizedBox(width: 10),
                  FilledButton(
                    onPressed: () =>
                        widget.viewModel.search(searchController.text),
                    child: Text('Search'),
                  ),
                ],
              ),
            ),
            // CATEGORÍAS (caso 8): quita este Padding y sigue la guía.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              child: DropdownButton<String>(
                value: widget.viewModel.selectedCategory ?? '',
                isExpanded: true,
                items: [
                  DropdownMenuItem(value: '', child: Text('All categories')),
                  ...widget.viewModel.categories.map(
                    (category) => DropdownMenuItem(
                      value: category.slug,
                      child: Text(category.name),
                    ),
                  ),
                ],
                onChanged: (value) {
                  searchController.clear();
                  widget.viewModel.filterByCategory(
                    value == null || value.isEmpty ? null : value,
                  );
                },
              ),
            ),
            Expanded(
              child: widget.viewModel.isLoading
                  ? Center(child: CircularProgressIndicator())
                  : widget.viewModel.errorMessage != null
                  ? Center(child: Text(widget.viewModel.errorMessage!))
                  : widget.viewModel.products.isEmpty
                  ? Center(child: Text('No products found'))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 12),
                      itemCount: widget.viewModel.products.length,
                      itemBuilder: (context, index) {
                        final Product product =
                            widget.viewModel.products[index];
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                product: product,
                                viewModel: widget.viewModel,
                                cartViewModel: widget.cartViewModel,
                              ),
                            ),
                          ),
                          child: ProductCard(
                            product: product,
                            isFavorite: widget.viewModel.isFavorite(product.id),
                            onToggleFavorite: () =>
                                widget.viewModel.toggleFavoriteProduct(product),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
