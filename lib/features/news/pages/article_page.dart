import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/features/news/news_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticlePage extends StatelessWidget {
  const ArticlePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the article passed from the previous screen
    final NewsModel article = Get.arguments;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          //article image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: article.url ?? '${article.hashCode}',
                child: CachedNetworkImage(
                  imageUrl: article.urlToImage ?? '',
                  fit: BoxFit.cover,
                  // This shows WHILE the image is downloading
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  // This shows IF the download fails
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
          ),

          // Article Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.source.name ?? 'Unknown Source',
                    style: TextStyle(
                      color: Colors.blue.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    article.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Published at: ${article.publishedAt.toString().split(' ')[0]}",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                  const Divider(height: 30),
                  Text(
                    article.description ??
                        "No additional description available.",
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    article.content ?? "No additional content available.",
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 40),

                  // 3. Action Button
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        if (article.url != null) {
                          _launchURL(article.url!);
                        } else {
                          Get.snackbar("Error", "Article URL is not available");
                        }
                      },
                      child: Text(
                        "Read Full Article",
                        style: TextStyle(color: Colors.blue.shade700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      Get.snackbar("Error", "Could not open article");
    }
  }
}
