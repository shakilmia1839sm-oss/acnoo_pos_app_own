import 'package:electronics_pos/app/data/products/products/products_model.dart';
import 'package:electronics_pos/app/data/products/products/products_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/category/categories_model.dart';
import '../../../../../data/products/category/categories_repo.dart';

class ProductListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  Map<String, String> popupMenuOptions = {
    "Category List": '/category-list',
    "Brand List": '/brand-list',
    "Unit List": '/unit-list',
    "Warehouse List": "/warehouse-list",
  };

  final productsRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getProductData() async {
    isLoading(true);
    bool complete = await productsRepo.getProductList() &&
        await categoryRepo.getCategoryList();
    complete ? isLoading(false) : isLoading(true);
  }

  late TabController tabController;
  RxList<ProductCategory> productCategory = <ProductCategory>[].obs;

  Map<String, List<Product>> groupedProducts = {};

  void handleGroupingProducts() {
    groupedProducts.clear();
    for (var product in productsRepo.productList) {
      String categoryID = product.productCategoryId?.toString() ?? "0";
      groupedProducts.putIfAbsent(categoryID, () => <Product>[].obs);
      groupedProducts[categoryID]!.add(product);
      update();
    }
  }

  @override
  void onInit() async {
    await getProductData().then((_) {
      productCategory(categoryRepo.categories);

      tabController = TabController(
        length: productCategory.length + 1,
        vsync: this,
      );
      handleGroupingProducts();
      update();
    });

    super.onInit();
  }
}
