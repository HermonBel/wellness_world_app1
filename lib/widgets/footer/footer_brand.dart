// lib/widgets/footer/footer_brand.dart
import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class FooterBrand extends StatelessWidget {
  const FooterBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
// Update logo text
            children: [
              Text(
                'WELLNESS',
                style: TextStyle(
                  color: wellnessGreen,
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                ),
              ),
              Text(
                'WORLD',
                style: TextStyle(
                  color: wellnessBlue,
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                ),
              ),
            ]),
        SizedBox(height: 16),
        Text(
          'Your one-stop shop for toys! We provide the best selection of educational, fun, and trending toys for children of all ages.',
          style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13, height: 1.5),
        ),
      ],
    );
  }
}
