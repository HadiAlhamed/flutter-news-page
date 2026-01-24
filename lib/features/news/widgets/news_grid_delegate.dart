import 'package:flutter/rendering.dart';

//customGridDelegate -> customGridLayout ->
//customGridLayout has all the logic for positioning the items in the grid
//such as computing max scroll offset, getting geometry for child index, etc.
class NewsGridDelegate extends SliverGridDelegate {
  @override
  SliverGridLayout getLayout(SliverConstraints constraints) {
    return NewsGridLayout(
      crossAxisExtent: constraints.crossAxisExtent,
      itemHeight: 280.0,
    );
  }

  @override
  bool shouldRelayout(NewsGridDelegate oldDelegate) => false;
}

class NewsGridLayout extends SliverGridLayout {
  final double crossAxisExtent;
  final double itemHeight;

  const NewsGridLayout({
    required this.crossAxisExtent,
    required this.itemHeight,
  });

  @override
  double computeMaxScrollOffset(int childCount) {
    if (childCount == 0) return 0.0;

    int fullCycles = childCount ~/ 7;
    int remainder = childCount % 7;

    int totalRows = fullCycles * 4;

    if (remainder > 0) {
      totalRows += 1; // The row for the first item in the cycle
      if (remainder > 1) {
        // Add 1 row for every 2 items left over
        totalRows += (remainder - 1 + 1) ~/ 2;
      }
    }

    return totalRows * itemHeight;
  }

  @override
  SliverGridGeometry getGeometryForChildIndex(int index) {
    //where the work is done
    final int cycleIndex = index % 7;
    final int cycleNumber = index ~/ 7;
    final double startTop = cycleNumber * 4 * itemHeight;

    if (cycleIndex == 0) {
      // Full width item
      return SliverGridGeometry(
        scrollOffset: startTop,
        crossAxisOffset: 0,
        mainAxisExtent: itemHeight,
        crossAxisExtent: crossAxisExtent,
      );
    } else {
      // Half width items
      int subIndex = cycleIndex - 1; // 0 to 5
      int rowInCycle = (subIndex ~/ 2) + 1; // Rows 1, 2, or 3
      int colInRow = subIndex % 2; // Col 0 or 1

      return SliverGridGeometry(
        scrollOffset: startTop + (rowInCycle * itemHeight),
        crossAxisOffset: colInRow * (crossAxisExtent / 2),
        mainAxisExtent: itemHeight,
        crossAxisExtent: crossAxisExtent / 2,
      );
    }
  }

  @override
  int getMinChildIndexForScrollOffset(double scrollOffset) {
    //  Find which row we are on globally
    int rowIndex = (scrollOffset / itemHeight).floor();
    // Find which cycle that row belongs to (Each cycle has 4 rows)
    int cycleNumber = rowIndex ~/ 4;
    int rowInCycle = rowIndex % 4;

    //  Convert row back to a start index
    // A cycle has 7 items. If we are past the first row of a cycle,
    // we multiply rows by 2 (since rows 2,3,4 have 2 items each).
    if (rowInCycle == 0) {
      return cycleNumber * 7;
    } else {
      return (cycleNumber * 7) + 1 + ((rowInCycle - 1) * 2);
    }
  }

  @override
  int getMaxChildIndexForScrollOffset(double scrollOffset) {
    // We do the same as Min, but using .ceil() and adding a buffer
    int rowIndex = (scrollOffset / itemHeight).ceil();
    int cycleNumber = rowIndex ~/ 4;
    int rowInCycle = rowIndex % 4;

    int index;
    if (rowInCycle == 0) {
      index = (cycleNumber * 7);
    } else {
      index = (cycleNumber * 7) + 1 + ((rowInCycle - 1) * 2) + 1;
    }

    // Return index + 1 or 2 to ensure the bottom-most items
    // are fully rendered even if only 1 pixel is visible
    return index + 1;
  }
}
