import 'package:flutter/material.dart';

import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../data/user_info/bank_accounts/banks_model.dart';
import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../../../../../../widgets/empty_view.dart';
import '../controllers/bank_accounts_controller.dart';

class BankAccountsView extends StatelessWidget {
  const BankAccountsView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<BankAccountsController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Bank Account'),
              Text(
                controller.isLoading.value
                    ? "${AcnooUtils.businessCurrency}0"
                    : "${AcnooUtils.businessCurrency}${AcnooUtils.numberFormatter(inputNumber: controller.totalBalance.value)}",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16.sp,
                ),
              )
            ],
          ),
          // TODO: Enable this for next version
          /*
          actions: [
            Align(
              alignment: Alignment.center,
              child: InkWell(
                onTap: () => print('object'),
                child: Container(
                  padding: REdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AcnooAppColors.kWhite,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    "Deposit",
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      color: AcnooAppColors.k02,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            Gap(20)
          ],
          */
        ),
        bottomNavigationBar: Container(
          color: AcnooAppColors.kWhite,
          padding: REdgeInsets.symmetric(
            horizontal: _screenXPadding,
            vertical: _screenYPadding,
          ),
          child: TextButton(
            onPressed: () async =>
                await Get.toNamed("/add-bank-account", arguments: {
              "isEditMode": false,
            })?.then(
              (value) => controller.update(),
            ),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text("+ Add Bank"),
          ),
        ),
        body: AcnooScaffoldContainer(
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : controller.bankRepo.bankList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: "No Bank Accounts Found")
                  : ListView.builder(
                      padding: REdgeInsets.symmetric(
                        horizontal: _screenXPadding,
                        vertical: _screenYPadding,
                      ),
                      itemCount: controller.bankRepo.bankList.length,
                      itemBuilder: (context, index) {
                        final bank = controller.bankRepo.bankList[index];
                        return Padding(
                          padding: REdgeInsets.only(bottom: 16),
                          child: InkWell(
                            onTap: () => Get.arguments == null
                                ? null
                                : Get.back(result: bank.id),
                            child: Container(
                              padding: REdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AcnooAppColors.kLine,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      /*
                                      Container(
                                        height: 40.h,
                                        width: 52.w,
                                        decoration: BoxDecoration(
                                          color: Colors.amber,
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                      ),
                                      */
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          RSizedBox(
                                            width:
                                                ScreenUtil().screenWidth * 0.55,
                                            child: Text(
                                              bank.name ?? 'N/A',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 16.sp,
                                              ),
                                            ),
                                          ),
                                          const RSizedBox(height: 4),
                                          Text(
                                            bank.account == null
                                                ? "No account number"
                                                : (bank.account ?? '')
                                                    .replaceRange(
                                                    0,
                                                    (bank.account?.length ??
                                                                0) >
                                                            4
                                                        ? (bank.account
                                                                    ?.length ??
                                                                0) -
                                                            4
                                                        : 0,
                                                    '*' *
                                                        ((bank.account?.length ??
                                                                    0) >
                                                                4
                                                            ? (bank.account
                                                                        ?.length ??
                                                                    0) -
                                                                4
                                                            : 0),
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  PopupMenuButton(
                                    iconSize: 24,
                                    onSelected: (value) async {
                                      switch (value) {
                                        case "View":
                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                                _BankDetails(bankData: bank),
                                          );
                                          break;

                                        case "Edit":
                                          await Get.toNamed("/add-bank-account",
                                              arguments: {
                                                "isEditMode": true,
                                                "editBankValue": bank,
                                              })?.then(
                                            (value) => controller.update(),
                                          );
                                          break;

                                        case "Delete":
                                          showDialog(
                                            context: context,
                                            builder: (popupContext) =>
                                                ShowRemoveAlert(
                                              msg:
                                                  "Are you sure want to delete this bank",
                                              onYes: () => controller
                                                  .deleteBank(bank.id!)
                                                  .then(
                                                    (value) => Navigator.pop(
                                                        popupContext),
                                                  ),
                                              onCancel: () =>
                                                  Navigator.pop(popupContext),
                                            ),
                                          );
                                          break;
                                        default:
                                      }
                                    },
                                    itemBuilder: (context) => [
                                      PopupMenuItem(
                                        // height: 40,
                                        value: "View",
                                        child: Row(
                                          children: [
                                            Icon(
                                              FeatherIcons.eye,
                                              color: AcnooAppColors.kPrimary,
                                            ),
                                            const RSizedBox(width: 8),
                                            Text("View"),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        // height: 40,
                                        value: "Edit",
                                        child: Row(
                                          children: [
                                            Icon(
                                              FeatherIcons.edit3,
                                              color: AcnooAppColors.k09,
                                            ),
                                            const RSizedBox(width: 8),
                                            Text("Edit"),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        // height: 40,
                                        value: "Delete",
                                        child: Row(
                                          children: [
                                            Icon(
                                              FeatherIcons.trash2,
                                              color: AcnooAppColors.k06,
                                            ),
                                            const RSizedBox(width: 8),
                                            Text("Delete"),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
        ),
      ),
    );
  }
}

class _BankDetails extends StatelessWidget {
  const _BankDetails({super.key, required this.bankData});
  final Bank bankData;
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    Map<String, String?> details = {
      "Holder Name": bankData.holder,
      "Bank Name": bankData.name,
      "Account Number": bankData.account,
      "Branch Name": null,
      "Routing/Swift Number": null,
      "Balance": null,
    };
    return Dialog(
      insetPadding: REdgeInsets.symmetric(
        horizontal: _screenXPadding,
        vertical: _screenYPadding,
      ),
      child: Padding(
        padding: REdgeInsets.symmetric(
          horizontal: _screenXPadding,
          vertical: _screenYPadding,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //Dialog Header
            Container(
              padding: REdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AcnooAppColors.k03,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'View Details',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 32.h,
                      width: 32.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AcnooAppColors.kbg3,
                      ),
                      child: Icon(
                        Icons.close,
                        size: 16.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const RSizedBox(height: 8),
            //Bank Details
            ...details.entries
                .map(
                  (bankInfo) => Visibility(
                    visible: bankInfo.value != null,
                    child: AcnooInfoRow(
                      width: 180,
                      title: bankInfo.key,
                      value: bankInfo.value,
                    ),
                  ),
                )
                .toList()
          ],
        ),
      ),
    );
  }
}
