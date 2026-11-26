import 'package:flutter_eccomerce/models/product_model.dart';

class CartItem {
  final Product product;
  final String storeName;
  final String? variant;
  final int quantity;
  final bool isSelected;

  CartItem({
    required this.product,
    required this.storeName,
    this.variant,
    this.quantity = 1,
    this.isSelected = true,
  });

  // Penanda unik barang di keranjang
  // Produk yg sama tapi varian yang bda akan dianggap barang yang berbeda
  String get id => '${product.id}_${variant ?? '-'}';

  double get subTotal => product.price * quantity;

  double get savings => ((product.originalPrice ?? product.price) - product.price) * quantity;

  CartItem copyWith({int ? quantity, bool ? isSelected}) {
    return CartItem(
      product: product,
      storeName: storeName,
      quantity: quantity ?? this.quantity,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
