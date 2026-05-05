import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../../core/services/rest_api/api_service.dart';
import '../../../core/services/rest_api/constants/end_points.dart';
import '../../../core/services/rest_api/models/request.dart';
import '../../../core/services/rest_api/models/response_model.dart';


class ProductsListPageController extends GetxController {
  Future<ResponseModel> fetchProducts(int page, CancelToken cancel) async {
    return await APIService.instance.request(
      Request(
        endPoint: EndPoints.products,
        params: {"page": page},
        cancelToken: cancel,
      ),
    );
  }
}
