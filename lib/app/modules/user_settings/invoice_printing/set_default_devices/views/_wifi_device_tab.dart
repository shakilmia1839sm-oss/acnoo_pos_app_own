part of 'set_default_devices_view.dart';

class __WiFievicesTab extends StatelessWidget {
  const __WiFievicesTab({super.key, required this.controller});

  final SetDefaultDevicesController controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // final _size = constraints.biggest;

        return Obx(
          () => controller.demoBluetoothDevices.value.isEmpty
              ? _buildNoDeviceWidget(context)
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        addAutomaticKeepAlives: false,
                        itemCount: controller.demoBluetoothDevices.value.length,
                        padding: REdgeInsets.all(16),
                        itemBuilder: (context, index) {
                          final _device = controller
                              .demoBluetoothDevices.value.entries
                              .toList()[index];

                          return DecoratedBox(
                            decoration: BoxDecoration(
                              border: Border.all(color: AcnooAppColors.kLine),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ListTile(
                              visualDensity: const VisualDensity(
                                horizontal: -4,
                                vertical: -4,
                              ),
                              contentPadding: REdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                              title: Text(_device.value['name']),
                              titleTextStyle: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                              subtitle: Text(_device.key),
                              subtitleTextStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontSize: 14.sp),
                              trailing: _SetDefaultButton(
                                isDefault: _device.value["isDefault"] as bool,
                                onTap: () {
                                  // TODO: Perform other action here to get/set default device
                                  controller.demoBluetoothDevices.value.forEach(
                                    (deviceMac, props) {
                                      if (deviceMac == _device.key) {
                                        props['isDefault'] = true;
                                      } else {
                                        props['isDefault'] = false;
                                      }
                                    },
                                  );
                                  controller.update();
                                },
                              ),
                            ),
                          ).marginOnly(bottom: 16.h);
                        },
                      ),
                    ),

                    // Add New Device Button
                    TextButton(
                      onPressed: () async => await _handleBottomSheet(context),
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text('Add Device'),
                    ).marginSymmetric(horizontal: 20.w, vertical: 16.h)
                  ],
                ),
        );
      },
    );
  }

  Future<void> _handleBottomSheet(BuildContext context) async {
    late final _deviceNameController = TextEditingController();
    late final _deviceIPController = TextEditingController();
    late final _devicePortController = TextEditingController();

    final _result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      ),
      builder: (bsContext) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Headers
          Container(
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AcnooAppColors.kLine,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'Add New Device',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 16.sp,
                        ),
                  ),
                ),
                InkWell(
                  onTap: () => Navigator.pop(bsContext),
                  child: Icon(Icons.close),
                )
              ],
            ),
          ),
          const RSizedBox(height: 8),

          // Add New Device Form
          Form(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Device Name
                TextFormField(
                  keyboardType: TextInputType.name,
                  controller: _deviceNameController,
                  decoration: const InputDecoration(
                    labelText: 'Device Name',
                    hintText: 'Enter device name',
                  ),
                ),
                const RSizedBox(height: 20),

                // Device Ip Address
                TextFormField(
                  controller: _deviceIPController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'IP Address',
                    hintText: 'Enter ip address',
                  ),
                ),
                const RSizedBox(height: 20),

                // Device Port
                TextFormField(
                  controller: _devicePortController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Port',
                    hintText: 'Enter port',
                  ),
                ),
                const RSizedBox(height: 24),

                TextButton(
                  // TODO: Add functionality to add a new device
                  onPressed: () => Navigator.pop(
                    bsContext,
                    _deviceNameController.text,
                  ),
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Connect Device'),
                ),
                SizedBox(height: MediaQuery.of(bsContext).viewInsets.bottom)
              ],
            ),
          ).marginSymmetric(horizontal: 20.w, vertical: 16.h),
        ],
      ),
    );

    if (_result != null && _result is String) {
      return await Future.delayed(
        const Duration(milliseconds: 150),
        () => showScaffoldToast(context: context, message: 'Added ${_result}'),
      );
    }
  }

  Widget _buildNoDeviceWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset('assets/images/acnoo_assets/wifi_device01.svg'),
        const RSizedBox(height: 16),
        Text(
          'No Saved Devices',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
              ),
        ),
        const RSizedBox(height: 8),
        Text(
          'Your have not saved any wifi devices yet',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                color: AcnooAppColors.kParagraphColor,
              ),
        )
      ],
    );
  }
}
