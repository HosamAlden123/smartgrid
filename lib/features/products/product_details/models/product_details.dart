

import '../../models/product.dart';
import 'product_options_list.dart';

class ProductDetails extends Product {
  List<String> images;
  List<ProductOptionsList> options;

  ProductDetails({
    required super.id,
    required super.name,
    required super.totalPrice,
    required super.image,
    required super.isFavourite,
    super.description,
    super.priceBeforeDiscount,
    required this.images,
    required this.options,
  });

  factory ProductDetails.fromJson(Map<String, dynamic> json) => ProductDetails(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    totalPrice: json["total_price"],
    isFavourite: json['isFavourite'] ?? false,
    image: "",
    images: (json['images'] as List).cast<String>(),
    priceBeforeDiscount: json["price_before_discount"],
    options: List<ProductOptionsList>.from(
      [
        ...json["options"],
        ...json["options"],
      ].map((x) => ProductOptionsList.fromJson(x)),
    ),
  );
}
