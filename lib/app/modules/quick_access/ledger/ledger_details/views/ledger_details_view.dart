import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/parties/party_ledger_details_model.dart'
    as pldm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/ledger_details_controller.dart';

class LedgerDetailsView extends StatelessWidget {
  const LedgerDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LedgerDetailsController>(
      init: LedgerDetailsController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(
              title: Row(
                children: [
                  AcnooInitialsAvatar(
                    fullName: controller.partyName ?? 'N/A',
                    size: 40,
                    backgroundColor: AcnooAppColors.kWhite,
                    textColor: AcnooAppColors.kPrimary,
                  ),
                  SizedBox(width: 12.fWidth(_size)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        controller.partyName ?? 'N/A',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: AcnooAppColors.kWhite,
                                ),
                      ),
                      Text(
                        LangKeys.ledger.tr,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kWhite,
                            ),
                      ),
                    ],
                  )
                ],
              ),
              actions: [
                Padding(
                  padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      ReportGenBtn.excelIcon(
                        onTap: controller.getLedgerDetailsReportExcel,
                      ),
                      RSizedBox.horizontal(16),
                      ReportGenBtn.pdfIcon(
                        onTap: () async {
                          final _path =
                              await controller.getPdfLedgerDetailsReport();
                          if (_path == null) {
                            return showScaffoldToast(
                              context: context,
                              message:
                                  LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
                            );
                          }
                          await Share.shareXFiles(
                            [XFile(_path)],
                            text: LangKeys.ledgerDetailsReport.tr,
                          );
                        },
                      )

                      /*
                  RSizedBox.horizontal(16),
                  ReportGenBtn.printerIcon()
                  */
                    ],
                  ),
                ),
              ],
            ),
            body: AcnooScaffoldContainer(
              topBar: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Date Filter
                  AcnooTopbarFilter(
                    onSelectDate: (fromDate, toDate) {
                      controller.fromDate = fromDate;
                      controller.toDate = toDate;
                      controller.transactionPaging.refresh();
                    },
                  ),

                  // Overview Containers
                  Obx(
                    () => Row(
                      children: [
                        Expanded(
                          child: OverviewContainer(
                            amount: controller.totalTransaction.value,
                            title: LangKeys.totalTransaction.tr,
                            bgColor: Color(0xffD7FFEE),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OverviewContainer(
                            amount: controller.totalDue.value,
                            title: LangKeys.totalDue.tr,
                            bgColor: Color(0xffFFD9D9),
                          ),
                        ),
                      ],
                    ).marginOnly(left: 20, right: 20, top: 14),
                  ),
                ],
              ),
              child: RefreshIndicator.adaptive(
                onRefresh: () async => await Future.sync(
                  () => controller.transactionPaging.refresh(),
                ),
                child: PagedListView(
                  pagingController: controller.transactionPaging,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  builderDelegate: PagedChildBuilderDelegate<pldm.Transaction>(
                    itemBuilder: (context, item, index) {
                      final _hasReturn =
                          item.transactionable?.returnStatus != null;

                      final _hasDue =
                          (item.transactionable?.payableDueAmount ?? 0) > 0;

                      final _showItem = switch (
                          item.transactionableType?.trim().toLowerCase()) {
                        "paid sale" || "paid purchase" => false,
                        _ => true,
                      };

                      return !_showItem
                          ? SizedBox.shrink()
                          : TransactionOverviewCard(
                              // customerName: _partyName ?? 'N/A',
                              showMultiStatus: true,
                              multiStatus: [
                                item.transactionableType!,
                                !_hasDue ? LangKeys.paid.tr : LangKeys.due.tr,
                                if (_hasReturn)
                                  item.transactionable!.returnStatus!
                                      .displayTag!,
                              ],
                              status: <String, Color>{
                                item.transactionableType!: switch (
                                    item.transactionableType) {
                                  "Sale" ||
                                  "Due Collect" ||
                                  "Installment" =>
                                    AcnooAppColors.k09,
                                  "Due Payment" ||
                                  "Purchase" =>
                                    AcnooAppColors.k05,
                                  _ => Colors.transparent,
                                },
                                LangKeys.paid.tr: AcnooAppColors.k09,
                                LangKeys.due.tr: AcnooAppColors.k05,
                                LangKeys.returns.tr: AcnooAppColors.k07,
                              },
                              invoiceNumber: (item.transactionable?.prefix !=
                                          null &&
                                      item.transactionable?.invoice != null)
                                  ? "${item.transactionable?.prefix}${item.transactionable?.invoice}"
                                  : 'N/A',
                              invoiceDate: item.transactionableDate!,
                              calcValues: <String, num>{
                                LangKeys.total.tr: switch (item.transactionableType
                                    ?.trim()
                                    .toLowerCase()) {
                                  // For Sale & Purchase
                                  "sale" ||
                                  "purchase" =>
                                    item.transactionable?.grandTotal ?? 0,

                                  // For Due Collect/Payment
                                  "due payment" ||
                                  "due collect" =>
                                    item.transactionable?.dueAmount ?? 0,
                                  _ => 0,
                                },
                                LangKeys.paid.tr: switch (item.transactionableType
                                    ?.trim()
                                    .toLowerCase()) {
                                  // For Sale & Purchase
                                  "sale" ||
                                  "purchase" =>
                                    item.transactionable?.paidAmount ?? 0,

                                  // For Due Collect/Payment
                                  "due payment" ||
                                  "due collect" =>
                                    item.transactionable?.amount ?? 0,
                                  _ => 0,
                                },
                                LangKeys.due.tr: switch (item.transactionableType
                                    ?.trim()
                                    .toLowerCase()) {
                                  // For Sale & Purchase
                                  "sale" ||
                                  "purchase" =>
                                    item.transactionable?.dueAmount ?? 0,

                                  // For Due Collect/Payment
                                  "due payment" ||
                                  "due collect" =>
                                    item.transactionable?.remainingDueAmount ??
                                        0,
                                  _ => 0,
                                },
                              },
                              calcValuesStyle: <String, TextStyle?>{
                                LangKeys.due.tr: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w500,
                                    )
                              },
                            );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
