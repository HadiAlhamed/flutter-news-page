import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:task/features/news/news_model.dart';
import 'package:timeago/timeago.dart' as timeago;

class ArticleCard extends StatelessWidget {
  final NewsModel article;
  final int index;
  const ArticleCard({required this.index, required this.article, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl:
                  article.urlToImage ??
                  'https://platform.theverge.com/wp-content/uploads/sites/2/2025/09/236648_Ring_Battery_Doorbell_Plus_JTuohy_0012.webp?quality=90&strip=all&crop=0,10.732984293194,100,78.534031413613',
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
              progressIndicatorBuilder: (_, __, progress) =>
                  LinearProgressIndicator(value: progress.progress),
              errorWidget: (_, __, ___) => const Icon(Icons.error),
            ),
            //Scrollable Description
            Expanded(
              flex: 3,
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
              ? (article.content ?? article.description)
              : article.description,
          style: const TextStyle(fontSize: 13, color: Color(0xFF5F6368)),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
