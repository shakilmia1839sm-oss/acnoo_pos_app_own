import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/products/products_model.dart'
    as productsModel;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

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
    itemQty(productsRepo.productsModel?.data?.productInfo?.totalQuantity);
    stockValue(
      productsRepo.productsModel?.data?.productInfo?.totalPurchasePrice,
    );
    lowStock(productsRepo.productsModel?.data?.lowStockItem);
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
    await getProductData().then((_) => handleSearch()).then((_) => update());
    super.onInit();
  }

  Future<String?> getPdfStockReport() async => Get.showOverlay(
        asyncFunction: () async => await generateStockReportPdf(
          products: productList,
        ),
        loadingWidget: AcnooLoadingWidget(),
      );

  Future<void> getStockReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateStockReport(productList),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.purchaseReport.tr);
  }
}
