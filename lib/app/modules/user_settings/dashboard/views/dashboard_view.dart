import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../home/modules/home_screen/widgets/dashboard_overview.dart';
import '../../../../widgets/common_widgets.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      init: DashboardController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Dashboard')),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            child: AcnooDashboardOverview(),
          ),
        ),
      ),
    );
  }
}
