import 'package:atlas_icons/atlas_icons.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, Map<String, dynamic>> _settingsList = {
      "Bank Account": {
        "icon": IconlyLight.wallet,
        "color": AcnooAppColors.k06,
        "navigation": "/bank-accounts",
        "tileType": _TileType.route,
      },
      "Notification": {
        "icon": FeatherIcons.bell,
        "color": const Color(0xff1251F5),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "Country": {
        "icon": Icons.flag_outlined,
        "color": const Color(0xff9D31FF),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "Language": {
        "icon": Icons.translate_outlined,
        "color": const Color(0xffFC5D00),
        "navigation": "/languages",
        "tileType": _TileType.route,
      },
      "Business Currency": {
        "icon": Icons.attach_money_outlined,
        "color": const Color(0xff00C84A),
        "navigation": '',
        "tileType": _TileType.util,
      },
      "Date Format": {
        "icon": Icons.calendar_month,
        "color": const Color(0xff00B0D8),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "Transaction": {
        "icon": Atlas.dollar_sign_circle,
        "color": const Color(0xffF60000),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "Invoice Print": {
        "icon": Icons.print_outlined,
        "color": const Color(0xff1251F5),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "Payment Reminder": {
        "icon": MdiIcons.bellRingOutline,
        "color": const Color(0xff9D31FF),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "User Role": {
        "icon": LineAwesomeIcons.user_cog,
        "color": const Color(0xffFC5D00),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "Sales": {
        "icon": FeatherIcons.shoppingCart,
        "color": Color(0xff1251F5),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "Party": {
        "icon": IconlyLight.user,
        "color": const Color(0xff00C84A),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "Item": {
        "icon": FeatherIcons.package,
        "color": const Color(0xff00B0D8),
        "navigation": null,
        "tileType": _TileType.route,
      },
      "Taxes": {
        "icon": IconlyLight.document,
        "color": const Color(0xffFC5D00),
        "navigation": null,
        "tileType": _TileType.route,
      },
    };
    return GetBuilder<SettingsController>(
      init: SettingsController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(title: Text('Settings')),
            floatingActionButton: FloatingActionButton(onPressed: () {
              print(controller.drawerSettings['application']);
            }),
            body: AcnooScaffoldContainer(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(top: 8),
                child: Column(
                  children: _settingsList.entries
                      .map(
                        (navItem) => navItem.value['navigation'] == null
                            ? SizedBox.shrink()
                            : Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: AcnooAppColors.kLine,
                                    ),
                                  ),
                                ),
                                child: ListTile(
                                  onTap: () => switch (navItem.value['tileType'] as _TileType) {
                                    _TileType.util => null,
                                    _ => Get.toNamed(
                                        navItem.value['navigation'],
                                      ),
                                  },
                                  leading: CircleAvatar(
                                    foregroundColor: navItem.value['color'],
                                    backgroundColor: navItem.value['color']?.withOpacity(0.15),
                                    child: Icon(navItem.value['icon']),
                                  ),
                                  title: Text(navItem.key),
                                  titleTextStyle: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      switch (navItem.key.trim().toLowerCase()) {
                                        'date format' => Text('dd/MM/yyyy'),
                                        'business currency' =>

                                          // TODO: [Alif Vaai] Add API data to this dropdown
                                          ObxValue(
                                            (selectedCurrency) => _buildCurrencyDropdown<String?>(
                                              context,
                                              value: selectedCurrency.value,
                                              items: List.generate(
                                                controller.currencies.length,
                                                (index) {
                                                  return DropdownMenuItem<String?>(
                                                    child: SizedBox(
                                                      width: 100,
                                                      child: Text(
                                                        '${controller.currencies[index].isoCode ?? ''} ${controller.currencies[index].symbol ?? ''}',
                                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                                              fontWeight: FontWeight.w500,
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                    value: controller.currencies[index].id?.toString(),
                                                  );
                                                },
                                              ),
                                              onChanged: (value) {
                                                selectedCurrency(value);
                                                controller.handleSavingSettings();
                                              },
                                            ),
                                            controller.selectedCurrency,
                                          ),
                                        _ => SizedBox.shrink(),
                                      },
                                      switch (navItem.key.trim().toLowerCase()) {
                                        ("business currency" || "date format") => SizedBox.shrink(),
                                        _ => Icon(FeatherIcons.chevronRight),
                                      }
                                    ],
                                  ),
                                ),
                              ),
                      )
                      .toList(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCurrencyDropdown<T>(
    BuildContext context, {
    T? value,
    void Function(T? value)? onChanged,
    required List<DropdownMenuItem<T>> items,
  }) {
    return DropdownButton2<T>(
      key: ValueKey('business_currency'),
      hint: Text('Select one'),
      underline: SizedBox.shrink(),
      alignment: AlignmentDirectional.centerEnd,
      style: AcnooDropdownStyle.textStyle,
      iconStyleData: AcnooDropdownStyle.iconStyle,
      dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
      menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
      value: value,
      items: items,
      onChanged: onChanged,
    );
  }
}

enum _TileType { route, util }
