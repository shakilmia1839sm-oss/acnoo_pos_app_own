import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../../../data/products/warehouse/warehouse_product_model.dart'
    as wpm;
import '../../../../../../../data/products/warehouse/warehouse_purchase_model.dart'
    as wPrm;
import '../../../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../../../data/products/warehouse/warehouse_sales_model.dart'
    as wSm;

class WarehouseDetailsController extends GetxController
    with GetTickerProviderStateMixin {
  final warehouseRepo = WarehouseRepository.getInstance();
  int? _warehouseId;
  String warehouseName = Get.parameters['name'] ?? 'N/A';

  List<String> tabs = [...WarehouseDetailsType.values.map((e) => e.label)];
  late final tabController = TabController(
    length: tabs.length,
    vsync: this,
  );
  late final searchFieldController = TextEditingController();

  RxNum totalStockValue = RxNum(0);
  RxNum totalSaleAmount = RxNum(0);
  RxNum totalPurchase = RxNum(0);

  //------------Product List Pagination Properties------------//
  final PagingController<int, wpm.Datum> productPagingController =
      PagingController(firstPageKey: 1);
  bool _isLastProductPage = false;

  Future<List<wpm.Datum>> _getProductData(int pageKey) async {
    wpm.WarehouseProductModel? _result;
    try {
      _result = (await warehouseRepo.getWarehouseDetails(
        _warehouseId!,
        nextPage: pageKey.toString(),
        filter: WarehouseDetailsType.product,
        searchQuery: searchFieldController.text,
      ) as Map<String, dynamic>)['data'] as wpm.WarehouseProductModel?;
      if (_result != null) {
        _isLastProductPage =
            _result.data?.items?.currentPage != _result.data?.items?.lastPage;
        return _result.data?.items?.data ?? [];
      }
    } catch (error) {
      print('Error fetching product list: $error');
    } finally {
      totalStockValue.value = 0;
      if (_result != null) {
        totalStockValue.value = _result.data?.totalValue ?? 0;
      }
    }
    return [];
  }

  Future<void> _productPagination({required int pageKey}) async {
    try {
      final newItems = await _getProductData(pageKey);

      if (_isLastProductPage) {
        final nextPageKey = pageKey + 1;
        productPagingController.appendPage(newItems, nextPageKey);
      } else {
        productPagingController.appendLastPage(newItems);
      }
    } catch (error) {
      productPagingController.error = error;
    }
  }
  //------------Product List Pagination Properties------------//

  //------------Sale List Pagination Properties------------//
  final PagingController<int, wSm.Datum> salePagingController =
      PagingController(firstPageKey: 1);
  bool _isLastSalePage = false;

  Future<List<wSm.Datum>> _getSaleData(int pageKey) async {
    wSm.WarehouseSalesModel? _result;
    try {
      _result = (await warehouseRepo.getWarehouseDetails(
        _warehouseId!,
        filter: WarehouseDetailsType.sale,
        nextPage: pageKey.toString(),
        searchQuery: searchFieldController.text,
      ) as Map<String, dynamic>)['data'] as wSm.WarehouseSalesModel?;
      if (_result != null) {
        _isLastSalePage =
            _result.data?.items?.currentPage != _result.data?.items?.lastPage;
        return _result.data?.items?.data ?? [];
      }
      ;
    } catch (error) {
      print('Error fetching product list: $error');
    } finally {
      totalSaleAmount.value = 0;
      if (_result != null) {
        totalSaleAmount.value = _result.data?.totalSale ?? 0;
      }
    }
    return [];
  }

  Future<void> _salePagination({required int pageKey}) async {
    try {
      final newItems = await _getSaleData(pageKey);

      if (_isLastSalePage) {
        final nextPageKey = pageKey + 1;
        salePagingController.appendPage(newItems, nextPageKey);
      } else {
        salePagingController.appendLastPage(newItems);
      }
    } catch (error) {
      productPagingController.error = error;
    }
  }
  //------------Sale List Pagination Properties------------//

  //------------Purchase List Pagination Properties------------//
  final PagingController<int, wPrm.Datum> purchasePagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPurchasePage = false;

  Future<List<wPrm.Datum>> _getPurchaseData(int pageKey) async {
    wPrm.WarehousePurchaseModel? _result;
    try {
      _result = (await warehouseRepo.getWarehouseDetails(
        _warehouseId!,
        filter: WarehouseDetailsType.purchase,
        nextPage: pageKey.toString(),
        searchQuery: searchFieldController.text,
      ) as Map<String, dynamic>)['data'] as wPrm.WarehousePurchaseModel?;
      if (_result != null) {
        _isLastPurchasePage =
            _result.data?.items?.currentPage != _result.data?.items?.lastPage;
        return _result.data?.items?.data ?? [];
      }
    } catch (error) {
      print('Error fetching product list: $error');
    } finally {
      totalPurchase.value = 0;
      if (_result != null) {
        totalPurchase.value = _result.data?.totalPurchase ?? 0;
      }
    }
    return [];
  }

  Future<void> _purchasePagination({required int pageKey}) async {
    try {
      final newItems = await _getPurchaseData(pageKey);

      if (_isLastPurchasePage) {
        final nextPageKey = pageKey + 1;
        purchasePagingController.appendPage(newItems, nextPageKey);
      } else {
        purchasePagingController.appendLastPage(newItems);
      }
    } catch (error) {
      productPagingController.error = error;
    }
  }
  //------------Purchase List Pagination Properties------------//

  void _initPagingControllers() {
    productPagingController.addPageRequestListener(
      (pageKey) => _productPagination(pageKey: pageKey),
    );
    salePagingController.addPageRequestListener(
      (pageKey) => _salePagination(pageKey: pageKey),
    );
    purchasePagingController.addPageRequestListener(
      (pageKey) => _purchasePagination(pageKey: pageKey),
    );
  }

  @override
  void onInit() async {
    tabController
      ..addListener(() {
        searchFieldController.clear();
        update();
      });
    _warehouseId = int.tryParse(Get.parameters['id']!);

    _initPagingControllers();
    super.onInit();
  }

  // @override
  // void onClose() {
  //   tabController.dispose();
  //   super.onClose();
  // }
}
