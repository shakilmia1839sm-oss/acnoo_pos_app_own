import 'package:electronics_pos/app/data/business/sales/sale/sales_list_model.dart';
import 'package:electronics_pos/app/data/products/purchase/purchase_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/invoice_print_model.dart' as settings;
import '../../../../data/user_info/user_info_repo.dart';

class InvoicePrintSettingController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

//Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Print Company Info': {
      "Company Name": true.obs,
      "Mobile number": true.obs,
      "Email": true.obs,
      "Address": true.obs,
    },
    'Print Taxes': {
      "Total Item Quantity": true.obs,
      "VAT/GST": true.obs,
    },
    'Action': {
      "Print": true.obs,
      "Pos Print": true.obs,
      "Share": true.obs,
    },
  };


  //--------------API Repos--------------//
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  //--------------API Repos--------------//

  bool fromTransaction = true;
  SaleData? saleInvoice;
  PurchaseData? purchaseInvoice;
  void getData(bool fromTransaction) {
    if (!fromTransaction) return;

    var _data = Get.arguments?['invoiceData'];

    if (_data != null) {
      if (_data is SaleData) {
        saleInvoice = _data;
      } else if (_data is PurchaseData) {
        purchaseInvoice = _data;
      } else {
        return;
      }
    }
  }

  isPurchase(){
    var _data = Get.arguments?['invoiceData'];
    if (_data != null) {
      if (_data is SaleData) {
        return false;
      } else if (_data is PurchaseData) {
        return true;
      } else {
        return;
      }
    }
  }

  @override
  void onInit() {
    fromTransaction = Get.arguments?['fromTransaction'] ?? true;
    getData(fromTransaction);
    super.onInit();
  }
}
