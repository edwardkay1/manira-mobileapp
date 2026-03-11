import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/theme.dart';
import '../../providers/seller_provider.dart';
import '../../utils/extensions.dart';
import '../../widgets/custom_widgets.dart';

class SellerDashboardScreen extends StatefulWidget {
  const SellerDashboardScreen({Key? key}) : super(key: key);

  @override
  State<SellerDashboardScreen> createState() => _SellerDashboardScreenState();
}

class _SellerDashboardScreenState extends State<SellerDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late SellerProvider _sellerProvider;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _sellerProvider = Get.find<SellerProvider>();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seller Dashboard'),
        centerTitle: true,
        elevation: 0,
      ),
      body: GetBuilder<SellerProvider>(
        builder: (sellerProvider) {
          if (sellerProvider.currentSeller.value == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.store_outlined,
                    size: 64,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Create Your Shop',
                    style: AppTypography.heading2,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Set up your seller profile to start selling',
                    style: AppTypography.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  CustomButton(
                    label: 'Create Shop',
                    onPressed: () => Get.toNamed('/seller/setup'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Subscription Status Card
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: _SubscriptionCard(
                  seller: sellerProvider.currentSeller.value!,
                ),
              ),

              // Quick Stats
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        label: 'Products',
                        value: '${sellerProvider.sellers.length}',
                        icon: Icons.inventory_2_outlined,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: _StatCard(
                        label: 'Orders',
                        value: '0',
                        icon: Icons.receipt_long_outlined,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: _StatCard(
                        label: 'Revenue',
                        value: '0',
                        icon: Icons.trending_up_outlined,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Tab Navigation
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom:
                        BorderSide(color: AppColors.neutralGray, width: 1),
                  ),
                ),
                child: TabBar(
                  controller: _tabController,
                  tabs: const [
                    Tab(text: 'Overview'),
                    Tab(text: 'Products'),
                    Tab(text: 'Orders'),
                    Tab(text: 'Settings'),
                  ],
                ),
              ),

              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // Overview Tab
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Recent Activity',
                            style: AppTypography.heading2,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          EmptyState(
                            title: 'No Orders Yet',
                            message: 'Your orders will appear here',
                            icon: Icons.inbox_outlined,
                          ),
                        ],
                      ),
                    ),

                    // Products Tab
                    _ProductsTab(
                      sellerProvider: sellerProvider,
                    ),

                    // Orders Tab
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: EmptyState(
                        title: 'No Orders',
                        message: 'Orders from customers will appear here',
                        icon: Icons.receipt_long_outlined,
                      ),
                    ),

                    // Settings Tab
                    _SettingsTab(
                      sellerProvider: sellerProvider,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed('/seller/add-product'),
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
    );
  }
}

class _SubscriptionCard extends StatelessWidget {
  final dynamic seller;

  const _SubscriptionCard({
    Key? key,
    required this.seller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isActive = seller.subscriptionStatus == 'active';
    final daysRemaining = seller.subscriptionEndDate != null
        ? seller.subscriptionEndDate
            .difference(DateTime.now())
            .inDays
        : 0;

    return CustomCard(
      backgroundColor:
          isActive ? AppColors.successLight : AppColors.warningLight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isActive ? 'Active Subscription' : 'Free Trial',
                style: AppTypography.heading3.copyWith(
                  color: isActive
                      ? AppColors.success
                      : Colors.orange,
                ),
              ),
              Icon(
                isActive ? Icons.check_circle : Icons.info,
                color: isActive ? AppColors.success : Colors.orange,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (isActive)
            Text(
              'Expires in $daysRemaining days',
              style: AppTypography.body.copyWith(
                color: AppColors.textSecondary,
              ),
            )
          else
            Text(
              'Trial expires in $daysRemaining days',
              style: AppTypography.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  label: isActive ? 'Renew' : 'Upgrade',
                  onPressed: () => Get.toNamed('/seller/subscription'),
                ),
              ),
              if (!isActive) ...[
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: CustomButton(
                    label: 'View Plans',
                    variant: ButtonVariant.secondary,
                    onPressed: () => Get.toNamed('/seller/subscription'),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({
    Key? key,
    required this.label,
    required this.value,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: AppColors.primaryOrange,
            size: 28,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            value,
            style: AppTypography.heading2.copyWith(
              color: AppColors.primaryOrange,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductsTab extends StatelessWidget {
  final SellerProvider sellerProvider;

  const _ProductsTab({
    Key? key,
    required this.sellerProvider,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your Products',
                style: AppTypography.heading2,
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.lightBackground,
                  borderRadius: BorderRadius.circular(AppBorderRadius.medium),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  child: Text(
                    'Total: ${sellerProvider.sellers.length}',
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          if (sellerProvider.sellers.isEmpty)
            EmptyState(
              title: 'No Products Yet',
              message: 'Add your first product to start selling',
              icon: Icons.shopping_bag_outlined,
              actionLabel: 'Add Product',
              onActionPressed: () => Get.toNamed('/seller/add-product'),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sellerProvider.sellers.length,
              itemBuilder: (context, index) {
                final seller = sellerProvider.sellers[index];
                return Dismissible(
                  key: Key(seller.id),
                  background: Container(
                    color: AppColors.error,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: AppSpacing.lg),
                    child: const Icon(
                      Icons.delete,
                      color: AppColors.white,
                    ),
                  ),
                  onDismissed: (direction) {
                    // Delete product
                  },
                  child: CustomCard(
                    margin: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                seller.shopName,
                                style: AppTypography.bodySemibold,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                seller.isApproved ? 'Active' : 'Pending',
                                style: AppTypography.labelSmall.copyWith(
                                  color: seller.isApproved
                                      ? AppColors.success
                                      : Colors.orange,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () =>
                              Get.toNamed('/seller/edit-product/${seller.id}'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _SettingsTab extends StatelessWidget {
  final SellerProvider sellerProvider;

  const _SettingsTab({
    Key? key,
    required this.sellerProvider,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Shop Settings',
            style: AppTypography.heading2,
          ),
          const SizedBox(height: AppSpacing.lg),
          _SettingsItem(
            icon: Icons.store_outlined,
            title: 'Edit Shop Info',
            subtitle: 'Update shop name, location, and description',
            onTap: () => Get.toNamed('/seller/edit-profile'),
          ),
          _SettingsItem(
            icon: Icons.payment_outlined,
            title: 'Payment Methods',
            subtitle: 'Manage your payment accounts',
            onTap: () => Get.snackbar('Coming Soon', 'Payment settings'),
          ),
          _SettingsItem(
            icon: Icons.security_outlined,
            title: 'Security',
            subtitle: 'Change password and security settings',
            onTap: () => Get.snackbar('Coming Soon', 'Security settings'),
          ),
          const SizedBox(height: AppSpacing.xl),
          CustomButton(
            label: 'Logout',
            variant: ButtonVariant.secondary,
            onPressed: () {
              Get.find<SellerProvider>(); // Get the provider if needed
              Get.toNamed('/login');
            },
          ),
        ],
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingsItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: onTap,
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primaryOrange,
            size: 24,
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.bodySemibold,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  subtitle,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
