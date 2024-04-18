import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/products/products/products_model.dart'
    as productsModel;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../widgets/constants.dart';
import '../../product_list/controllers/product_list_controller.dart';
import '../../../../../../core/helpers/extensions.dart';

class ProductDetailsController extends GetxController {
  late productsModel.Product product;
  Map<String, String?> productDetails = {};

  final productsRepo = ProductRepoSingleton.instance;

  void assignProductInfo(productsModel.Product product) {
    // final _isStandard =
    //     product.productType == productsModel.ProductType.Standard;
    num _totalQty = 0;
    num _freeQty = 0;
    num _totalStockValue = 0;

    if (product.productStocks != null && product.productStocks!.isNotEmpty) {
      product.productStocks?.forEach((_pStock) {
        _totalQty = _totalQty + (_pStock.quantity ?? 0);
        _freeQty = _freeQty + (_pStock.freeQuantity ?? 0);
        _totalStockValue = _totalStockValue +
            ((_pStock.purchasePrice ?? 0) * (_pStock.quantity ?? 0));
      });
    }

    final _newData = {
      "Product Type": product.productType?.name,
      "Brand": product.brand?.name,
      "Model": product.pModel?.name,
      "Product Units": product.unit?.name,
      if (product.expireDate != null)
        "Expire Date": DateFormat('dd/MM/yyyy').format(product.expireDate!),
      "Total Qty": _totalQty.addCommaSeparator,
      "Free Qty": _freeQty.addCommaSeparator,
      "Total Value":
          "${AcnooUtils.businessCurrency}${_totalStockValue.addCommaSeparator}",
    };

    productDetails = _newData;
  }

  Future<void> deleteProduct(num? productID) async {
    if (productID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await productsRepo.deleteProduct(
        productID.toInt(),
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: 'Something went wrong!, please try again.',
      );
    }

    int _statusCode = _result['statusCode'];
    if (_statusCode >= 200 && _statusCode <= 299) {
      await productsRepo.updateProductList().then((_) => _updateDependency());
      return Get.back(closeOverlays: true);
    } else {
      Get.close(1);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? 'Unknown error.',
      );
    }
  }

  Future<void> _getProductById(int? productId) async {
    if (productId == null) return;

    product = productsRepo.productList.firstWhere(
      (element) => element.id == productId,
    );
  }

  //-------Update Dependency--------//
  ProductListController? _productListController;
  void _findDepency() {
    if (Get.isRegistered<ProductListController>()) {
      _productListController = Get.find<ProductListController>();
    } else {
      _productListController =
          Get.put<ProductListController>(ProductListController());
    }
  }

  void _updateDependency() {
    _findDepency();
    if (_productListController != null) {
      _productListController!.handleSearch();
    }
  }

  //-------Update Dependency--------//
  @override
  void onInit() async {
    final _id = Get.arguments?['id'];
    if (_id != null && _id is int) {
      await _getProductById(Get.arguments?['id']);
    }

    final _data = Get.arguments?['product'];
    if (_data != null && _data is productsModel.Product) {
      product = _data;
    }
    assignProductInfo(product);
    super.onInit();
  }
}
