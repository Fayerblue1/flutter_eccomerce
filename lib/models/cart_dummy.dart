import 'cart_model.dart';
import 'data_dummy.dart';
final List<CartItem> dummyCartItems = [
  CartItem(
    product: dummyProduct[0],
    storeName: 'JBL Official Store',
    variant: 'Hitam',
  ),
  CartItem(
    product: dummyProduct[1],
    storeName: 'Distro Bandung Keren',
    variant: 'Putih, L',
    quantity: 2,
  ),
  CartItem(
    product: dummyProduct[2],
    storeName: 'Distro Bandung Keren',
    variant: 'Navy, 32',
    isSelected: false,
  ),
  CartItem(
    product: dummyProduct[3],
    storeName: 'Kopi Gayo Nusantara',
    variant: 'Biji Utuh',
    quantity: 2,
  ),
  CartItem(
    product: dummyProduct[4],
    storeName: 'Beauty Glow Store',
    isSelected: false,
  ),
];