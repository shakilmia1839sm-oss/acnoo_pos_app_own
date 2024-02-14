import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/business/sales/sale_loss_profit_model.dart' as slp;

class LossProfitInfoController extends GetxController {
  final ScrollController scrollController = ScrollController();

  late final slp.LossProfit? lossProfit;

  @override
  void onInit() {
    lossProfit = Get.arguments?['data'];
    super.onInit();
  }
}
