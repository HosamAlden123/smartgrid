import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key});

  static const double kCardHeight = 100;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: kCardHeight,
      width: MediaQuery.widthOf(context) * .6,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Theme.of(context).primaryColor.withValues(alpha: .15),
      ),
      child: Row(
        spacing: 12,
        children: [
          //TODO - image
          AspectRatio(aspectRatio: 1, child: Placeholder()),
          Expanded(child: Text("Category Name " * 2, maxLines: 2)),
        ],
      ),
    );
  }
}
