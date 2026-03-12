import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/auth_provider.dart';
import '../../config/constants.dart';
import '../../widgets/product_card.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().fetchAll();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>();
    final cart = context.watch<CartProvider>();
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        title: const Row(
          children: [
            _LogoMark(),
            SizedBox(width: 8),
            Text('Manira',
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                    color: Color(0xFF0B1F3A))),
          ],
        ),
        actions: [
          // Cart icon
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/cart'),
            icon: Badge(
              isLabelVisible: cart.itemCount > 0,
              label: Text('${cart.itemCount}'),
              backgroundColor: const Color(0xFFF57C00),
              child: const Icon(Icons.shopping_cart_outlined,
                  color: Color(0xFF0B1F3A)),
            ),
          ),
          // Auth icon
          IconButton(
            onPressed: () {
              if (auth.isLoggedIn) {
                if (auth.isAdmin) {
                  Navigator.pushNamed(context, '/admin');
                } else if (auth.isSeller) {
                  Navigator.pushNamed(context, '/seller/dashboard');
                } else {
                  _showAccountMenu(context, auth);
                }
              } else {
                Navigator.pushNamed(context, '/login');
              }
            },
            icon: Icon(
              auth.isLoggedIn ? Icons.person : Icons.person_outline,
              color: const Color(0xFF0B1F3A),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search + category bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              children: [
                // Search
                TextField(
                  controller: _searchCtrl,
                  onChanged: (v) {
                    products.setSearch(v);
                    if (v.isEmpty) products.clearFilters();
                  },
                  decoration: InputDecoration(
                    hintText: 'Search products, brands, shops...',
                    hintStyle: const TextStyle(
                        fontSize: 14, color: Color(0xFF9CA3AF)),
                    prefixIcon: const Icon(Icons.search,
                        color: Color(0xFF9CA3AF), size: 20),
                    suffixIcon: products.search.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close,
                                size: 18, color: Color(0xFF6B7280)),
                            onPressed: () {
                              _searchCtrl.clear();
                              products.clearFilters();
                            },
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide:
                          const BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide:
                          const BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: const BorderSide(
                          color: Color(0xFFF57C00), width: 2),
                    ),
                    filled: true,
                    fillColor: const Color(0xFFF9FAFB),
                  ),
                ),
                const SizedBox(height: 10),
                // Category chips
                SizedBox(
                  height: 34,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: AppCategories.all.length + 1,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      final cat = i == 0 ? '' : AppCategories.all[i - 1];
                      final label = i == 0 ? 'All' : _titleCase(cat);
                      final selected = products.category == cat;
                      return GestureDetector(
                        onTap: () {
                          products.setCategory(cat);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: selected
                                ? const Color(0xFFF57C00)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: selected
                                  ? const Color(0xFFF57C00)
                                  : const Color(0xFFE5E7EB),
                            ),
                          ),
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF374151),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Product grid
          Expanded(
            child: products.loading
                ? const Center(
                    child: CircularProgressIndicator(
                        color: Color(0xFFF57C00)))
                : products.error.isNotEmpty
                    ? _ErrorState(
                        error: products.error,
                        onRetry: () => products.fetchAll())
                    : products.products.isEmpty
                        ? _EmptyState(
                            onClear: products.clearFilters,
                          )
                        : RefreshIndicator(
                            color: const Color(0xFFF57C00),
                            onRefresh: () => products.fetchAll(),
                            child: GridView.builder(
                              padding: const EdgeInsets.all(16),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.62,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                              ),
                              itemCount: products.products.length,
                              itemBuilder: (context, i) =>
                                  ProductCard(product: products.products[i]),
                            ),
                          ),
          ),
        ],
      ),
      // Sell on Manira FAB
      floatingActionButton: !auth.isSeller
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.pushNamed(context, '/signup'),
              backgroundColor: const Color(0xFFF57C00),
              icon: const Icon(Icons.storefront, color: Colors.white),
              label: const Text('Sell on Manira',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600)),
            )
          : null,
    );
  }

  void _showAccountMenu(BuildContext ctx, AuthProvider auth) {
    showModalBottomSheet(
      context: ctx,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(auth.user?.displayName ?? 'Account',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(auth.user?.email ?? '',
                style: const TextStyle(
                    color: Color(0xFF6B7280), fontSize: 13)),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.logout, color: Color(0xFFEF4444)),
              title: const Text('Sign Out',
                  style: TextStyle(color: Color(0xFFEF4444))),
              onTap: () async {
                Navigator.pop(ctx);
                await auth.signOut();
              },
            ),
          ],
        ),
      ),
    );
  }

  String _titleCase(String s) => s
      .split(' ')
      .map((w) => w.isEmpty ? '' : w[0].toUpperCase() + w.substring(1))
      .join(' ');
}

class _LogoMark extends StatelessWidget {
  const _LogoMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: const Color(0xFFF57C00),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child: Text('M',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 18)),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;
  const _ErrorState({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded,
                size: 56, color: Color(0xFFD1D5DB)),
            const SizedBox(height: 16),
            const Text('Could not load products',
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Color(0xFF374151))),
            const SizedBox(height: 8),
            Text(error,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 13, color: Color(0xFF9CA3AF))),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: onRetry, child: const Text('Try Again')),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onClear;
  const _EmptyState({required this.onClear});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_off_rounded,
              size: 64, color: Color(0xFFD1D5DB)),
          const SizedBox(height: 16),
          const Text('No products found',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF374151))),
          const SizedBox(height: 8),
          const Text('Try a different search or category',
              style: TextStyle(
                  fontSize: 14, color: Color(0xFF9CA3AF))),
          const SizedBox(height: 20),
          TextButton(
            onPressed: onClear,
            child: const Text('View All Products',
                style: TextStyle(color: Color(0xFFF57C00))),
          ),
        ],
      ),
    );
  }
}
