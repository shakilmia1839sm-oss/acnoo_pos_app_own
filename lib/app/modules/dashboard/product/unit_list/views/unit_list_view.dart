import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/unit_list_controller.dart';

class UnitListView extends GetView<UnitListController> {
  const UnitListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UnitListView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'UnitListView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
