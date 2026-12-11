import 'package:easy_store/features/home/domain/product.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onDelete;

  const new({
    super.key,
    required this.product,
    this.isFavorite = false,
    this.onToggleFavorite,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.surfaceContainerLow,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              product.thumbnail,
              width: double.infinity,
              height: 148,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const SizedBox(height: 148, child: Icon(Icons.error_outline)),
            ),
            const SizedBox(height: 8),
            // TEXTOS TARJETA: cambia estos Text sin tocar favoritos ni navegación.
            Text(product.category, style: TextStyle(color: colors.primary)),
            Text(product.title, style: Theme.of(context).textTheme.titleMedium),
            Text('Rating: ${product.rating}   Stock: ${product.stock}'),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: TextStyle(color: colors.primary),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (onToggleFavorite != null)
                  IconButton(
                    tooltip: isFavorite
                        ? 'Remove from favorites'
                        : 'Add to favorites',
                    onPressed: onToggleFavorite,
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_outline,
                    ),
                  ),
                if (onDelete != null)
                  IconButton(
                    tooltip: 'Remove from favorites',
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
