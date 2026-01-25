import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_news_app/features/news/models/news_model.dart';
import 'package:my_news_app/routes/app_routes.dart';
import 'package:timeago/timeago.dart' as timeago;

class ArticleCard extends StatelessWidget {
  final NewsModel article;
  final int index;
  const ArticleCard({required this.index, required this.article, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.toNamed(Routes.ARTICLE_DETAIL, arguments: article);
      },
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: article.url ?? '${article.hashCode}',

              child: CachedNetworkImage(
                imageUrl: article.urlToImage ?? '',
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                progressIndicatorBuilder: (_, __, progress) =>
                    LinearProgressIndicator(value: progress.progress),
                errorWidget: (_, __, ___) => const Icon(Icons.error),
              ),
            ),
            //Scrollable Description
            Expanded(
              flex: 6,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: _newsDescription(),
              ),
            ),

            //to push the soruce to the left bottom
            const Spacer(),

            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Text(
                'From: ${article.source.name}',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF50565B),
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _newsDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                article.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              timeago.format(article.publishedAt),
              style: const TextStyle(fontSize: 11, color: Color(0xFF50565B)),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          index % 7 == 0
              ? (article.content ?? article.description ?? '')
              : article.description ?? '',
          style: const TextStyle(fontSize: 13, color: Color(0xFF5F6368)),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
