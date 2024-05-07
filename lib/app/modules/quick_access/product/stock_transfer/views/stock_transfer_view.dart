import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/stock_transfer_controller.dart';

class StockTransferView extends StatelessWidget {
  const StockTransferView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<StockTransferController>(
      init: StockTransferController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('StockTransferView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'StockTransferView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
