import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/products/products_model.dart'
    as productsModel;
import '../../../../../data/products/products/products_repo.dart';

class ProductDetailsController extends GetxController {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController purchasePriceController = TextEditingController();
  final TextEditingController salesPriceController = TextEditingController();

  late productsModel.Product product;
  Map<String, String?> demoProductDetails = {};

  final productsRepo = ProductRepoSingleton.instance;

  void assignProductInfo(productsModel.Product newProduct) {
    num stockValue =
        ((newProduct.quantity ?? 0) * (newProduct.purchasePrice ?? 0));
    demoProductDetails = {
      "Category": newProduct.productCategory?.name,
      "Brand": newProduct.brand?.name,
      // "Sizes": "30, 31, 32, 35, 38, 40",
      // "Colors": "Black, White, Red",
      "Unit": newProduct.unit?.name,
      "Purchase Price": "\$${newProduct.purchasePrice}",
      "Retail Price": "\$${newProduct.salePrice}",
      "Wholesale Price": "\$${newProduct.wholesalePrice}",
      "Dealer Price": "\$${newProduct.dealerPrice}",
      "Stock Qty": "${newProduct.quantity}",
      "Free Qty": "${newProduct.freeQuantity}",
      "Stock value": "\$${stockValue}",
    };
  }

  Future<void> deleteProduct(num productID) async {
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
    var _data = Get.arguments?['product'];
    if (_data != null && _data is productsModel.Product) {
      product = _data;
    }
    assignProductInfo(product);
    super.onInit();
  }
}
