import 'package:electronics_pos/app/data/products/brands/brands_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/brands/brands_model.dart';

class BrandListController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final brandsRepo = BrandRepositorySingleton.instance;

  RxBool isLoading = false.obs;
  RxList<Brand> brandList = <Brand>[].obs;
  Future<void> getBrands() async {
    isLoading(true);
    brandList.value = await brandsRepo.getBrandList();
    isLoading(false);
    update();
  }

  @override
  void onInit() async {
    await getBrands().then((value) => print('Got Brands'));
    super.onInit();
  }
}
