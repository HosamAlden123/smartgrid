import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/pagination/options/list_view.dart';
import '../models/product.dart';
import 'controller.dart';

class ProductsListPage extends GetView<ProductsListPageController> {
  const ProductsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: ListViewPagination.builder(
        tag: "tag",
        // onControllerInit: (paginationController) {
        //   controller.paginationController = paginationController;
        // },
        fetchApi: controller.fetchProducts,
        fromJson: Product.fromJson,
        itemBuilder: (context, index, product) =>
            SizedBox(height: 300, child: Center(child: Text(product.name))),
      ),
    );
  }
}
