import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InvoicePrintSettingController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
//Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Print Company Info': {
      "Company Name ": true.obs,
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
}
