import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/topup_type_controller.dart';

class TopupTypeView extends GetView<TopupTypeController> {
  const TopupTypeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TopupTypeView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'TopupTypeView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
