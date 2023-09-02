import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/languages_controller.dart';

class LanguagesView extends GetView<LanguagesController> {
  const LanguagesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Language')),
      body: const Center(
        child: Text(
          'LanguagesView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
