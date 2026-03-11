import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../config/theme.dart';
import '../../../utils/extensions.dart';
import '../../../widgets/custom_widgets.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final features = [
      {
        'icon': Icons.store,
        'title': 'Easy Setup',
        'description': 'Create your shop in minutes without any technical knowledge',
      },
      {
        'icon': Icons.shopping_cart,
        'title': 'Manage Products',
        'description': 'Add, edit, and organize your products effortlessly',
      },
      {
        'icon': Icons.chat,
        'title': 'WhatsApp Integration',
        'description': 'Direct customer orders through WhatsApp messaging',
      },
      {
        'icon': Icons.trending_up,
        'title': 'Track Sales',
        'description': 'Monitor orders and sales performance in real-time',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xxxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInDown(
            duration: const Duration(milliseconds: 600),
            child: Text(
              'Why Choose Manira?',
              style: AppTypography.sectionTitleMedium,
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : 2,
              crossAxisSpacing: AppSpacing.xl,
              mainAxisSpacing: AppSpacing.xl,
              childAspectRatio: 1.2,
            ),
            itemCount: features.length,
            itemBuilder: (context, index) {
              return FadeInUp(
                duration: const Duration(milliseconds: 600),
                delay: Duration(milliseconds: 100 * (index + 1)),
                child: _FeatureCard(
                  icon: features[index]['icon'] as IconData,
                  title: features[index]['title'] as String,
                  description: features[index]['description'] as String,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.lightBackground,
              borderRadius: BorderRadius.circular(AppBorderRadius.medium),
            ),
            child: Icon(
              icon,
              color: AppColors.primaryOrange,
              size: 28,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            title,
            style: AppTypography.subheading,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            description,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
