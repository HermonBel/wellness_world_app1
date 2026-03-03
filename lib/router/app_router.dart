// lib/router/app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/blogs_screen.dart';
import '../screens/blog_detail_screen.dart';
import '../screens/why_wellness_world_screen.dart';
import '../screens/search_results_screen.dart';
import '../screens/disclaimer_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    // Home Screen
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),

    // Blogs List Screen
    GoRoute(
      path: '/blogs',
      name: 'blogs',
      builder: (context, state) => const BlogsScreen(),
    ),

    // Blog Detail Screen with dynamic ID
    GoRoute(
      path: '/blogs/:id',
      name: 'blogDetail',
      builder: (context, state) {
        final blogId = state.pathParameters['id']!;
        // You'll need to pass the blog object or fetch by ID
        return BlogDetailScreen(blogId: blogId);
      },
    ),

    // Why Wellness World
    GoRoute(
      path: '/why-wellness',
      name: 'whyWellness',
      builder: (context, state) => const WhyWellnessWorldScreen(),
    ),

    // Disclaimer
    GoRoute(
      path: '/disclaimer',
      name: 'disclaimer',
      builder: (context, state) => const DisclaimerScreen(),
    ),

    // Search Results
    GoRoute(
      path: '/search',
      name: 'search',
      builder: (context, state) {
        final query = state.uri.queryParameters['q'] ?? '';
        return SearchResultsScreen(query: query);
      },
    ),
  ],

  // Error handling for 404
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Page not found: ${state.uri}'),
    ),
  ),
);
