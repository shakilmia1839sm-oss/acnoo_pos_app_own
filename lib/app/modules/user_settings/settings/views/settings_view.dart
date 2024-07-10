import 'package:flutter/material.dart';

import 'package:atlas_icons/atlas_icons.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../data/business/business_settings/business_currency_model.dart'
    as cur;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    // final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    final Map<String, Map<String, dynamic>> _settingsList = {
      // "Bank Account"
      LangKeys.bankAccount: {
        "icon": IconlyLight.wallet,
        "color": AcnooAppColors.k06,
        "navigation": "/bank-accounts",
        "tileType": _TileType.route,
      },
      // "Notification"
      LangKeys.notification: {
        "icon": FeatherIcons.bell,
        "color": const Color(0xff1251F5),
        "navigation": null,
        "tileType": _TileType.route,
      },
      // "Country"
      LangKeys.country: {
        "icon": Icons.flag_outlined,
        "color": const Color(0xff9D31FF),
        "navigation": null,
        "tileType": _TileType.route,
      },
      // "Language"
      LangKeys.language: {
        "icon": Icons.translate_outlined,
        "color": const Color(0xffFC5D00),
        "navigation": "/languages",
        "tileType": _TileType.route,
      },
      // "Currency"
      LangKeys.currency: {
        "icon": Icons.attach_money_outlined,
        "color": const Color(0xff00C84A),
        "navigation": '',
        "tileType": _TileType.util,
      },

      // "Date Format"
      LangKeys.dateFormat: {
        "icon": Icons.calendar_month,
        "color": const Color(0xff00B0D8),
        "navigation": null,
        "tileType": _TileType.route,
      },

      // "Transaction"
      LangKeys.transaction: {
        "icon": Atlas.dollar_sign_circle,
        "color": const Color(0xffF60000),
        "navigation": null,
        "tileType": _TileType.route,
      },

      // "Invoice Print"
      LangKeys.invoicePrint: {
        "icon": Icons.print_outlined,
        "color": const Color(0xff1251F5),
        "navigation": null,
        "tileType": _TileType.route,
      },

      // "Payment Reminder"
      LangKeys.paymentReminder: {
        "icon": MdiIcons.bellRingOutline,
        "color": const Color(0xff9D31FF),
        "navigation": null,
        "tileType": _TileType.route,
      },

      // "User Role"
      LangKeys.userRole: {
        "icon": LineAwesomeIcons.user_cog,
        "color": const Color(0xffFC5D00),
        "navigation": null,
        "tileType": _TileType.route,
      },

      // "Sales"
      LangKeys.sales: {
        "icon": FeatherIcons.shoppingCart,
        "color": Color(0xff1251F5),
        "navigation": null,
        "tileType": _TileType.route,
      },

      // "Party"
      LangKeys.party: {
        "icon": IconlyLight.user,
        "color": const Color(0xff00C84A),
        "navigation": null,
        "tileType": _TileType.route,
      },

      // "Item"
      LangKeys.item: {
        "icon": FeatherIcons.package,
        "color": const Color(0xff00B0D8),
        "navigation": null,
        "tileType": _TileType.route,
      },

      // "Taxes"
      LangKeys.taxes: {
        "icon": IconlyLight.document,
        "color": const Color(0xffFC5D00),
        "navigation": null,
        "tileType": _TileType.route,
      },
    };
    return GetBuilder<SettingsController>(
      init: SettingsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text(LangKeys.settings.tr)),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.only(top: 8),
            child: Column(
              children: _settingsList.entries.map(
                (navItem) {
                  final _isUtil = (navItem.value['tileType'] as _TileType) ==
                      _TileType.util;

                  final _leftFlex = _isUtil ? 5 : 12;
                  final _rightFlex = _isUtil ? 6 : 1;

                  return navItem.value['navigation'] == null
                      ? const SizedBox.shrink()
                      : InkWell(
                          onTap: () async {
                            if (_isUtil) return;

                            await Get.toNamed(
                              navItem.value["navigation"],
                              arguments: navItem.value["arguments"],
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: AcnooAppColors.kLine,
                                ),
                              ),
                            ),
                            padding: REdgeInsets.symmetric(
                              horizontal: _screenXPadding,
                              vertical: 10,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  flex: _leftFlex,
                                  child: Row(
                                    children: [
                                      RSizedBox.square(
                                        child: CircleAvatar(
                                          foregroundColor:
                                              navItem.value['color'],
                                          backgroundColor: navItem
                                              .value['color']
                                              ?.withOpacity(0.15),
                                          child: Icon(navItem.value['icon']),
                                        ),
                                      ),
                                      const RSizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          navItem.key.tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleSmall
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Flexible(
                                  flex: _rightFlex,
                                  child: !_isUtil
                                      ? const Icon(FeatherIcons.chevronRight)
                                      : _buildUtil(
                                          context,
                                          navItem.key,
                                          controller,
                                        ),
                                )
                              ],
                            ),
                          ),
                        );
                },
              ).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUtil(
    BuildContext context,
    String key,
    SettingsController controller,
  ) {
    final _trimmedKey = key.trim().toLowerCase();
    if (_trimmedKey == 'currency') {
      return ObxValue(
        (selectedCurrency) => _buildCurrencyDropdown(
          context,
          value: selectedCurrency.value,
          items: controller.currencies,
          onChanged: (value) {
            selectedCurrency(value);
            controller.handleSavingSettings(
              onError: (error) => showScaffoldToast(
                context: context,
                message: error,
              ),
            );
          },
        ),
        controller.selectedCurrency,
      );
    }

    if (_trimmedKey == 'date format') {
      return Text('dd/MM/yyyy');
    }

    return const SizedBox.shrink();
  }

  Widget _buildCurrencyDropdown(
    BuildContext context, {
    cur.Currencies? value,
    void Function(cur.Currencies? value)? onChanged,
    required List<cur.Currencies?> items,
  }) {
    final _textStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w400,
        );

    final _selectedValue = (value?.isoCode != null && value?.symbol != null)
        ? "${value?.isoCode} ${value?.symbol}"
        : "N/A";

    return DropdownButton2<cur.Currencies?>(
      key: ValueKey('business_currency'),
      underline: SizedBox.shrink(),
      customButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: Text(
              _selectedValue,
              textAlign: TextAlign.end,
              maxLines: 1,
              style: AcnooDropdownStyle.textStyle.copyWith(
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          AcnooDropdownStyle.iconStyle.icon,
        ],
      ),
      alignment: AlignmentDirectional.centerEnd,
      iconStyleData: AcnooDropdownStyle.iconStyle,
      isExpanded: true,
      dropdownStyleData: DropdownStyleData(
        maxHeight: 50 * 10,
        // width: (MediaQuery.of(context).size.width * 0.325).w,
        offset: const Offset(-10, -10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(6)),
      ),
      menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
      isDense: true,
      value: value,
      items: <DropdownMenuItem<cur.Currencies?>>[
        ...items.map(
          (currency) => DropdownMenuItem<cur.Currencies?>(
            key: ValueKey(currency.hashCode.toString()),
            child: Text(
              '${currency?.isoCode ?? 'N/A'} ${currency?.symbol ?? 'N/A'}',
              style: _textStyle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            value: currency,
          ),
        )
      ],
      onChanged: onChanged,
    );
  }
}

enum _TileType { route, util }
