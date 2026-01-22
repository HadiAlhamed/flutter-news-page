import 'package:flutter/material.dart';

class NewsGrid extends StatelessWidget {
  const NewsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      children: const [
        Card(child: Center(child: Text('News Item 1'))),
        Card(child: Center(child: Text('News Item 2'))),
        Card(child: Center(child: Text('News Item 3'))),
        Card(child: Center(child: Text('News Item 4'))),
      ],
    );
  }
}
