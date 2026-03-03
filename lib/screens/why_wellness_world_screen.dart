// lib/screens/why_wellness_world_screen.dart
import 'package:flutter/material.dart';
import '../widgets/header/custom_header.dart';
import '../widgets/footer/custom_footer.dart';
import '../utils/constants.dart';

class WhyWellnessWorldScreen extends StatelessWidget {
  const WhyWellnessWorldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomHeader(showSearchBar: false),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  // Main Content Container
                  Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 900),
                      margin: const EdgeInsets.symmetric(horizontal: 40),
                      padding: const EdgeInsets.all(40),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          const Center(
                            child: Text(
                              'Why Wellness World?',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B3B4F),
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          // Decorative underline
                          Center(
                            child: Container(
                              width: 80,
                              height: 4,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [wellnessGreen, wellnessBlue],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),

                          const SizedBox(height: 32),

                          // Content
                          _buildParagraph(const [
                            'Welcome to ',
                            'Wellness World',
                            ' — your trusted destination for premium wellness products. We believe that true wellness encompasses physical health, mental clarity, and emotional balance.',
                          ]),

                          const SizedBox(height: 24),

                          _buildParagraph(const [
                            'At Wellness World, we curate only the highest quality supplements, natural remedies, and wellness tools,  from trusted brands. Our team of wellness experts carefully researches each product to ensure it meets our rigorous standards for purity, potency, and effectiveness.',
                          ]),

                          const SizedBox(height: 24),

                          _buildParagraph(const [
                            'Whether you are looking to boost your immunity, improve your sleep, reduce stress, or enhance your natural beauty. Wellness World provides the resources and products you need to thrive. We are more than a store — we are your partner in wellness.',
                          ]),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 48),

                  // Features Section
                  _buildFeaturesSection(),

                  const SizedBox(height: 48),

                  // Mission Box
                  _buildMissionBox(),

                  const SizedBox(height: 64),

                  const CustomFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParagraph(List<String> parts) {
    final List<TextSpan> spans = [];
    for (var i = 0; i < parts.length; i++) {
      final isHighlight = i % 2 == 1;
      spans.add(TextSpan(
        text: parts[i],
        style: TextStyle(
          fontSize: 16,
          height: 1.6,
          color: isHighlight ? wellnessGreen : const Color(0xFF455A64),
          fontWeight: isHighlight ? FontWeight.w600 : FontWeight.normal,
        ),
      ));
    }

    return RichText(
      text: TextSpan(children: spans),
    );
  }

  Widget _buildFeaturesSection() {
    final features = [
      {
        'icon': Icons.health_and_safety,
        'title': 'Premium Quality',
        'description':
            'We rigorously test all products for purity and potency.',
      },
      {
        'icon': Icons.science,
        'title': 'Science-Backed',
        'description':
            'All supplements are formulated based on scientific research.',
      },
      {
        'icon': Icons.eco,
        'title': 'Natural Ingredients',
        'description':
            'We prioritize products with clean, natural ingredients.',
      },
      {
        'icon': Icons.support_agent,
        'title': 'Expert Support',
        'description': 'Our wellness experts are here to guide your journey.',
      },
    ];

    return Container(
      width: double.infinity,
      color: wellnessBackground,
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 40),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Why choose Wellness World?",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B3B4F),
                ),
              ),
              const SizedBox(height: 32),
              ...features.map((f) => Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: wellnessLightGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child:
                              Icon(f['icon'] as IconData, color: wellnessGreen),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                f['title'] as String,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1B3B4F),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                f['description'] as String,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMissionBox() {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 900),
        margin: const EdgeInsets.symmetric(horizontal: 40),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              wellnessGreen.withOpacity(0.1),
              wellnessBlue.withOpacity(0.1)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: wellnessGreen.withOpacity(0.3)),
        ),
        child: const Text(
          'At Wellness World, our mission is simple: to make premium wellness accessible to everyone. We believe that taking care of your health should be a joyful journey, not a chore. Whether you are just starting your wellness journey or are a seasoned health enthusiast, Wellness World is here to support you every step of the way.',
          style: TextStyle(
            fontSize: 18,
            height: 1.6,
            color: Color(0xFF2C4A5E),
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
