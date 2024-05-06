import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/helpers/extensions.dart';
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
                    fullName: Get.parameters['partyName'] ?? 'N/A',
                    size: 40,
                    backgroundColor: AcnooAppColors.kWhite,
                    textColor: AcnooAppColors.kPrimary,
                  ),
                  SizedBox(width: 12.fWidth(_size)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        Get.parameters['partyName'] ?? 'N/A',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: AcnooAppColors.kWhite,
                                ),
                      ),
                      Text(
                        'Ledger',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kWhite,
                            ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            body: AcnooScaffoldContainer(
              topBar: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AcnooTopbarFilter(),
                  SizedBox(height: 16.fHeight(_size)),
                  Row(
                    children: [
                      Expanded(
                        child: OverviewContainer(
                          amount: 5000,
                          title: 'Total Sale',
                          bgColor: Color(0xffD7FFEE),
                        ),
                      ),
                      SizedBox(width: 10.fWidth(_size)),
                      Expanded(
                        child: OverviewContainer(
                          amount: 5000,
                          title: 'Total Due',
                          bgColor: Color(0xffFFD9D9),
                        ),
                      )
                    ],
                  ).marginSymmetric(horizontal: 20.fWidth(_size))
                ],
              ),
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) => TransactionInfoWidget(
                  status: 'Paid',
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
