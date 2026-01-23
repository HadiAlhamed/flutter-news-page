import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ArticleCard extends StatelessWidget {
  final int? index;
  const ArticleCard({this.index, super.key});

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
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: _newsDescription(),
              ),
            ),

            //to push the soruce to the left bottom
            const Spacer(),

            const Padding(
              padding: EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Text(
                'From: ABC News',
                style: TextStyle(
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
          children: [
            Expanded(
              child: Text(
                "Title $index",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Text(
              "3 hrs ago",
              style: TextStyle(fontSize: 11, color: Color(0xFF50565B)),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          'some content for full width, some for half width. This will scroll if there is too much text.',
          style: TextStyle(fontSize: 13, color: Color(0xFF5F6368)),
          // We removed maxLines: 1 to allow more text to show if space allows
        ),
      ],
    );
  }
}
