import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ArticleCard extends StatelessWidget {
  const ArticleCard({super.key});
  static const double cardHeight = 300;
  static const double imageRatio = 0.4;
  static const double imageHeight = cardHeight * imageRatio;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: SizedBox(
        height: cardHeight,
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //  Fixed image
              CachedNetworkImage(
                imageUrl:
                    'https://platform.theverge.com/wp-content/uploads/sites/2/2025/09/236648_Ring_Battery_Doorbell_Plus_JTuohy_0012.webp?quality=90&strip=all&crop=0,10.732984293194,100,78.534031413613',
                height: imageHeight,
                width: double.infinity,
                fit: BoxFit.cover,
                progressIndicatorBuilder: (_, __, progress) =>
                    LinearProgressIndicator(value: progress.progress),
                errorWidget: (_, __, ___) => const Icon(Icons.error),
              ),

              // Scrollable content only , to use expanded we need to define a fixed height for the parent
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  child: _newsDescription(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Column _newsDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                "Title",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text("3 hrs ago"),
          ],
        ),
        SizedBox(height: 4),
        Text(
          'some content for full width , some for half width',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 4),
        Text('From: ABC News', maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
    );
  }
}
