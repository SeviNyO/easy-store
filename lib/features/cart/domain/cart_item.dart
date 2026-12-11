class CartItem {
  final int productId;
  final String title;
  final double price;
  final String thumbnail;
  final int quantity;

  const new({
    required this.productId,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.quantity,
  });

  double get total => price * quantity;
}
