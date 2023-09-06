import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:electronics_pos/app/widgets/common_widgets.dart';

import '../controllers/topup_controller.dart';

class TopupView extends GetView<TopupController> {
  const TopupView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Top Up'),
        actions: [
          CusomBalanceWidget(balance: 50000000),
        ],
      ),
      body: AcnooScaffoldContainer(
        child: Column(),
      ),
    );
  }
}
