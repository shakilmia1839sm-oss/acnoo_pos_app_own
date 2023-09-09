import 'package:electronics_pos/app/modules/quick_access/product/add_new_product/controllers/add_new_product_controller.dart';
import 'package:electronics_pos/app/modules/quick_access/product/add_product_variation/data/product_variation_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddProductVariationController extends GetxController {
  late RxList<ProductVariationModel> productList;
  final TextEditingController productNameController = TextEditingController();
  late Map<String, RxBool?> variationValues;

  void handleAddingNewProduct() {
    ProductVariationModel tempProduct = ProductVariationModel(
      productName: productNameController.text,
      hasSize: variationValues["Size"]!.value,
      hasColor: variationValues["Color"]!.value,
      hasWeight: variationValues["Weight"]!.value,
      hasCapacity: variationValues["Capacity"]!.value,
      hasType: variationValues["Type"]!.value,
      hasWarranty: variationValues["Warranty"]!.value,
      hasModel: variationValues["Model"]!.value,
      hasLowStock: variationValues["LowStock"]!.value,
      hasExpireDate: variationValues["ExpireDate"]!.value,
    );

    productList.add(tempProduct);
  }

  @override
  void onInit() {
    productList = Get.find<AddNewProductController>().productVariationList;
    variationValues = {
      "Size": false.obs,
      "Color": false.obs,
      "Weight": false.obs,
      "Capacity": false.obs,
      "Type": false.obs,
      "Warranty": false.obs,
      "Model": false.obs,
      "Brand": false.obs,
      "Low Stock": false.obs,
      "Expire Date": false.obs,
    };

    print(productList.length);

    super.onInit();
  }
}
