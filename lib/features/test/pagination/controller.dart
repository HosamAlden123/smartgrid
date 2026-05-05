// import 'package:SmartGrid/features/app/home/index.dart';
// import 'package:get/get.dart';
//
// import '../../../core/services/rest_api/api_service.dart';
// import '../../../core/services/rest_api/constants/end_points.dart';
// import '../../../core/services/rest_api/models/request.dart';
// import '../../../core/services/rest_api/models/response_model.dart';
// import '../../../core/services/state_management/obs.dart';
// import '../../products/models/product.dart';
//
// class PaginationTestController extends GetxController {
//   int page = 1;
//
//   @override
//   void onInit() {
//     fetchProducts();
//     super.onInit();
//   }
//
//   Obs<List<HomePage>> products = Obs([]);
//   Obs nextPage = Obs(null);
//
//   Future<void> fetchProducts() async {
//     // await 5.delay();
//     ResponseModel response = await APIService.instance.request(
//       Request(
//         endPoint: EndPoints.products,
//         params: {"page": page},
//         fromJson: Product.fromJson,
//       ),
//     );
//     if (response.success) {
//       if ((response.data as List).isEmpty) {
//         nextPage.data = 0;
//         return;
//       }
//
//       products.data = [...products.data!, ...response.data];
//
//       page++;
//       fetchProducts();
//     } else {
//       if (page == 1) {
//         products.error = response.message;
//       } else {
//         nextPage.error = response.message;
//       }
//     }
//   }
//
//   Future<void> refreshCurrentPage() async {
//     nextPage.reset();
//     await fetchProducts();
//   }
// }
