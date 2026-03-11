import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../config/theme.dart';
import '../../../utils/extensions.dart';
import '../../../utils/formatters.dart';
import '../../../widgets/custom_widgets.dart';

class PricingSection extends StatelessWidget {
  final VoidCallback onSelectPlan;

  const PricingSection({Key? key, required this.onSelectPlan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final plans = [
      {
        'name': 'Free',
        'price': '0',
        'description': 'Get started with Manira',
        'features': [
          'Up to 50 products',
          'Basic shop setup',
          'WhatsApp order notifications',
          'Email support',
        ],
        'isPopular': false,
      },
      {
        'name': 'Rent',
        'price': '50,000',
        'period': '/month',
        'description': 'Grow your business',
        'features': [
          'Unlimited products',
          'Advanced analytics',
          'Priority WhatsApp support',
          'Custom domain (soon)',
          'Marketing tools',
        ],
        'isPopular': true,
      },
      {
        'name': 'Premium',
        'price': '100,000',
        'period': '/month',
        'description': 'Enterprise features',
        'features': [
          'Everything in Rent',
          'API access',
          'Custom integrations',
          'Dedicated account manager',
          'Advanced security features',
        ],
        'isPopular': false,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Simple, Transparent Pricing',
                  style: AppTypography.sectionTitleMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Choose the plan that fits your business',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : 3,
              crossAxisSpacing: AppSpacing.lg,
              mainAxisSpacing: AppSpacing.lg,
              childAspectRatio: 1.1,
            ),
            itemCount: plans.length,
            itemBuilder: (context, index) {
              final plan = plans[index];
              return FadeInUp(
                duration: const Duration(milliseconds: 600),
                delay: Duration(milliseconds: 100 * (index + 1)),
                child: _PricingCard(
                  name: plan['name'] as String,
                  price: plan['price'] as String,
                  period: plan['period'] as String? ?? '',
                  description: plan['description'] as String,
                  features: plan['features'] as List<String>,
                  isPopular: plan['isPopular'] as bool,
                  onSelect: onSelectPlan,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PricingCard extends StatelessWidget {
  final String name;
  final String price;
  final String period;
  final String description;
  final List<String> features;
  final bool isPopular;
  final VoidCallback onSelect;

  const _PricingCard({
    Key? key,
    required this.name,
    required this.price,
    required this.period,
    required this.description,
    required this.features,
    required this.isPopular,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      backgroundColor: isPopular ? AppColors.primaryOrange : AppColors.white,
      elevation: isPopular ? AppElevation.high : AppElevation.light,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isPopular)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppBorderRadius.medium),
              ),
              child: Text(
                'Most Popular',
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.primaryOrange,
                ),
              ),
            ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            name,
            style: AppTypography.subheading.copyWith(
              color: isPopular ? AppColors.white : AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: price,
                  style: AppTypography.heroMedium.copyWith(
                    color: isPopular ? AppColors.white : AppColors.primaryOrange,
                  ),
                ),
                TextSpan(
                  text: period,
                  style: AppTypography.bodyMedium.copyWith(
                    color: isPopular ? AppColors.white : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            description,
            style: AppTypography.bodyMedium.copyWith(
              color: isPopular ? AppColors.white : AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            child: isPopular
                ? ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.primaryOrange,
                    ),
                    onPressed: onSelect,
                    child: const Text('Get Started'),
                  )
                : OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: isPopular ? AppColors.white : AppColors.primaryOrange,
                      ),
                      foregroundColor: AppColors.primaryOrange,
                    ),
                    onPressed: onSelect,
                    child: const Text('Learn More'),
                  ),
          ),
          const SizedBox(height: AppSpacing.xl),
          ...features
              .map(
                (feature) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 18,
                        color: isPopular ? AppColors.white : AppColors.successGreen,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          feature,
                          style: AppTypography.bodySmall.copyWith(
                            color: isPopular ? AppColors.white : AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }
}
