import 'package:flutter/material.dart';

class HomeList extends StatelessWidget {
  final String title;
  final void Function()? onViewMore;
  final Widget child;
  const HomeList({
    super.key,
    required this.title,
    this.onViewMore,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              //TODO - translate
              if (onViewMore != null)
                TextButton(onPressed: onViewMore!, child: Text("See all")),
            ],
          ),
        ),
        child,
      ],
    );
  }
}
