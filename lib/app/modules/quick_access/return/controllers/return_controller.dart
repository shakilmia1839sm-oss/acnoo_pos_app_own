import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/business/parties/parties_model.dart' as partiesModel;
import '../../../../data/business/parties/parties_repo.dart';
import '../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../data/products/products/products_repo.dart';
import '../../../../data/products/purchase/add_purchase_model.dart';
import '../../../../data/products/purchase/purchase_list_model.dart';

class ReturnController extends GetxController {
  //--------API Repos---------//
  final partiesRepo = PartiesRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;

  //--------API Repos---------//

  SaleData? saleInvoice;
  PurchaseData? purchaseInvoice;

  void getInvData() {
    var _data = Get.arguments?['returnData'];
    if (_data != null) {
      if (_data is SaleData) {
        saleInvoice = _data;
        retriveAddedItems(saleData: _data);
      } else {
        purchaseInvoice = _data;
      }
    }
  }

  //--------Form Controller---------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late final TextEditingController invoiceNoController =
      TextEditingController();
  late final TextEditingController dateController = TextEditingController();
  late final TextEditingController partyListController =
      TextEditingController();

  //--------Form Controller---------//

  //-------Selected Options--------//
  List<partiesModel.Party> customerList = <partiesModel.Party>[];
  Rx<partiesModel.Party?> selectedParty = Rx<partiesModel.Party?>(null);

  void getCustomerList() {
    customerList = partiesRepo.partiesList
        .where((element) => element.partyType != "1")
        .toList();
  }

  RxList<PurchaseItem> addedItems = <PurchaseItem>[].obs;

  int calculateTotalQty() {
    return addedItems.fold(
      0,
      (previousValue, element) => previousValue + int.parse(element.quantity),
    );
  }

  void retriveAddedItems({
    SaleData? saleData,
    PurchaseData? purchaseData,
  }) {
    var _selectedData = saleData ?? purchaseData;
    if (_selectedData is SaleData) {
      for (var _item in _selectedData.saleDetails!) {
        var _d = productRepo.productList
            .firstWhere((element) => element.id == _item.productId);
        //Adding Product to list
        addedItems.add(
          PurchaseItem(
            productId: "${_item.product?.id ?? 0}",
            productName: _item.product?.name ?? '',
            quantity: "${_item.quantity}",
            freeQuantity: "${_item.freeQuantity}",
            purchasePrice: "${_item.purchasePrice}",
            salePrice: "${_item.salePrice}",

            //TODO:Need to fix this after api update
            wholesalePrice: "0", //"${sale}",
            dealerPrice: "0", //"${sale.dealerPrice}",
            serialNo: _item.serialNo,
            discountInPercent: null,
            unit: _d.unit,
          ),
        );
      }
    }
  }

  int paidAmount = 0;
  int dueBalance = 0;
  RxString selectedPayment = RxString('Cash');
  //-------Selected Options--------//

  @override
  void onInit() {
    getInvData();
    super.onInit();
  }
}
