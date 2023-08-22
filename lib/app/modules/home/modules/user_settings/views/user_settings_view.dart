import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/user_settings_controller.dart';

class UserSettingsView extends GetView<UserSettingsController> {
  const UserSettingsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UserSettingsView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'UserSettingsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
