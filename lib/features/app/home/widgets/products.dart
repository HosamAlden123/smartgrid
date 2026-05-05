import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';


import '../../../../core/routes/routes.dart';
import '../../../../core/services/state_management/obs_builder.dart';
import '../../../products/widgets/product_card.dart';
import '../controller.dart';
import 'home_list.dart';

class ProductsList extends GetView<HomePageController> {
  const ProductsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ObsBuilder(
      obs: controller.products,
      loadingBuilder: (context) => Center(child: CircularProgressIndicator()),
      errorBuilder: (context, error) => Text(error),
      builder: (context, products) {
        return HomeList(
          //TODO - translate
          title: "Products",
          onViewMore: () => Get.toNamed(Pages.productsList.value),
          // onViewMore: () => Get.toNamed(Pages.pagination.value),
          child: SizedBox(
            height: ProductCard.kCardHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: products.length,
              separatorBuilder: (_, _) => Gap(12),
              itemBuilder: (context, index) =>
                  ProductCard(product: products[index]),
            ),
          ),
        );
      },
    );
  }
}
