import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/products/products_model.dart';
import '../../../../../data/products/products/products_repo.dart';

class ProductDetailsController extends GetxController {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController purchasePriceController = TextEditingController();
  final TextEditingController salesPriceController = TextEditingController();

  late Product product;
  Map<String, String?>? demoProductDetails;

  final productsRepo = ProductRepoSingleton.instance;

  void assignProduct() {
    int productID = Get.arguments['productID'];
    product = productsRepo.productList
        .firstWhere((element) => element.id == productID);

    num stockValue = ((product.quantity ?? 0) * (product.purchasePrice ?? 0));
    demoProductDetails = {
      "Category": product.productCategory?.name,
      "Brand": product.brand?.name,
      // "Sizes": "30, 31, 32, 35, 38, 40",
      // "Colors": "Black, White, Red",
      "Unit": product.unit?.name,
      "Purchase Price": "\$${product.purchasePrice}",
      "Retail Price": "\$${product.salePrice}",
      "Wholesale Price": "\$${product.wholesalePrice}",
      "Dealer Price": "\$${product.dealerPrice}",
      "Stock Qty": "${product.quantity}",
      "Free Qty": "${product.freeQuantity}",
      "Stock value": "\$${stockValue}",
    };
  }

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
    assignProduct();

    super.onInit();
  }
}
