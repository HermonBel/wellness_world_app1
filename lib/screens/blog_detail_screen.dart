import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../widgets/header/custom_header.dart';
import '../widgets/footer/custom_footer.dart';
import '../widgets/blogs/blog_card.dart';
import '../models/blog_model.dart';
import '../utils/constants.dart';
import '../utils/blog_data.dart';

class BlogDetailScreen extends StatefulWidget {
  final String blogId;

  const BlogDetailScreen({
    super.key,
    required this.blogId,
  });

  @override
  State<BlogDetailScreen> createState() => _BlogDetailScreenState();
}

class _BlogDetailScreenState extends State<BlogDetailScreen> {
  Blog? _blog;
  List<Blog> _relatedBlogs = [];
  bool _isLoading = true;
  bool _isLoadingRelated = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchBlogDetails();
    _fetchRelatedBlogs();
  }

  Future<void> _fetchBlogDetails() async {
    try {
      final response = await http.get(
        Uri.parse('$blogApiUrl/${widget.blogId}'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        setState(() {
          _blog = Blog.fromJson(jsonData);
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load blog');
      }
    } catch (e) {
      setState(() {
        _error = 'Failed to load blog';
        _isLoading = false;
      });
    }
  }

  Future<void> _fetchRelatedBlogs() async {
    try {
      final response = await http.get(
        Uri.parse(blogApiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> blogsJson = json.decode(response.body);
        final allBlogs = blogsJson.map((json) => Blog.fromJson(json)).toList();

        final related =
            allBlogs.where((b) => b.id != widget.blogId).take(3).toList();

        setState(() {
          _relatedBlogs = related;
          _isLoadingRelated = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoadingRelated = false;
      });
    }
  }

  String _getArticleUrl() {
    if (_blog == null) return '';
    if (_blog!.slug.isNotEmpty) {
      return 'https://wellnessworld.com/blog/${_blog!.slug}';
    }
    return 'https://wellnessworld.com/blog/${_blog!.id}';
  }

  Future<void> _shareToFacebook() async {
    if (_blog == null) return;
    final url = _getArticleUrl();
    final shareUrl =
        'https://www.facebook.com/sharer/sharer.php?u=${Uri.encodeComponent(url)}';

    try {
      if (await canLaunchUrl(Uri.parse(shareUrl))) {
        await launchUrl(Uri.parse(shareUrl),
            mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      _showErrorSnackBar('Could not open Facebook');
    }
  }

  Future<void> _shareToTwitter() async {
    if (_blog == null) return;
    final url = _getArticleUrl();
    final text = 'Check out this article: ${_blog!.title}';
    final shareUrl =
        'https://twitter.com/intent/tweet?text=${Uri.encodeComponent(text)}&url=${Uri.encodeComponent(url)}';

    try {
      if (await canLaunchUrl(Uri.parse(shareUrl))) {
        await launchUrl(Uri.parse(shareUrl),
            mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      _showErrorSnackBar('Could not open Twitter');
    }
  }

  Future<void> _shareViaEmail() async {
    if (_blog == null) return;
    final url = _getArticleUrl();
    final subject = 'Check out this article: ${_blog!.title}';
    final body = 'I thought you might like this article: $url';
    final shareUrl =
        'mailto:?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}';

    try {
      if (await canLaunchUrl(Uri.parse(shareUrl))) {
        await launchUrl(Uri.parse(shareUrl),
            mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      _showErrorSnackBar('Could not open email app');
    }
  }

  Future<void> _copyLink() async {
    final url = _getArticleUrl();
    await Clipboard.setData(ClipboardData(text: url));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Link copied to clipboard!'),
        backgroundColor: wellnessGreen,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _shareToPinterest() async {
    if (_blog == null) return;
    final url = _getArticleUrl();
    final imageUrl = _blog!.imageUrl;
    final description = _blog!.title;
    final shareUrl =
        'https://pinterest.com/pin/create/button/?url=${Uri.encodeComponent(url)}&media=${Uri.encodeComponent(imageUrl)}&description=${Uri.encodeComponent(description)}';

    try {
      if (await canLaunchUrl(Uri.parse(shareUrl))) {
        await launchUrl(Uri.parse(shareUrl),
            mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      _showErrorSnackBar('Could not open Pinterest');
    }
  }

  Future<void> _shareToLinkedIn() async {
    final url = _getArticleUrl();
    final shareUrl =
        'https://www.linkedin.com/sharing/share-offsite/?url=${Uri.encodeComponent(url)}';

    try {
      if (await canLaunchUrl(Uri.parse(shareUrl))) {
        await launchUrl(Uri.parse(shareUrl),
            mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      _showErrorSnackBar('Could not open LinkedIn');
    }
  }

  Future<void> _shareToWhatsApp() async {
    if (_blog == null) return;
    final url = _getArticleUrl();
    final text = 'Check out this article: ${_blog!.title} - $url';
    final shareUrl = 'https://wa.me/?text=${Uri.encodeComponent(text)}';

    try {
      if (await canLaunchUrl(Uri.parse(shareUrl))) {
        await launchUrl(Uri.parse(shareUrl),
            mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      _showErrorSnackBar('Could not open WhatsApp');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  List<Widget> _parseContent(String htmlContent) {
    List<Widget> widgets = [];

    htmlContent = htmlContent
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#039;', "'")
        .replaceAll('&nbsp;', ' ');

    List<String> lines = htmlContent.split('\n');

    for (String line in lines) {
      line = line.trim();
      if (line.isEmpty) continue;

      if (line.contains('<img')) {
        final RegExp srcRegex = RegExp(r'src="([^"]+)"');
        final match = srcRegex.firstMatch(line);
        if (match != null) {
          String imageUrl = match.group(1)!;
          widgets.add(
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    imageUrl,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 250,
                        color: Colors.grey[200],
                        child: const Center(
                          child: Icon(Icons.broken_image,
                              color: Colors.grey, size: 50),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        }
      } else if (line.contains('<h2') && line.contains('<a')) {
        final RegExp linkRegex =
            RegExp(r'<a[^>]*href="([^"]+)"[^>]*>(.*?)</a>');
        final match = linkRegex.firstMatch(line);
        if (match != null) {
          String linkUrl = match.group(1)!;
          String linkText = match.group(2)!.replaceAll(RegExp(r'<[^>]+>'), '');

          widgets.add(
            Padding(
              padding: const EdgeInsets.only(top: 24, bottom: 8),
              child: GestureDetector(
                onTap: () async {
                  if (await canLaunchUrl(Uri.parse(linkUrl))) {
                    launchUrl(Uri.parse(linkUrl));
                  }
                },
                child: Text(
                  linkText,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: wellnessGreen,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          );
        }
      } else if (line.contains('<h2')) {
        String headerText = line.replaceAll(RegExp(r'<[^>]+>'), '').trim();
        if (headerText.isNotEmpty) {
          widgets.add(
            Padding(
              padding: const EdgeInsets.only(top: 24, bottom: 8),
              child: Text(
                headerText,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B3B4F),
                ),
              ),
            ),
          );
        }
      } else if (line.contains('<p') ||
          line.contains('<strong') ||
          line.contains('<em')) {
        String cleanText = line.replaceAll(RegExp(r'<[^>]+>'), '').trim();
        if (cleanText.isNotEmpty) {
          if (cleanText.contains('Age:')) {
            widgets.add(
              Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 12),
                child: Text(
                  cleanText,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: wellnessGreen,
                  ),
                ),
              ),
            );
          } else {
            widgets.add(
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  cleanText,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: Color(0xFF455A64),
                  ),
                ),
              ),
            );
          }
        }
      } else {
        String cleanText = line.replaceAll(RegExp(r'<[^>]+>'), '').trim();
        if (cleanText.isNotEmpty) {
          if (RegExp(r'^\d+\.').hasMatch(cleanText)) {
            widgets.add(
              Padding(
                padding: const EdgeInsets.only(top: 24, bottom: 8),
                child: Text(
                  cleanText,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B3B4F),
                  ),
                ),
              ),
            );
          } else {
            widgets.add(
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  cleanText,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: Color(0xFF455A64),
                  ),
                ),
              ),
            );
          }
        }
      }
    }

    return widgets;
  }

  List<String> _extractTags() {
    return ['#Wellness', '#Health', '#Lifestyle'];
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Column(
          children: [
            CustomHeader(showSearchBar: false),
            Expanded(
              child: Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      );
    }

    if (_error != null || _blog == null) {
      return Scaffold(
        body: Column(
          children: [
            const CustomHeader(showSearchBar: false),
            Expanded(
              child: Center(
                child: Text(_error ?? 'Blog not found'),
              ),
            ),
          ],
        ),
      );
    }

    final blog = _blog!;
    final tags = _extractTags();
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    return Scaffold(
      body: Column(
        children: [
          const CustomHeader(showSearchBar: false),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 900),
                      margin: EdgeInsets.symmetric(
                        horizontal: isDesktop ? 40 : 24,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            blog.title,
                            style: TextStyle(
                              fontSize: isDesktop ? 36 : 28,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1B3B4F),
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Icon(
                                  Icons.calendar_today,
                                  size: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                blog.formattedDate,
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Container(
                                width: 4,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: Colors.grey[400],
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Icon(
                                Icons.access_time,
                                size: 14,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                blog.readTime,
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              blog.imageUrl,
                              height: isDesktop ? 400 : 300,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: isDesktop ? 400 : 300,
                                  color: Colors.grey[200],
                                  child: const Center(
                                    child: Icon(Icons.image_not_supported,
                                        size: 50, color: Colors.grey),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 32),
                          ..._parseContent(blog.content),
                          const SizedBox(height: 32),
                          if (tags.isNotEmpty) ...[
                            const Text(
                              'Article Tags',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B3B4F),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: tags
                                  .map((tag) => Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: wellnessGreen.withOpacity(0.1),
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          border: Border.all(
                                              color: wellnessGreen
                                                  .withOpacity(0.3)),
                                        ),
                                        child: Text(
                                          tag,
                                          style: const TextStyle(
                                            color: wellnessGreen,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ))
                                  .toList(),
                            ),
                          ],
                          const SizedBox(height: 32),
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: wellnessBackground,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                  color: wellnessGreen.withOpacity(0.2)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Share this article',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1B3B4F),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Help others discover this content',
                                  style: TextStyle(
                                    color: Color(0xFF64748B),
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: [
                                      _buildShareButton(
                                        icon: Icons.facebook,
                                        color: const Color(0xFF1877F2),
                                        label: 'Facebook',
                                        onTap: _shareToFacebook,
                                      ),
                                      const SizedBox(width: 12),
                                      _buildShareButton(
                                        icon: Icons.alternate_email,
                                        color: const Color(0xFF1DA1F2),
                                        label: 'Twitter',
                                        onTap: _shareToTwitter,
                                      ),
                                      // const SizedBox(width: 12),
                                      // _buildShareButton(
                                      //   icon: Icons.pinterest,
                                      //   color: const Color(0xFFE60023),
                                      //   label: 'Pinterest',
                                      //   onTap: _shareToPinterest,
                                      // ),
                                      const SizedBox(width: 12),
                                      _buildShareButton(
                                        icon: Icons.email,
                                        color: const Color(0xFFEA4335),
                                        label: 'Email',
                                        onTap: _shareViaEmail,
                                      ),
                                      const SizedBox(width: 12),
                                      _buildShareButton(
                                        icon: Icons.link,
                                        color: wellnessGreen,
                                        label: 'Copy',
                                        onTap: _copyLink,
                                      ),
                                      const SizedBox(width: 12),
                                      _buildShareButton(
                                        icon: Icons.message,
                                        color: const Color(0xFF25D366),
                                        label: 'WhatsApp',
                                        onTap: _shareToWhatsApp,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Related Articles',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1B3B4F),
                                ),
                              ),
                              TextButton(
                                onPressed: () => context.go('/blogs'),
                                style: TextButton.styleFrom(
                                  foregroundColor: wellnessGreen,
                                ),
                                child: const Row(
                                  children: [
                                    Text('View All'),
                                    SizedBox(width: 4),
                                    Icon(Icons.arrow_forward, size: 16),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          if (_isLoadingRelated)
                            const Center(child: CircularProgressIndicator())
                          else if (_relatedBlogs.isNotEmpty)
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _relatedBlogs.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: _buildRelatedBlogCard(
                                      _relatedBlogs[index]),
                                );
                              },
                            ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                  const CustomFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShareButton({
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedBlogCard(Blog blog) {
    return GestureDetector(
      onTap: () {
        context.go('/blogs/${blog.id}');
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(12)),
              child: Image.network(
                blog.imageUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey[200],
                    child: const Center(
                      child: Icon(Icons.image, color: Colors.grey),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      blog.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.calendar_today,
                            size: 10, color: Colors.grey[400]),
                        const SizedBox(width: 4),
                        Text(
                          blog.formattedDate,
                          style:
                              TextStyle(fontSize: 10, color: Colors.grey[500]),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.access_time,
                            size: 10, color: Colors.grey[400]),
                        const SizedBox(width: 4),
                        Text(
                          blog.readTime,
                          style:
                              TextStyle(fontSize: 10, color: Colors.grey[500]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
