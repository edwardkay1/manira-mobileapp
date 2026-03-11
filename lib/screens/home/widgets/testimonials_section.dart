import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../config/theme.dart';
import '../../../utils/extensions.dart';
import '../../../widgets/custom_widgets.dart';

class TestimonialsSection extends StatefulWidget {
  const TestimonialsSection({Key? key}) : super(key: key);

  @override
  State<TestimonialsSection> createState() => _TestimonialsSectionState();
}

class _TestimonialsSectionState extends State<TestimonialsSection> {
  late PageController _pageController;
  int _currentPage = 0;

  final testimonials = [
    {
      'name': 'Sarah Musoke',
      'shop': 'Sarah\'s Fashion',
      'rating': 5.0,
      'quote': 'Manira transformed how I sell online. My sales tripled in the first month!',
      'avatar': '👩‍🦰',
    },
    {
      'name': 'John Kawala',
      'shop': 'JK Electronics',
      'rating': 5.0,
      'quote': 'The best platform for WhatsApp commerce. Easy, fast, and reliable.',
      'avatar': '👨‍💼',
    },
    {
      'name': 'Amina Hassan',
      'shop': 'Amina\'s Crafts',
      'rating': 4.8,
      'quote': 'Customers love the seamless shopping experience. Highly recommended!',
      'avatar': '👩‍🦱',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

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
              'What Our Sellers Say',
              style: AppTypography.sectionTitleMedium,
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          SizedBox(
            height: isMobile ? 300 : 250,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (page) {
                setState(() => _currentPage = page);
              },
              itemCount: testimonials.length,
              itemBuilder: (context, index) {
                return FadeInUp(
                  duration: const Duration(milliseconds: 600),
                  child: _TestimonialCard(
                    name: testimonials[index]['name'] as String,
                    shop: testimonials[index]['shop'] as String,
                    rating: testimonials[index]['rating'] as double,
                    quote: testimonials[index]['quote'] as String,
                    avatar: testimonials[index]['avatar'] as String,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Center(
            child: SmoothPageIndicator(
              controller: _pageController,
              count: testimonials.length,
              effect: ExpandingDotsEffect(
                dotColor: AppColors.neutralGray,
                activeDotColor: AppColors.primaryOrange,
                dotHeight: 8,
                dotWidth: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final String name;
  final String shop;
  final double rating;
  final String quote;
  final String avatar;

  const _TestimonialCard({
    Key? key,
    required this.name,
    required this.shop,
    required this.rating,
    required this.quote,
    required this.avatar,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ...List.generate(
                    rating.toInt(),
                    (index) => const Padding(
                      padding: EdgeInsets.only(right: AppSpacing.xs),
                      child: Icon(
                        Icons.star_rounded,
                        color: AppColors.primaryOrange,
                        size: 18,
                      ),
                    ),
                  ),
                  if (rating % 1 != 0)
                    const Padding(
                      padding: EdgeInsets.only(right: AppSpacing.xs),
                      child: Icon(
                        Icons.star_half_rounded,
                        color: AppColors.primaryOrange,
                        size: 18,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                quote,
                style: AppTypography.bodyMedium.copyWith(
                  fontStyle: FontStyle.italic,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                avatar,
                style: const TextStyle(fontSize: 40),
              ),
              const SizedBox(width: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTypography.bodySemibold,
                  ),
                  Text(
                    shop,
                    style: AppTypography.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
