import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/loan_collection_controller.dart';

class LoanCollectionView extends GetView<LoanCollectionController> {
  const LoanCollectionView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LoanCollectionView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'LoanCollectionView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
