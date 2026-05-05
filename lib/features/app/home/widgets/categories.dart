
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';


import '../../../categories/widgets/category_card.dart';
import 'home_list.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeList(
      // title: "categories".tr,
      title: tr("categories"),
      child: SizedBox(
        height: 100,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16),
          itemCount: 8,
          separatorBuilder: (_, _) => Gap(12),
          itemBuilder: (context, index) => CategoryCard(),
        ),
      ),
    );
  }
}
