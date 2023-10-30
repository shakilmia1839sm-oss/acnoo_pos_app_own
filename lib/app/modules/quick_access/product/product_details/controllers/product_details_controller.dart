import 'package:electronics_pos/app/data/products/products/products_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/products/products_repo.dart';

class ProductDetailsController extends GetxController {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController purchasePriceController = TextEditingController();
  final TextEditingController salesPriceController = TextEditingController();

  Product? product;
  Map<String, String?>? demoProductDetails;

  final productsRepo = ProductRepoSingleton.instance;

  Future<void> deleteProduct(int productID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await productsRepo.deleteProduct(productID);
          productsRepo.productList
              .removeWhere((product) => product.id == productID);
        } catch (e) {
          print("Error deleting brand: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    ).then(
      (value) => update(),
    );
  }

  @override
  void onInit() {
    product = Get.arguments['product'];

    if (product != null) {
      int stockValue = ((product?.quantity ?? 0) * (product?.salePrice ?? 0));
      print(stockValue);
      demoProductDetails = {
        "Category": product?.productCategory?.name,
        "Brand": product?.brand?.name,
        // "Sizes": "30, 31, 32, 35, 38, 40",
        // "Colors": "Black, White, Red",
        "Unit": product?.unit?.name,
        "Purchase Price": "\$${product?.purchasePrice}",
        "Sales Price": "\$${product?.salePrice}",
        "In Stock": "${product?.quantity}",
        "Free Qty": "${product?.freeQuantity}",
        "Stock value": "\$${stockValue}",
      };
    }

    super.onInit();
  }
}
