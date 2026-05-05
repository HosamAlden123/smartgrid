import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

class RestAPIPageController extends GetxController {
  @override
  void onInit() {
    fetchTodos();
    super.onInit();
  }

  Future<void> fetchTodos() async {
    Response response = await Dio().get(
      "https://512310e4-6f1c-4d47-9dcd-bddcb6abed4b.mock.pstmn.io/products",
    );
  }
}
