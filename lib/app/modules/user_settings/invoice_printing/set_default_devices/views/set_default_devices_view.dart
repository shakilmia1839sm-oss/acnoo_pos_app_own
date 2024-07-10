import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/set_default_devices_controller.dart';

part '../widgets/_default_button.dart';
part '_bluetooth_devices_tab.dart';
part '_usb_device_tab.dart';
part '_wifi_device_tab.dart';

class SetDefaultDevicesView extends StatelessWidget {
  const SetDefaultDevicesView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SetDefaultDevicesController>(
      init: SetDefaultDevicesController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.setDefaultDevice.tr),
        ),
        body: DefaultTabController(
          length: 3,
          child: AcnooScaffoldContainer(
            topBar: DecoratedBox(
              decoration: BoxDecoration(
                color: AcnooAppColors.kbg2,
                border: Border(
                  bottom: BorderSide(
                    color: AcnooAppColors.kLine,
                  ),
                ),
              ),
              child: TabBar(
                tabs: [
                  LangKeys.bluetooth.tr,
                  LangKeys.usb.tr,
                  LangKeys.wifi.tr,
                ].map((_tab) => Tab(child: Text(_tab))).toList(),
                labelColor: AcnooAppColors.kPrimary,
                indicator: BoxDecoration(
                  color: AcnooAppColors.kPrimary.withOpacity(0.05),
                  border: Border(
                    bottom: BorderSide(
                      color: AcnooAppColors.kPrimary,
                      width: 1.2,
                    ),
                  ),
                ),
                unselectedLabelColor: AcnooAppColors.kParagraphColor,
              ),
            ),
            child: TabBarView(
              children: [
                __BluetoothDevicesTab(controller: controller),
                __USBDevicesTab(controller: controller),
                __WiFievicesTab(controller: controller),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
