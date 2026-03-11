import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/theme.dart';
import '../../models/product.dart';
import '../../providers/product_provider.dart';
import '../../utils/extensions.dart';
import '../../widgets/custom_widgets.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({Key? key}) : super(key: key);

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  late TextEditingController _searchController;
  late ProductProvider _productProvider;
  String _selectedCategory = '';
  String _selectedSort = 'newest'; // newest, price-low, price-high, rating

  final categories = ['All', 'Electronics', 'Fashion', 'Food', 'Home', 'Other'];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _productProvider = Get.find<ProductProvider>();
    _productProvider.listenToProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    _productProvider.searchProducts(query);
  }

  void _onCategorySelect(String category) {
    setState(() {
      _selectedCategory = category == 'All' ? '' : category;
    });
    if (_selectedCategory.isEmpty) {
      _productProvider.clearFilters();
    } else {
      _productProvider.filterByCategory(_selectedCategory);
    }
  }

  void _onSort(String sortOption) {
    setState(() {
      _selectedSort = sortOption;
    });
    // Sorting logic will be implemented in ProductProvider
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                  borderSide: const BorderSide(color: AppColors.neutralGray),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                  borderSide: const BorderSide(color: AppColors.neutralGray),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                  borderSide:
                      const BorderSide(color: AppColors.primaryOrange, width: 2),
                ),
              ),
            ),
          ),

          // Category Filter
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = (category == 'All' && _selectedCategory.isEmpty) ||
                    category == _selectedCategory;

                return Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.md),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) => _onCategorySelect(category),
                    backgroundColor: AppColors.lightBackground,
                    selectedColor: AppColors.primaryOrange,
                    labelStyle: AppTypography.bodySemibold.copyWith(
                      color: isSelected ? AppColors.white : AppColors.textDark,
                    ),
                  ),
                );
              },
            ),
          ),

          // Sort Dropdown
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                const Text('Sort by:'),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: DropdownButton<String>(
                    value: _selectedSort,
                    isExpanded: true,
                    items: [
                      DropdownMenuItem(
                        value: 'newest',
                        child: const Text('Newest'),
                      ),
                      DropdownMenuItem(
                        value: 'price-low',
                        child: const Text('Price: Low to High'),
                      ),
                      DropdownMenuItem(
                        value: 'price-high',
                        child: const Text('Price: High to Low'),
                      ),
                      DropdownMenuItem(
                        value: 'rating',
                        child: const Text('Highest Rating'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        _onSort(value);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          // Products Grid
          Expanded(
            child: GetBuilder<ProductProvider>(
              builder: (productProvider) {
                if (productProvider.isLoading.value) {
                  return const Center(child: LoadingSpinner());
                }

                if (productProvider.filteredProducts.isEmpty) {
                  return EmptyState(
                    title: 'No Products Found',
                    message: 'Try adjusting your filters or search terms',
                    icon: Icons.shopping_bag_outlined,
                    actionLabel: 'Clear Filters',
                    onActionPressed: () {
                      _searchController.clear();
                      _onCategorySelect('All');
                      _productProvider.clearFilters();
                    },
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isMobile ? 2 : 3,
                    crossAxisSpacing: AppSpacing.lg,
                    mainAxisSpacing: AppSpacing.lg,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: productProvider.filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = productProvider.filteredProducts[index];
                    return _ProductCard(
                      product: product,
                      onTap: () {
                        Get.toNamed('/product/${product.id}');
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const _ProductCard({
    Key? key,
    required this.product,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.lightBackground,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppBorderRadius.large),
                  topRight: Radius.circular(AppBorderRadius.large),
                ),
              ),
              child: product.imageUrls.isNotEmpty
                  ? Image.network(
                      product.imageUrls.first,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.image_not_supported,
                          color: AppColors.textSecondary,
                        );
                      },
                    )
                  : Icon(
                      Icons.image_outlined,
                      color: AppColors.textSecondary,
                    ),
            ),

            // Product Info
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodySemibold,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'UGX ${product.price.toStringAsFixed(0)}',
                    style: AppTypography.subheading.copyWith(
                      color: AppColors.primaryOrange,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 16,
                        color: AppColors.primaryOrange,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: AppTypography.labelSmall,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        '(${product.reviewCount})',
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
