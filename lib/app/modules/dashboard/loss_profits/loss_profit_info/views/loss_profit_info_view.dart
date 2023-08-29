import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/loss_profit_info_controller.dart';

class LossProfitInfoView extends GetView<LossProfitInfoController> {
  const LossProfitInfoView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LossProfitInfoView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'LossProfitInfoView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
