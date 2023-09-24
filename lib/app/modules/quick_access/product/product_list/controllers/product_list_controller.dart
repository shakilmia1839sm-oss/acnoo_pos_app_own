import 'package:electronics_pos/app/data/products/products/products_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  Map<String, String> popupMenuOptions = {
    "Category List": '/category-list',
    "Brand List": '/brand-list',
    "Unit List": '/unit-list',
    "Warehouse List": "/warehouse-list",
  };

  final productsRepo = ProductRepoSingleton.instance;
  RxBool isLoading = false.obs;
  Future<void> getProducts() async {
    isLoading(true);
    bool complete = await productsRepo.getProductList();
    complete ? isLoading(false) : isLoading(true);
  }

  late TabController tabController;
  List<String> demoCategory = [
    "Shoes",
    "Watch",
    "Mobile",
  ];

  @override
  void onInit() async {
    tabController = TabController(length: demoCategory.length + 1, vsync: this);
    await getProducts().then((value) => update());
    super.onInit();
  }
}
