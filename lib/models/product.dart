class Product {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    required this.brand,
    required this.sku,
    required this.weight,
    required this.dimensions,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required this.returnPolicy,
    required this.minimumOrderQuantity,
    required this.images,
    required this.thumbnail,
  });

  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final List<String> tags;
  final String brand;
  final String sku;
  final int weight;
  final ProductDimensions dimensions;
  final String warrantyInformation;
  final String shippingInformation;
  final String availabilityStatus;
  final String returnPolicy;
  final int minimumOrderQuantity;
  final List<String> images;
  final String thumbnail;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: _asInt(json['id']),
      title: json['title']?.toString() ?? '-',
      description: json['description']?.toString() ?? '-',
      category: json['category']?.toString() ?? '-',
      price: _asDouble(json['price']),
      discountPercentage: _asDouble(json['discountPercentage']),
      rating: _asDouble(json['rating']),
      stock: _asInt(json['stock']),
      tags: _asStringList(json['tags']),
      brand: json['brand']?.toString() ?? '-',
      sku: json['sku']?.toString() ?? '-',
      weight: _asInt(json['weight']),
      dimensions: ProductDimensions.fromJson(
        Map<String, dynamic>.from(json['dimensions'] as Map? ?? {}),
      ),
      warrantyInformation: json['warrantyInformation']?.toString() ?? '-',
      shippingInformation: json['shippingInformation']?.toString() ?? '-',
      availabilityStatus: json['availabilityStatus']?.toString() ?? '-',
      returnPolicy: json['returnPolicy']?.toString() ?? '-',
      minimumOrderQuantity: _asInt(json['minimumOrderQuantity']),
      images: _asStringList(json['images']),
      thumbnail: json['thumbnail']?.toString() ?? '',
    );
  }
}

class ProductDimensions {
  const ProductDimensions({
    required this.width,
    required this.height,
    required this.depth,
  });

  final double width;
  final double height;
  final double depth;

  factory ProductDimensions.fromJson(Map<String, dynamic> json) {
    return ProductDimensions(
      width: _asDouble(json['width']),
      height: _asDouble(json['height']),
      depth: _asDouble(json['depth']),
    );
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

List<String> _asStringList(Object? value) {
  if (value is List) {
    return value.map((item) => item.toString()).toList();
  }
  return const [];
}
