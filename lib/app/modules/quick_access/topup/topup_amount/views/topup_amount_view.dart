import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/topup_amount_controller.dart';

class TopupAmountView extends GetView<TopupAmountController> {
  const TopupAmountView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TopupAmountView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'TopupAmountView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
