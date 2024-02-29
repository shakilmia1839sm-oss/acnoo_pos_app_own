import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/expense_list_controller.dart';

class ExpenseListView extends StatelessWidget {
  const ExpenseListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExpenseListController>(
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold();
        },
      ),
    );
  }
}
