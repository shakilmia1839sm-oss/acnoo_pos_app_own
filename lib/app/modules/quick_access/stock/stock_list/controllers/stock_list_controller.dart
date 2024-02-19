import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/products_model.dart'
    as productsModel;
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/generate_pdf.dart';

class StockListController extends GetxController {
  final productsRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  final userRepo = UserInfoRepoSingleton.instance;

  //-------Get Product List From Repo------//
  RxBool isLoading = false.obs;
  Future<void> getProductData() async {
    isLoading(true);
    bool complete = await productsRepo.getProductList() &&
        await categoryRepo.getCategoryList();
    complete ? isLoading(false) : isLoading(true);
  }
  //-------Get Product List From Repo------//

  RxNum itemQty = RxNum(0);
  RxNum stockValue = RxNum(0);
  RxNum lowStock = RxNum(0);
  //-------Handle Search & Filter------//
  late final TextEditingController searchController = TextEditingController();
  RxBool foundProduct = RxBool(false);
  RxList<productsModel.Product> productList = RxList(<productsModel.Product>[]);

  Rx<int?> selectedCategoryFilter = Rx<int?>(-1);
  void filterProducts({int? categoryID}) {
    productList.clear();
    if (categoryID == null || categoryID < 0) {
      handleSearch();
    } else {
      productList.clear();
      var _filteredList = productsRepo.productList
          .where(
            (element) => element.productCategoryId == categoryID,
          )
          .toList()
          .reversed
          .toList();

      productList(_filteredList);
    }
  }

  void handleSearch({String? query}) {
    productList.clear();
    bool _filtering = selectedCategoryFilter.value != null &&
        selectedCategoryFilter.value! > 0;

    if (!_filtering && (query == null || query.isEmpty)) {
      // If no category is selected and no query is provided, add all products
      productList.addAll(productsRepo.productList);
      return update();
    }

    String _trimmedQuery = query?.trim().toLowerCase() ?? '';

    var _foundList = productsRepo.productList.where((element) {
      var _categoryFilter = _filtering
          ? element.productCategoryId == selectedCategoryFilter.value
          : true;

      var _nameFilter =
          element.name?.trim().toLowerCase().contains(_trimmedQuery) ?? false;

      var _skuCodeFilter =
          element.skuCode?.trim().toLowerCase().contains(_trimmedQuery) ??
              false;

      var _pModelFilter =
          element.pModel?.name?.trim().toLowerCase().contains(_trimmedQuery) ??
              false;

      return _categoryFilter &&
          (_nameFilter || _skuCodeFilter || _pModelFilter);
    }).toList();

    productList.addAll(_foundList);
    update();
  }
  //-------Handle Search & Filter------//

  @override
  void onInit() async {
    await getProductData().then((_) {
      itemQty(
        productsRepo.productsModel?.data?.productInfo?.first.totalQuantity,
      );
      stockValue(
        productsRepo.productsModel?.data?.productInfo?.first.totalSalePrice,
      );
      lowStock(productsRepo.productsModel?.data?.lowStockItem);
      handleSearch();
    }).then((_) => update());
    super.onInit();
  }

  Future<String?> getPdfStockReport() async {
    List<List<String>> stockReport = [
      [
        'S.L',
        'Name',
        'Category',
        'Sale Price',
        'Purchase Price',
        'Stock Value',
        'Stock',
        'Status'
      ]
    ];

    for (int i = 0; i < productList.length; i++) {
      {
        stockReport.add([
          (i + 1).toString(),
          productList[i].name!,
          productList[i].productCategory!.name!,
          productList[i].salePrice.toString(),
          productList[i].purchasePrice.toString(),
          (productList[i].quantity! * productList[i].purchasePrice!).toString(),
          productList[i].quantity!.toInt().toString(),
          productList[i].quantity!.toInt() == 0 ? "Out Of Stock" : "In Stock"
        ]);
      }
    }
    var _data = await generateStockReportPdf(
      stockReport: stockReport,
      shopname: userRepo.userInfo?.business?.name ?? "N/A",
    );

    return _data;
  }
}
