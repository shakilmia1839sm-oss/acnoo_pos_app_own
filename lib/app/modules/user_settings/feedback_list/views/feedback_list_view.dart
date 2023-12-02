import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/feedback_list_controller.dart';

class FeedbackListView extends StatelessWidget {
  const FeedbackListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<FeedbackListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('FeedbackListView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'FeedbackListView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
