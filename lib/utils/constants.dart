// lib/utils/constants.dart
import 'package:flutter/material.dart';

// ============= COLORS - Wellness World Branding =============
const Color wellnessGreen = Color(0xFF2E7D32); // Dark green
const Color wellnessLightGreen = Color(0xFF4CAF50); // Light green
const Color wellnessMint = Color(0xFF81C784); // Mint green
const Color wellnessSage = Color(0xFFA5D6A7); // Sage green
const Color wellnessBlue = Color(0xFF0288D1); // Wellness blue
const Color wellnessDark = Color(0xFF1B3B4F); // Dark teal
const Color wellnessDarkLight = Color(0xFF2C4A5E); // Lighter teal
const Color wellnessSlate = Color(0xFF455A64); // Slate gray
const Color wellnessBackground = Color(0xFFF5F9FF); // Light blue background

// Header gradient - Wellness theme
const LinearGradient headerGradient = LinearGradient(
  colors: [Color(0xFFE1F5FE), Color(0xFFC8E6C9)], // Light blue to light green
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

// ============= SITE DATA =============
const String siteName = 'Wellness World';
const String siteTagline = 'Nourish. Glow. Thrive.';
const String contactEmail = 'contact@wellnessworld.com';

// ============= SISTER COMPANIES =============
const List<String> sisterCompanies = [
  'Wellness World',
  'Tech Heaven Stores',
  'Shoespire',
  'ToyVista',
];

// ============= USEFUL LINKS =============
const List<String> usefulLinks = [
  'About Us',
  'Privacy Policy',
  'Terms of Service',
  'FAQ',
  'Disclaimer',
];

// ============= WELLNESS CATEGORIES =============
const List<Map<String, dynamic>> wellnessCategories = [
  {'name': 'Physical Health', 'popular': true},
  {'name': 'Mental Wellness', 'popular': true},
  {'name': 'Holistic & Alternative Health', 'popular': true},
  {'name': 'Nutrition & Diet', 'popular': true},
  {'name': 'Family & Lifestyle Wellness', 'popular': false},
  {'name': 'Home Wellness', 'popular': false},
  {'name': 'Personal Care & Hygiene', 'popular': false},
  {'name': 'Wellness Tech', 'popular': false},
];
