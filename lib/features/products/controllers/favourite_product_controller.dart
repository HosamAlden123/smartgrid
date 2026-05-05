import 'dart:math';

import 'package:get/get.dart';

class FavouriteProductController extends GetxController {
  static FavouriteProductController init(int id, bool isFavourite) {
    if (Get.isRegistered<FavouriteProductController>(tag: id.toString())) {
      return Get.find<FavouriteProductController>(tag: id.toString());
    } else {
      return Get.put(
        FavouriteProductController(isFavourite: isFavourite),
        tag: id.toString(),
      );
    }
  }

  FavouriteProductController({required bool isFavourite}) {
    _isFavourite = isFavourite.obs;
  }
  late RxBool _isFavourite;
  bool get isFavourite => _isFavourite.value;
  set isFavourite(bool value) => _isFavourite.value = value;

  bool _isLoading = false;
  Future<void> changeFavouriteStatus() async {
    if (_isLoading) return;
    _isLoading = true;
    isFavourite = !isFavourite;

    await 1.delay();

    // Failure
    if (Random().nextBool()) {
      isFavourite = !isFavourite;
      Get.snackbar("Failure", " failed message");
    }
    _isLoading = false;
  }
}
