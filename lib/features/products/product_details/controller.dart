import 'package:get/get.dart';

import '../../../core/services/rest_api/api_service.dart';
import '../../../core/services/rest_api/constants/end_points.dart';
import '../../../core/services/rest_api/models/request.dart';
import '../../../core/services/rest_api/models/response_model.dart';
import '../../../core/services/state_management/obs.dart';
import 'models/nav.dart';
import 'models/product_details.dart';

class ProductDetailsPageController extends GetxController {
  final ProductDetailsPageNav nav;

  ProductDetailsPageController({required this.nav});

  @override
  void onInit() {
    fetchDetails();
    super.onInit();
  }

  Obs<ProductDetails> product = Obs(null);

  Future<void> fetchDetails() async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.product(nav.id),
        fromJson: ProductDetails.fromJson,
      ),
    );
    if (response.success) {
      product.data = response.data;
    } else {
      product.error = response.message;
    }
  }

  Future<void> refreshDetails() async {
    product.reset();
    await fetchDetails();
  }
}
