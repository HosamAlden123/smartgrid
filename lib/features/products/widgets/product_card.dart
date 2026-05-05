import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/routes/routes.dart';
import '../../../core/style/repo.dart';
import '../../../core/widgets/media/image.dart';
import '../controllers/favourite_product_controller.dart';
import '../models/product.dart';
import '../product_details/models/nav.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  static const double kCardHeight = 250;

  @override
  Widget build(BuildContext context) {
    FavouriteProductController controller = FavouriteProductController.init(
      product.id,
      product.isFavourite,
    );

    return InkWell(
      onTap: () => Get.toNamed(
        Pages.product.value,
        arguments: ProductDetailsPageNav(product.id),
      ),
      child: Container(
        width: MediaQuery.widthOf(context) * .4,
        height: kCardHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: StyleRepo.grey),
        ),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
                child: Stack(
                  children: [
                    AppImage(path: product.image),
                    PositionedDirectional(
                      end: 0,
                      child: IconButton(
                        onPressed: () => controller.changeFavouriteStatus(),
                        icon: Obx(
                          () => controller.isFavourite
                              ? Icon(Icons.favorite)
                              : Icon(Icons.favorite_border),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Gap(8),
                    Text(
                      product.description ?? "",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Spacer(),
                    Text(
                      "${product.totalPrice} \$",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
