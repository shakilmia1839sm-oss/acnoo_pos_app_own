import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../services/language/lang_keys.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/invoice_prefix_controller.dart';

class InvoicePrefixView extends StatelessWidget {
  const InvoicePrefixView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<InvoicePrefixController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.invoicePrefix.tr),
        ),
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(
            horizontal: _screenXPadding,
            vertical: _screenYPadding,
          ),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () async {
              if (controller.formKey.currentState!.validate()) {
                var _status = await controller.handleSavingSettings();

                if (_status == null) {
                  Get.back(closeOverlays: true, result: 'updated');
                  return;
                }

                showScaffoldToast(context: context, message: _status);
              }
            },
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text(
              // 'Save Change',
              LangKeys.saveChanges.tr,
            ),
          ),
        ),
        body: AcnooScaffoldContainer(
          child: Form(
            key: controller.formKey,
            child: SingleChildScrollView(
              padding: REdgeInsets.symmetric(
                horizontal: _screenXPadding,
                vertical: _screenYPadding,
              ),
              child: Column(
                children: [
                  // Sale Prefix
                  __buildCheckboxField(
                    context,
                    enabled: (controller.prefixSettings['sale_invoice_prefix']
                        as bool?),
                    onCheck: (value) {
                      controller.prefixSettings['sale_invoice_prefix'] = value;
                      controller.update();
                    },
                    title: LangKeys.salePrefix.tr, //'Sale Prefix',
                    hintText:
                        LangKeys.enterSalePrefix.tr, //'Enter sale prefix',
                    prefixValue: controller.prefixSettings['sale_prefix'],
                    onPrefixChange: (value) =>
                        controller.prefixSettings['sale_prefix'] = value,
                    fieldValidator: (value) {
                      bool? _isEnabled = (controller
                          .prefixSettings['sale_invoice_prefix'] as bool?);

                      if (_isEnabled != null && _isEnabled) {
                        if (value == null || value.isEmpty) {
                          return LangKeys.pleaseEnterSalePrefix.tr;
                        }
                      }
                      return null;
                    },
                  ).marginOnly(bottom: 16.h),

                  // Purchase Prefix
                  __buildCheckboxField(
                    context,
                    enabled: (controller
                        .prefixSettings['purchase_invoice_prefix'] as bool?),
                    onCheck: (value) {
                      controller.prefixSettings['purchase_invoice_prefix'] =
                          value;
                      controller.update();
                    },
                    title: LangKeys.purchasePrefix.tr, //'Purchase Prefix',
                    hintText: LangKeys
                        .enterPurchasePrefix.tr, //'Enter purchase prefix',
                    prefixValue: controller.prefixSettings['purchase_prefix'],
                    onPrefixChange: (value) {
                      controller.prefixSettings['purchase_prefix'] = value;
                    },
                    fieldValidator: (value) {
                      bool? _isEnabled = (controller
                          .prefixSettings['purchase_invoice_prefix'] as bool?);

                      if (_isEnabled != null && _isEnabled) {
                        if (value == null || value.isEmpty) {
                          return LangKeys.pleaseEnterPurchasePrefix
                              .tr; //'Please enter purchase prefix';
                        }
                      }
                      return null;
                    },
                  ).marginOnly(bottom: 16.h),

                  // Sale Due prefix
                  __buildCheckboxField(
                    context,
                    enabled: (controller
                        .prefixSettings['sale_due_invoice_prefix'] as bool?),
                    onCheck: (value) {
                      controller.prefixSettings['sale_due_invoice_prefix'] =
                          value;
                      controller.update();
                    },
                    title: LangKeys.saleDuePrefix.tr, //'Sale Due Prefix',
                    hintText: LangKeys
                        .enterSaleDuePrefix.tr, //'Enter sale due prefix',
                    prefixValue: controller.prefixSettings['sale_due_prefix'],
                    onPrefixChange: (value) {
                      controller.prefixSettings['sale_due_prefix'] = value;
                    },
                    fieldValidator: (value) {
                      bool? _isEnabled = (controller
                          .prefixSettings['sale_due_invoice_prefix'] as bool?);

                      if (_isEnabled != null && _isEnabled) {
                        if (value == null || value.isEmpty) {
                          return LangKeys.enterSaleDuePrefix
                              .tr; //'Please enter sale due prefix';
                        }
                      }
                      return null;
                    },
                  ).marginOnly(bottom: 16.h),

                  // Purchase Due prefix
                  __buildCheckboxField(
                    context,
                    enabled: (controller
                            .prefixSettings['purchase_due_invoice_prefix']
                        as bool?),
                    onCheck: (value) {
                      controller.prefixSettings['purchase_due_invoice_prefix'] =
                          value;
                      controller.update();
                    },
                    title:
                        LangKeys.purchaseDuePrefix.tr, //'Purchase Due Prefix',
                    hintText: LangKeys.enterPurchaseDuePrefix
                        .tr, //'Enter Purchase due prefix',
                    prefixValue:
                        controller.prefixSettings['purchase_due_prefix'],
                    onPrefixChange: (value) {
                      controller.prefixSettings['purchase_due_prefix'] = value;
                    },
                    fieldValidator: (value) {
                      bool? _isEnabled = (controller
                              .prefixSettings['purchase_due_invoice_prefix']
                          as bool?);

                      if (_isEnabled != null && _isEnabled) {
                        if (value == null || value.isEmpty) {
                          return LangKeys.pleaseEnterPurchaseDuePrefix
                              .tr; //'Please enter purchase due prefix';
                        }
                      }
                      return null;
                    },
                  ).marginOnly(bottom: 16.h),

                  /*
                      // Loan Prefix
                      __buildCheckboxField(
                        context,
                        enabled: (controller
                            .prefixSettings['loan_invoice_prefix'] as bool?),
                        onCheck: (value) {
                          controller.prefixSettings['loan_invoice_prefix'] =
                              value;
                          controller.update();
                        },
                        title: 'Loan Prefix',
                        hintText: 'Enter loan prefix',
                        prefixValue: controller.prefixSettings['loan_prefix'],
                        onPrefixChange: (value) {
                          controller.prefixSettings['loan_prefix'] = value;
                        },
                        fieldValidator: (value) {
                          bool? _isEnabled = (controller
                              .prefixSettings['loan_invoice_prefix'] as bool?);

                          if (_isEnabled != null && _isEnabled) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter loan prefix';
                            }
                          }
                          return null;
                        },
                      ).marginOnly(bottom: 16.fHeight(_size))
                      */

                  // Sale Return prefix
                  __buildCheckboxField(
                    context,
                    enabled: (controller
                        .prefixSettings['sale_return_invoice_prefix'] as bool?),
                    onCheck: (value) {
                      controller.prefixSettings['sale_return_invoice_prefix'] =
                          value;
                      controller.update();
                    },
                    title: LangKeys.saleReturnPrefix.tr, //'Sale Return Prefix',
                    hintText: LangKeys
                        .enterSaleReturnPrefix.tr, //'Enter Sale return prefix',
                    prefixValue:
                        controller.prefixSettings['sale_return_prefix'],
                    onPrefixChange: (value) {
                      controller.prefixSettings['sale_return_prefix'] = value;
                    },
                    fieldValidator: (value) {
                      bool? _isEnabled = (controller
                              .prefixSettings['sale_return_invoice_prefix']
                          as bool?);

                      if (_isEnabled != null && _isEnabled) {
                        if (value == null || value.isEmpty) {
                          return LangKeys.pleaseEnterSaleReturnPrefix
                              .tr; //'Please enter purchase due prefix';
                        }
                      }
                      return null;
                    },
                  ).marginOnly(bottom: 16.h),

                  // Purchase Return prefix
                  __buildCheckboxField(
                    context,
                    enabled: (controller
                            .prefixSettings['purchase_return_invoice_prefix']
                        as bool?),
                    onCheck: (value) {
                      controller.prefixSettings[
                          'purchase_return_invoice_prefix'] = value;
                      controller.update();
                    },
                    title: LangKeys
                        .purchaseReturnPrefix.tr, //'Purchase Return Prefix',
                    hintText: LangKeys.enterPurchaseReturnPrefix
                        .tr, //'Enter Purchase return prefix',
                    prefixValue:
                        controller.prefixSettings['purchase_return_prefix'],
                    onPrefixChange: (value) {
                      controller.prefixSettings['purchase_return_prefix'] =
                          value;
                    },
                    fieldValidator: (value) {
                      bool? _isEnabled = (controller
                              .prefixSettings['purchase_return_invoice_prefix']
                          as bool?);

                      if (_isEnabled != null && _isEnabled) {
                        if (value == null || value.isEmpty) {
                          return LangKeys.pleaseEnterPurchaseReturnPrefix
                              .tr; //'Please enter purchase due prefix';
                        }
                      }
                      return null;
                    },
                  ).marginOnly(bottom: 16.h),

                  // Stock Transfer prefix
                  __buildCheckboxField(
                    context,
                    enabled: (controller
                            .prefixSettings['stock_transfer_invoice_prefix']
                        as bool?),
                    onCheck: (value) {
                      controller
                              .prefixSettings['stock_transfer_invoice_prefix'] =
                          value;
                      controller.update();
                    },
                    title: LangKeys
                        .stockTransferPrefix.tr, //'Stock Transfer Prefix',
                    hintText: LangKeys.enterStockTransferPrefix
                        .tr, //'Enter Stock Transfer prefix',
                    prefixValue:
                        controller.prefixSettings['stock_transfer_prefix'],
                    onPrefixChange: (value) {
                      controller.prefixSettings['stock_transfer_prefix'] =
                          value;
                    },
                    fieldValidator: (value) {
                      bool? _isEnabled = (controller
                              .prefixSettings['stock_transfer_invoice_prefix']
                          as bool?);

                      if (_isEnabled != null && _isEnabled) {
                        if (value == null || value.isEmpty) {
                          return LangKeys.pleaseEnterStockTransferPrefix
                              .tr; //'Please enter purchase due prefix';
                        }
                      }
                      return null;
                    },
                  ).marginOnly(bottom: 16.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget __buildCheckboxField(
    BuildContext context, {
    required bool? enabled,
    required void Function(bool? value)? onCheck,
    required String title,
    String? hintText,
    String? prefixValue,
    void Function(String value)? onPrefixChange,
    String? Function(String? value)? fieldValidator,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => onCheck?.call(enabled != null ? !enabled : null),
              child: Row(
                children: [
                  Checkbox(
                    value: enabled,
                    onChanged: onCheck,
                    visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                  ),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  )
                ],
              ),
            ),
            SizedBox(height: 12.fWidth(_size)),
            TextFormField(
              controller: TextEditingController(
                text: (enabled ?? false)
                    ? prefixValue
                    : DateFormat('ddMMyy').format(DateTime.now()),
              ),
              validator: fieldValidator,
              enabled: enabled,
              decoration: InputDecoration(labelText: title, hintText: hintText),
              onChanged: onPrefixChange,
            )
          ],
        );
      },
    );
  }
}
