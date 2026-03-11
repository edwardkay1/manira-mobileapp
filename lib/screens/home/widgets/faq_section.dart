import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../config/theme.dart';
import '../../../utils/extensions.dart';
import '../../../widgets/custom_widgets.dart';

class FAQSection extends StatefulWidget {
  const FAQSection({Key? key}) : super(key: key);

  @override
  State<FAQSection> createState() => _FAQSectionState();
}

class _FAQSectionState extends State<FAQSection> {
  int _expandedIndex = -1;

  final faqs = [
    {
      'question': 'How do I get started with Manira?',
      'answer':
          'Sign up for a free account, set up your shop profile, add your products, and start receiving orders directly on WhatsApp. It takes less than 5 minutes!',
    },
    {
      'question': 'Do I need coding knowledge to use Manira?',
      'answer':
          'No, Manira is designed for non-technical sellers. Everything is drag-and-drop and intuitive. You can manage your entire store without any coding experience.',
    },
    {
      'question': 'What payment methods do you accept?',
      'answer':
          'We accept Mobile Money (MTN, Airtel), bank transfers, and card payments. All transactions are secure and verified.',
    },
    {
      'question': 'Can I upgrade my plan anytime?',
      'answer':
          'Yes, you can upgrade or downgrade your plan at any time. Changes take effect immediately, and we\'ll adjust your billing accordingly.',
    },
    {
      'question': 'What kind of support do you offer?',
      'answer':
          'We offer email support for all plans, and priority WhatsApp support for paid plans. We typically respond within 2 hours.',
    },
    {
      'question': 'Is my customer data safe?',
      'answer':
          'Yes, we use enterprise-grade encryption and follow international security standards. Your data and your customers\' data are fully protected.',
    },
  ];

  @override
  Widget build(BuildContext context) {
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
                  'Frequently Asked Questions',
                  style: AppTypography.sectionTitleMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Find answers to common questions',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          ...List.generate(
            faqs.length,
            (index) => FadeInUp(
              duration: const Duration(milliseconds: 600),
              delay: Duration(milliseconds: 50 * index),
              child: _FAQItem(
                question: faqs[index]['question'] as String,
                answer: faqs[index]['answer'] as String,
                isExpanded: _expandedIndex == index,
                onTap: () {
                  setState(() {
                    _expandedIndex = _expandedIndex == index ? -1 : index;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FAQItem extends StatelessWidget {
  final String question;
  final String answer;
  final bool isExpanded;
  final VoidCallback onTap;

  const _FAQItem({
    Key? key,
    required this.question,
    required this.answer,
    required this.isExpanded,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    question,
                    style: AppTypography.bodySemibold,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                AnimatedRotation(
                  turns: isExpanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    Icons.expand_more_rounded,
                    color: AppColors.primaryOrange,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            child: Text(
              answer,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          crossFadeState:
              isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        ),
        Divider(
          color: AppColors.neutralGray,
          height: 1,
        ),
      ],
    );
  }
}
