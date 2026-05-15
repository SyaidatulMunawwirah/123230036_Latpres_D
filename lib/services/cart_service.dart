import 'package:hive/hive.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartService {
  static const boxName = 'cart_items_box';

  Box get _box => Hive.box(boxName);

  List<CartItem> getItemsByUsername(String username) {
    return _box.values
        .map(CartItem.fromMap)
        .where((item) => item.username == username)
        .toList()
      ..sort((left, right) => left.title.compareTo(right.title));
  }

  Future<void> addToCart({
    required Product product,
    required String username,
    required int quantity,
  }) async {
    final key = '$username-${product.id}';
    final existingRaw = _box.get(key);

    if (existingRaw == null) {
      final item = CartItem.fromProduct(
        product: product,
        username: username,
        quantity: quantity,
      );
      await _box.put(key, item.toMap());
      return;
    }

    final existing = CartItem.fromMap(existingRaw);
    final updatedQuantity = (existing.quantity + quantity).clamp(
      1,
      product.stock,
    );
    await _box.put(key, existing.copyWith(quantity: updatedQuantity).toMap());
  }

  Future<void> removeItem(String itemId) async {
    await _box.delete(itemId);
  }
}
