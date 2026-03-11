import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/theme.dart';
import '../../utils/extensions.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_widgets.dart';
import 'widgets/hero_section.dart';
import 'widgets/features_section.dart';
import 'widgets/testimonials_section.dart';
import 'widgets/pricing_section.dart';
import 'widgets/faq_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _handleStartTrial() {
    AppHelpers.showSuccessSnackBar(context, 'Redirecting to signup...');
    Get.toNamed('/signup');
  }

  void _handleTalkToSupport() {
    final whatsappMessage =
        'Hi Manira Support Team, I would like to learn more about your platform.';
    AppHelpers.openWhatsApp('+256701234567', whatsappMessage);
  }

  void _handleSelectPlan() {
    _handleStartTrial();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            HeroSection(
              onStartTrial: _handleStartTrial,
              onTalkToSupport: _handleTalkToSupport,
            ),
            const FeaturesSection(),
            Container(
              color: AppColors.lightBackground,
              child: const TestimonialsSection(),
            ),
            PricingSection(
              onSelectPlan: _handleSelectPlan,
            ),
            const FAQSection(),
            _buildFooterSection(),
          ],
        ),
      ),
      floatingActionButton: _buildScrollToTopButton(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: AppColors.white,
      title: Text(
        'Manira Store',
        style: AppTypography.heading.copyWith(
          color: AppColors.primaryOrange,
        ),
      ),
      actions: [
        if (!context.isMobile)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Row(
              children: [
                _buildAppBarLink('Guide'),
                const SizedBox(width: AppSpacing.xl),
                _buildAppBarLink('Security'),
                const SizedBox(width: AppSpacing.xl),
                _buildAppBarLink('Terms'),
                const SizedBox(width: AppSpacing.xl),
                TextButton(
                  onPressed: _handleStartTrial,
                  child: const Text('Create Store'),
                ),
              ],
            ),
          ),
        if (context.isMobile)
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              _showMobileMenu();
            },
          ),
      ],
    );
  }

  Widget _buildAppBarLink(String label) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          // Navigate to respective screen
        },
        child: Text(
          label,
          style: AppTypography.bodySemibold.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  void _showMobileMenu() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        color: AppColors.white,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Guide'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              title: const Text('Security'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              title: const Text('Terms'),
              onTap: () => Navigator.pop(context),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _handleStartTrial();
                  },
                  child: const Text('Create Store'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterSection() {
    return Container(
      color: AppColors.primaryDark,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xxxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Manira Store',
                    style: AppTypography.subheading.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    '© 2026 Manira Store',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.white.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
              if (!context.isMobile)
                Row(
                  children: [
                    _buildFooterLink('Privacy'),
                    const SizedBox(width: AppSpacing.xl),
                    _buildFooterLink('Terms'),
                    const SizedBox(width: AppSpacing.xl),
                    _buildFooterLink('Contact'),
                  ],
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          if (context.isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFooterLink('Privacy'),
                const SizedBox(height: AppSpacing.md),
                _buildFooterLink('Terms'),
                const SizedBox(height: AppSpacing.md),
                _buildFooterLink('Contact'),
              ],
            ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              label: '↑ Back to Top',
              onPressed: _scrollToTop,
              variant: ButtonVariant.secondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLink(String label) {
    return Text(
      label,
      style: AppTypography.bodyMedium.copyWith(
        color: AppColors.white.withOpacity(0.7),
      ),
    );
  }

  Widget _buildScrollToTopButton() {
    return Visibility(
      visible: _scrollController.hasClients &&
          _scrollController.offset > 300,
      child: FloatingActionButton(
        onPressed: _scrollToTop,
        backgroundColor: AppColors.primaryOrange,
        child: const Icon(Icons.arrow_upward),
      ),
    );
  }
}
