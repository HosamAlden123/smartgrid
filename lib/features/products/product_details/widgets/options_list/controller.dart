import 'package:get/get.dart';

import '../../models/product_options_list.dart';

class OptionsListController extends GetxController {
  final ProductOptionsList productOptionsList;

  OptionsListController({required this.productOptionsList});

  RxInt selectedOption = RxInt(0);

  @override
  void onInit() {
    selectedOption.value = productOptionsList.productOptionsListDefault;
    super.onInit();
  }
}
