
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/style/repo.dart';

class BackgroundChart extends StatelessWidget {
  final Widget? widget ;
  final Widget? icon ;
  final String data ;
  final String des ;
  final TextStyle? style ;
  final double? height ;
  const BackgroundChart({super.key,  this.widget, required this.data, required this.des,  this.height, this.icon, this.style});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      width: double.infinity,
      height: height ?? 300,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: StyleRepo.border,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(data,style: style,),
            subtitle: Text(des),
             leading: icon,
          ),
          ?widget,
        ],
      )
    );
  }
}
