import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopapp1/features/products/product_details/widgets/related_products.dart';

import '../../../core/routes/routes.dart';
import '../../../core/services/state_management/obs_builder.dart';
import '../controllers/favourite_product_controller.dart';
import 'controller.dart';
import 'models/nav.dart';
import 'widgets/options_list/options_list_widget.dart';

class ProductPage extends GetView<ProductDetailsPageController> {
  const ProductPage({super.key});

  @override
  String? get tag => (Get.arguments as ProductDetailsPageNav).id.toString();

  @override
  Widget build(BuildContext context) {
    return ObsBuilder(
      obs: controller.product,
      errorBuilder: (context, error) =>
          Scaffold(appBar: AppBar(title: Text("Error"))),
      loadingBuilder: (context) =>
          Scaffold(body: Center(child: CircularProgressIndicator())),
      builder: (context, product) {
        FavouriteProductController favouriteProductController =
            FavouriteProductController.init(product.id, product.isFavourite);

        return Scaffold(
          appBar: AppBar(
            title: Text(controller.nav.id.toString()),
            actions: [
              IconButton(
                onPressed: () =>
                    favouriteProductController.changeFavouriteStatus(),
                icon: Obx(
                  () => favouriteProductController.isFavourite
                      ? Icon(Icons.favorite)
                      : Icon(Icons.favorite_border),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Get.toNamed(
                Pages.product.value,
                preventDuplicates: false,
                arguments: ProductDetailsPageNav(2),
              );
            },
          ),
          body: ListView(
            children: [
              Text(
                product.totalPrice.toString(),
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              RelatedProducts(controllerTag: controller.nav.id.toString()),
              ...product.options.map(
                (optionsList) => OptionsListWidget(
                  productOptionsList: optionsList,
                  onSelectOption: (option) {
                    log(option.name);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
