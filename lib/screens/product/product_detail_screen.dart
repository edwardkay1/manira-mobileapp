import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../../models/product.dart';
import '../../models/cart_item.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../services/whatsapp_service.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  Product? _product;
  bool _loading = true;
  int _selectedImg = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await context.read<ProductProvider>().getById(widget.productId);
    if (mounted) setState(() { _product = p; _loading = false; });
  }

  String _fmt(double price) =>
      'UGX ${NumberFormat('#,###', 'en_US').format(price)}';

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Color(0xFFF57C00))),
      );
    }
    if (_product == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Product not found')),
      );
    }
    final p = _product!;
    final cart = context.watch<CartProvider>();
    final inCart = cart.isInCart(p.id);
    final allImages = [p.image, ...p.images.where((i) => i != p.image)];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/cart'),
            icon: Badge(
              isLabelVisible: cart.itemCount > 0,
              label: Text('${cart.itemCount}'),
              backgroundColor: const Color(0xFFF57C00),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main image
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: allImages.isNotEmpty && allImages[_selectedImg].isNotEmpty
                        ? CachedNetworkImage(
                            imageUrl: allImages[_selectedImg],
                            fit: BoxFit.cover,
                          )
                        : Container(color: const Color(0xFFF3F4F6)),
                  ),
                  if (allImages.length > 1)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: SizedBox(
                        height: 64,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: allImages.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (_, i) => GestureDetector(
                            onTap: () => setState(() => _selectedImg = i),
                            child: Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: _selectedImg == i
                                      ? const Color(0xFFF57C00)
                                      : const Color(0xFFE5E7EB),
                                  width: _selectedImg == i ? 2 : 1,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(7),
                                child: CachedNetworkImage(
                                    imageUrl: allImages[i], fit: BoxFit.cover),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Info
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (p.brand != null && p.brand!.isNotEmpty)
                    Text(p.brand!.toUpperCase(),
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFF57C00),
                            letterSpacing: 0.5)),
                  const SizedBox(height: 4),
                  Text(p.name,
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0B1F3A))),
                  const SizedBox(height: 8),
                  Row(children: [
                    const Icon(Icons.star_rounded,
                        size: 16, color: Color(0xFFF59E0B)),
                    const SizedBox(width: 4),
                    Text('${p.rating.toStringAsFixed(1)} (${p.reviews} reviews)',
                        style: const TextStyle(
                            fontSize: 13, color: Color(0xFF6B7280))),
                  ]),
                  const SizedBox(height: 12),
                  Text(_fmt(p.price),
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0B1F3A))),
                  const SizedBox(height: 16),

                  // Seller
                  GestureDetector(
                    onTap: () =>
                        Navigator.pushNamed(context, '/shop/${p.sellerId}'),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: Row(children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF57C00).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.storefront,
                              color: Color(0xFFF57C00)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [
                                Text(p.shopName,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14)),
                                if (p.isVerifiedSeller) ...[
                                  const SizedBox(width: 4),
                                  const Icon(Icons.verified,
                                      size: 14, color: Color(0xFF10B981)),
                                ],
                              ]),
                              const Text('View shop',
                                  style: TextStyle(
                                      fontSize: 12, color: Color(0xFF6B7280))),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right,
                            color: Color(0xFF9CA3AF)),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Description
                  if (p.description.isNotEmpty) ...[
                    const Text('Description',
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            color: Color(0xFF0B1F3A))),
                    const SizedBox(height: 8),
                    Text(p.description,
                        style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                            height: 1.6)),
                    const SizedBox(height: 24),
                  ],

                  // Category chip
                  Wrap(spacing: 8, children: [
                    _Chip(label: p.category),
                    if (p.stock > 0)
                      _Chip(label: '${p.stock} in stock', green: true),
                  ]),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 12)],
        ),
        child: Row(children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                if (inCart) {
                  cart.removeFromCart(p.id);
                } else {
                  cart.addToCart(CartItem(
                    productId: p.id,
                    productName: p.name,
                    price: p.price,
                    imageUrl: p.image,
                    quantity: 1,
                    sellerId: p.sellerId,
                    sellerName: p.shopName,
                    sellerPhone: p.sellerPhone,
                  ));
                }
              },
              icon: Icon(
                  inCart ? Icons.remove_shopping_cart : Icons.add_shopping_cart,
                  size: 18),
              label: Text(inCart ? 'Remove' : 'Add to Cart'),
              style: OutlinedButton.styleFrom(
                foregroundColor:
                    inCart ? const Color(0xFFEF4444) : const Color(0xFF0B1F3A),
                side: BorderSide(
                    color: inCart
                        ? const Color(0xFFEF4444)
                        : const Color(0xFFE5E7EB)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          if (p.sellerPhone != null && p.sellerPhone!.isNotEmpty) ...[
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => WhatsAppService.orderProduct(
                  sellerPhone: p.sellerPhone!,
                  sellerName: p.shopName,
                  productName: p.name,
                  price: p.price,
                  productId: p.id,
                ),
                icon: const Icon(Icons.chat, size: 18),
                label: const Text('Order via WhatsApp'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ]),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool green;
  const _Chip({required this.label, this.green = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: green ? const Color(0xFFECFDF5) : const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(label,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color:
                  green ? const Color(0xFF059669) : const Color(0xFF374151))),
    );
  }
}
