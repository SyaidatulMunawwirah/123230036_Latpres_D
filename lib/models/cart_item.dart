import 'product.dart';

class CartItem {
  const CartItem({
    required this.id,
    required this.username,
    required this.productId,
    required this.title,
    required this.category,
    required this.brand,
    required this.thumbnail,
    required this.price,
    required this.quantity,
    required this.stock,
  });

  final String id;
  final String username;
  final int productId;
  final String title;
  final String category;
  final String brand;
  final String thumbnail;
  final double price;
  final int quantity;
  final int stock;

  double get subtotal => price * quantity;

  factory CartItem.fromProduct({
    required Product product,
    required String username,
    required int quantity,
  }) {
    return CartItem(
      id: '$username-${product.id}',
      username: username,
      productId: product.id,
      title: product.title,
      category: product.category,
      brand: product.brand,
      thumbnail: product.thumbnail,
      price: product.price,
      quantity: quantity,
      stock: product.stock,
    );
  }

  factory CartItem.fromMap(Object? rawValue) {
    final map = Map<String, dynamic>.from(rawValue as Map? ?? {});
    return CartItem(
      id: map['id']?.toString() ?? '',
      username: map['username']?.toString() ?? '',
      productId: _asInt(map['productId']),
      title: map['title']?.toString() ?? '-',
      category: map['category']?.toString() ?? '-',
      brand: map['brand']?.toString() ?? '-',
      thumbnail: map['thumbnail']?.toString() ?? '',
      price: _asDouble(map['price']),
      quantity: _asInt(map['quantity']),
      stock: _asInt(map['stock']),
    );
  }

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      username: username,
      productId: productId,
      title: title,
      category: category,
      brand: brand,
      thumbnail: thumbnail,
      price: price,
      quantity: quantity ?? this.quantity,
      stock: stock,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'productId': productId,
      'title': title,
      'category': category,
      'brand': brand,
      'thumbnail': thumbnail,
      'price': price,
      'quantity': quantity,
      'stock': stock,
    };
  }
}

double _asDouble(Object? value) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? 0;
}

int _asInt(Object? value) {
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? 0;
}
