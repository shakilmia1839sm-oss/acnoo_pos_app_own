import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/return_list_controller.dart';

class ReturnListView extends StatelessWidget {
  const ReturnListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReturnListController>(
      init: ReturnListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('ReturnListView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'ReturnListView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
