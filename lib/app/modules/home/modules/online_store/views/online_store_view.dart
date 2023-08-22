import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/online_store_controller.dart';

class OnlineStoreView extends GetView<OnlineStoreController> {
  const OnlineStoreView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OnlineStoreView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'OnlineStoreView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
