import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/parties_list_controller.dart';

class PartiesListView extends GetView<PartiesListController> {
  const PartiesListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PartiesListView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'PartiesListView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
