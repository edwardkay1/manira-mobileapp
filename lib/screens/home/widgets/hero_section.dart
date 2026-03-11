import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../config/theme.dart';
import '../../../utils/extensions.dart';
import '../../../widgets/custom_widgets.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onStartTrial;
  final VoidCallback onTalkToSupport;

  const HeroSection({
    Key? key,
    required this.onStartTrial,
    required this.onTalkToSupport,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(isMobile ? 0 : AppBorderRadius.xlarge),
          bottomRight: Radius.circular(isMobile ? 0 : AppBorderRadius.xlarge),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xxxl,
        ),
        child: isMobile
            ? _buildMobileLayout(context)
            : _buildDesktopLayout(context),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        FadeInDown(
          duration: const Duration(milliseconds: 600),
          child: Text(
            'The home for\nUgandan Sellers',
            textAlign: TextAlign.center,
            style: AppTypography.heroMedium.copyWith(
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        FadeInUp(
          duration: const Duration(milliseconds: 600),
          delay: const Duration(milliseconds: 200),
          child: Text(
            'Build your WhatsApp commerce store in minutes. No coding required.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xxxl),
        FadeInUp(
          duration: const Duration(milliseconds: 600),
          delay: const Duration(milliseconds: 400),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onStartTrial,
                  child: const Text('Start Free Trial'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onTalkToSupport,
                  child: const Text('Talk to Support'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInDown(
                duration: const Duration(milliseconds: 600),
                child: Text(
                  'The home for\nUgandan Sellers',
                  style: AppTypography.heroLarge,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              FadeInUp(
                duration: const Duration(milliseconds: 600),
                delay: const Duration(milliseconds: 200),
                child: Text(
                  'Build your WhatsApp commerce store in minutes.\nNo coding required.',
                  style: AppTypography.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),
              FadeInUp(
                duration: const Duration(milliseconds: 600),
                delay: const Duration(milliseconds: 400),
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: onStartTrial,
                      child: const Text('Start Free Trial'),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    OutlinedButton(
                      onPressed: onTalkToSupport,
                      child: const Text('Talk to Support'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!context.isMobile) ...[
          const SizedBox(width: AppSpacing.xxxl),
          Expanded(
            child: FadeInRight(
              duration: const Duration(milliseconds: 800),
              child: Container(
                height: 400,
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange,
                  borderRadius: BorderRadius.circular(AppBorderRadius.large),
                ),
                child: Center(
                  child: Icon(
                    Icons.image,
                    size: 100,
                    color: AppColors.white.withOpacity(0.5),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
