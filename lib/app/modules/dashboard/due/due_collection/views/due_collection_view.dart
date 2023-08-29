import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/due_collection_controller.dart';

class DueCollectionView extends GetView<DueCollectionController> {
  const DueCollectionView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DueCollectionView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'DueCollectionView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
