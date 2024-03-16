import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/warehouse_details_controller.dart';
import '../../../../../../../widgets/common_widgets.dart';

class WarehouseDetailsView extends StatelessWidget {
  const WarehouseDetailsView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<WarehouseDetailsController>(
      init: WarehouseDetailsController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(
              title: Text(Get.parameters['name'] ?? 'N/A'),
            ),
            body: AcnooScaffoldContainer(
              child: Column(),
            ),
          );
        },
      ),
    );
  }
}
