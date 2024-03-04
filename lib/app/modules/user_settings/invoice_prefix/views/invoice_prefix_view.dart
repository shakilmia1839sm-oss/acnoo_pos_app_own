import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/invoice_prefix_controller.dart';

class InvoicePrefixView extends GetView<InvoicePrefixController> {
  const InvoicePrefixView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('InvoicePrefixView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'InvoicePrefixView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
