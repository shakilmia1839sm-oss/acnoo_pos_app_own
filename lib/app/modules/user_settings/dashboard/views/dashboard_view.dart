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
          child: AcnooDashboardOverview(),
        ),
      ),
    );
  }
}
