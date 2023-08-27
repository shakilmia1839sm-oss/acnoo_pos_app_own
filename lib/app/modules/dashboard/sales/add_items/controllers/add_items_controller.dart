import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddItemsController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  //Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Items Section': {
      'Item Name': true.obs,
      'Quantity': true.obs,
      "Free Items Quantity": true.obs,
      'Description': false.obs,
    },
    'Items Price': {
      "Sales Price": true.obs,
      "Discount sales price": true.obs,
      "Purchase Price": true.obs,
      " Dealer Price": true.obs,
      "Wholesale Price": true.obs,
      "Tax Rate": true.obs,
    },
  };
}
