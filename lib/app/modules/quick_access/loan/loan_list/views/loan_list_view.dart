import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_date_filter_dropdown.dart';
import '../controllers/loan_list_controller.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../../../core/helpers/extensions.dart';

part '../widgets/to_be_collect_tab.dart';

class LoanListView extends StatelessWidget {
  const LoanListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoanListController>(
      init: LoanListController(),
      builder: (controller) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final _size = constraints.biggest;
            return Scaffold(
              appBar: AppBar(
                title: const Text('Loan List'),
                actions: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 16.fWidth(_size),
                      horizontal: 20.fWidth(_size),
                    ),
                    child: AcnooDateFilterDropdown(
                      onChanged: ({fromDate, toDate}) {
                        // controller.fromDate = fromDate;
                        // controller.toDate = toDate;
                        // controller.pagingController.refresh();
                      },
                    ),
                  )
                ],
              ),
              body: DefaultTabController(
                length: 3,
                child: AcnooScaffoldContainer(
                  topBar: Column(
                    children: [
                      // Overview Containers
                      Row(
                        children: [
                          Expanded(
                            child: OverviewContainer(
                              amount: 5000,
                              title: 'Total Loan',
                              bgColor: Color(0xffFFD9D9),
                            ),
                          ),
                          SizedBox(width: 8.fWidth(_size)),
                          Expanded(
                            child: OverviewContainer(
                              amount: 5000,
                              title: 'Paid Loan',
                              bgColor: Color(0xffD7FFEE),
                            ),
                          ),
                          SizedBox(width: 8.fWidth(_size)),
                          Expanded(
                            child: OverviewContainer(
                              amount: 5000,
                              title: 'Due Loan',
                              bgColor: Color(0xffFFECD7),
                            ),
                          ),
                        ],
                      ).marginOnly(
                        top: 20.fHeight(_size),
                        left: 20.fWidth(_size),
                        right: 20.fWidth(_size),
                        bottom: 16.fHeight(_size),
                      ),

                      // Tabbar
                      DecoratedBox(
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
                            "To Be Collect",
                            "Pass",
                            "History",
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
                          onTap: (value) {},
                          unselectedLabelColor: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  ),
                  child: TabBarView(
                    children: [
                      __TBCTab(),
                      __PassTab(),
                      __HistoryTab(),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class __PassTab extends StatelessWidget {
  const __PassTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class __HistoryTab extends StatelessWidget {
  const __HistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
