
import 'package:flutter_eccomerce/models/cart_dummy.dart';
import 'package:flutter_eccomerce/models/cart_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartNotifier extends Notifier<List<CartItem>> {
  //Nilai Awal state saat Prvider pertama kali dibaca
  @override
  List<CartItem> build() => dummyCartItems;

  //Tambah +
  void increntment(String id) {
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(quantity: item.quantity + 1) else item,
    ];
  }
  //Centan / Hapus centang barang
  void toggleSelected(String id) {
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(isSelected: !item.isSelected) else item,
    ];
  }

  void toggleSelecAll(){
    final isAllSelected = state.every((item) => item.isSelected);
    state = [
      for( final item in state) item.copyWith(isSelected: !isAllSelected),
      
    ];
  }

  void toggleSelectStore(String storeName){
    final storeItem = state.where((item) => item.storeName == storeName);
    final isAllSelected = storeItem.every((item) => item.isSelected);
    state = [
      for( final item in state)
        if(item.storeName == storeName)
          item.copyWith(isSelected: !isAllSelected)
        else
          item,
    ];
  }

  //Kurangi jumlah barang minimal 1
  void decrement(String id) {
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(quantity: item.quantity > 1 ? item.quantity - 1 : 1) else item,
    ];
  }

  //Hapus barang dari cart
  void remove (String id) {
    state = state.where((item) => item.id != id).toList();
  }

  void removeSelected() {
    state = state.where((item) => !item.isSelected).toList();
  }
  

}

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
    CartNotifier.new,
  );

final cartCountProvider = Provider<int>((ref) {
  return ref.watch(cartProvider).length;
},);

final isSelectedAllCartItemProvider = Provider<bool>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.isNotEmpty && cart.every((item) => item.isSelected);
},);

final selectedCartItemsProvider = Provider<List<CartItem>>((ref) {
  return ref.watch(cartProvider).where((item) => item.isSelected).toList();
});

final cartTotalPriceProvider = Provider<double>((ref) {
  final selected = ref.watch(selectedCartItemsProvider);
  return selected.fold(0.0, (sum, item) => sum + item.subTotal);
},);

final cartTotalSavingProvider = Provider<double>((ref) {
  final selected = ref.watch(selectedCartItemsProvider);
  return selected.fold(0.0, (sum, item) => sum + item.savings);
},);

final cartTotalQuantityProvider = Provider<int>((ref) {
  final selected = ref.watch(selectedCartItemsProvider);
  return selected.fold(0, (sum, item) => sum + item.quantity);
},);



