import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/cart_service.dart';
import '../utils/formatters.dart';
import '../widgets/info_row.dart';
import '../widgets/product_image.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.product,
    required this.username,
  });

  final Product product;
  final String username;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int _quantity = 1;
  bool _isSaving = false;

  bool get _hasStock => widget.product.stock > 0;

  void _decreaseQuantity() {
    if (_quantity <= 1) return;
    setState(() => _quantity--);
  }

  void _increaseQuantity() {
    if (_quantity >= widget.product.stock) return;
    setState(() => _quantity++);
  }

  Future<void> _addToCart() async {
    if (!_hasStock) return;

    setState(() => _isSaving = true);
    await CartService().addToCart(
      product: widget.product,
      username: widget.username,
      quantity: _quantity,
    );
    if (!mounted) return;

    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${widget.product.title} masuk ke cart.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final colorScheme = Theme.of(context).colorScheme;
    final images = product.images.isEmpty
        ? [product.thumbnail]
        : product.images;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: !_hasStock || _isSaving ? null : _addToCart,
            icon: _isSaving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.add_shopping_cart),
            label: Text(_hasStock ? 'Add to Cart' : 'Stok Habis'),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: [
          AspectRatio(
            aspectRatio: 1.35,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: PageView(
                children: images
                    .map(
                      (image) => ProductImage(
                        url: image,
                        width: double.infinity,
                        fit: BoxFit.contain,
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            product.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            product.description,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(label: Text(product.category)),
              Chip(label: Text('Rating ${product.rating.toStringAsFixed(1)}')),
              Chip(label: Text('Stok ${product.stock}')),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formatDollar(product.price),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _QuantityPicker(
                    quantity: _hasStock ? _quantity : 0,
                    stock: product.stock,
                    onDecrease: _decreaseQuantity,
                    onIncrease: _increaseQuantity,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Informasi Produk',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  InfoRow(label: 'Brand', value: product.brand),
                  InfoRow(label: 'SKU', value: product.sku),
                  InfoRow(
                    label: 'Diskon',
                    value: '${product.discountPercentage.toStringAsFixed(2)}%',
                  ),
                  InfoRow(label: 'Berat', value: '${product.weight} gram'),
                  InfoRow(
                    label: 'Dimensi',
                    value:
                        '${product.dimensions.width} x ${product.dimensions.height} x ${product.dimensions.depth}',
                  ),
                  InfoRow(label: 'Garansi', value: product.warrantyInformation),
                  InfoRow(
                    label: 'Pengiriman',
                    value: product.shippingInformation,
                  ),
                  InfoRow(label: 'Status', value: product.availabilityStatus),
                  InfoRow(label: 'Return', value: product.returnPolicy),
                  InfoRow(
                    label: 'Min. Order',
                    value: '${product.minimumOrderQuantity}',
                  ),
                  InfoRow(
                    label: 'Tags',
                    value: product.tags.isEmpty ? '-' : product.tags.join(', '),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityPicker extends StatelessWidget {
  const _QuantityPicker({
    required this.quantity,
    required this.stock,
    required this.onDecrease,
    required this.onIncrease,
  });

  final int quantity;
  final int stock;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Quantity',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const Spacer(),
        IconButton.filledTonal(
          tooltip: 'Kurangi',
          onPressed: quantity > 1 ? onDecrease : null,
          icon: const Icon(Icons.remove),
        ),
        SizedBox(
          width: 48,
          child: Text(
            '$quantity',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
        ),
        IconButton.filledTonal(
          tooltip: 'Tambah',
          onPressed: quantity < stock ? onIncrease : null,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}
