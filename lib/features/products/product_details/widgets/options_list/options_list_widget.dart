import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../models/product_options_list.dart';
import 'controller.dart';

class OptionsListWidget extends StatelessWidget {
  final ProductOptionsList productOptionsList;
  final Function(Option option)? onSelectOption;
  const OptionsListWidget({
    super.key,
    required this.productOptionsList,
    this.onSelectOption,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      OptionsListController(productOptionsList: productOptionsList),
      tag: productOptionsList.id,
    );
    return Obx(
      () => RadioGroup<int>(
        groupValue: controller.selectedOption.value,
        onChanged: (value) {
          controller.selectedOption.value = value!;
          onSelectOption?.call(
            productOptionsList.options.firstWhere((e) => e.id == value),
          );
        },
        child: Column(
          children: [
            Text(
              "Size",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Gap(8),
            ...productOptionsList.options.map(
              (option) => RadioListTile(
                value: option.id,
                title: Text("${option.name} ${option.price}"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
