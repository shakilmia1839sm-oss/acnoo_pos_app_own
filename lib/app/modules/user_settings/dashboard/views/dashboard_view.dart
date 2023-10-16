import 'package:electronics_pos/app/modules/home/modules/home_screen/widgets/dashboard_overview.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          child: AcnooDashboardOverview(
            overviewData: {
              "Total Item": 50,
              "Item Category": 20,
              "Stock Value": 55000,
              "Low Stock": 10,
              "Total Sales": 250000,
              "Paid Sale": 120000,
              "Due Sale": 250000 - 120000,
              "Total Purchase": 250000,
              "Paid Purchase": 120000,
              "Due Purchase": 250000 - 120120,
              "Total Profit": 24810,
              "Total Loss": 20850,
              "Total Expense": 85750,
              "Total Income": 135000,
            },
          ),
        ),
      ),
    );
  }
}
