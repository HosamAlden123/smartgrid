import 'dart:convert';

class Product {
  int id;
  String name;
  String? description;
  num totalPrice;
  String image;
  num? priceBeforeDiscount;
  bool isFavourite;

  Product({
    required this.id,
    required this.name,
    this.description,
    required this.totalPrice,
    required this.image,
    this.priceBeforeDiscount,
    required this.isFavourite,
  });

  Product copyWith({
    int? id,
    String? name,
    String? description,
    int? totalPrice,
    String? image,
    dynamic priceBeforeDiscount,
    bool? isFavourite,
  }) => Product(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    totalPrice: totalPrice ?? this.totalPrice,
    image: image ?? this.image,
    priceBeforeDiscount: priceBeforeDiscount ?? this.priceBeforeDiscount,
    isFavourite: isFavourite ?? this.isFavourite,
  );

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    totalPrice: json["total_price"],
    image: json["image"],
    priceBeforeDiscount: json["price_before_discount"],
    isFavourite: json['is_favourite'] ?? false,
  );

  // Product.fromJson2(Map<String, dynamic> json) {
  //   id = json["id"];
  //   name = json["name"];
  //   description = json["description"];
  //   totalPrice = json["total_price"];
  //   image = json["image"];
  //   priceBeforeDiscount = json["price_before_discount"];
  // }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "total_price": totalPrice,
    "image": image,
    "price_before_discount": priceBeforeDiscount,
  };
}
