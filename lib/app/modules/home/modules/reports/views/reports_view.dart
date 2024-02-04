import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../controllers/reports_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';

class ReportsView extends GetView<ReportsController> {
  const ReportsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox(),
        leadingWidth: 20.w,
        title: Text('Reports'),
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          padding: REdgeInsets.all(20),
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              border: Border.all(
                color: AcnooAppColors.kLine,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Column(
              children: List.generate(
                controller.reportItems.length,
                (index) => ExpansionWidget(
                  initiallyExpanded: true,

                  //Report Header
                  titleBuilder: (animationValue, easeInValue, isExpanded,
                          toggleFunction) =>
                      InkWell(
                    onTap: () => toggleFunction(animated: true),
                    child: Container(
                      padding: REdgeInsets.fromLTRB(10, 10, 13, 10),
                      decoration: BoxDecoration(
                        color: AcnooAppColors.kPrimary.withOpacity(0.10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                controller.reportItems[index]['icon'],
                                color: AcnooAppColors.kPrimary,
                              ),
                              RSizedBox.horizontal(12),
                              Text(
                                controller.reportItems[index]['title'],
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            isExpanded
                                ? UniconsLine.angle_down
                                : UniconsLine.angle_right,
                          )
                        ],
                      ),
                    ),
                  ),

                  //Report Sub-Category
                  content: Column(
                    children: List.generate(
                      controller.reportItems[index]['navigations'].length,
                      (navIndex) => Container(
                        padding: REdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 12,
                        ),
                        // decoration: BoxDecoration(
                        //   border: navIndex + 1 ==
                        //           controller
                        //               .reportItems[index]['navigations'].length
                        //       ? null
                        //       : Border(
                        //           bottom: BorderSide(
                        //             color: AcnooAppColors.kLine,
                        //           ),
                        //         ),
                        // ),
                        child: controller.reportItems[index]['navigations']
                                    [navIndex]['title'] ==
                                "Due Report"
                            ? dueReportTile()
                            : InkWell(
                                onTap: () => Get.toNamed(
                                  controller.reportItems[index]['navigations']
                                      [navIndex]['navigation'],
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      controller.reportItems[index]
                                          ['navigations'][navIndex]['title'],
                                      style: AcnooTextStyle.kSubtitleText
                                          .copyWith(fontSize: 15.spMax),
                                    ),
                                    Icon(UniconsLine.angle_right)
                                  ],
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget dueReportTile() {
    List<Map<String, dynamic>> _navList = [
      {'title': 'Due List Report', 'navigation': '/due-list-report'},
      {
        'title': 'Due Collection Report',
        'navigation': '/due-collection-report'
      },
    ];

    return ExpansionWidget(
      titleBuilder: (animationValue, easeInValue, isExpanded, toggleFunction) =>
          InkWell(
        onTap: () => toggleFunction(animated: true),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Due Report',
              style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 15.spMax),
            ),
            Icon(
              isExpanded ? UniconsLine.angle_down : UniconsLine.angle_right,
            )
          ],
        ),
      ),
      content: Column(
        children: List.generate(
          _navList.length,
          (index) {
            final _navItem = _navList[index];

            return Padding(
              padding: EdgeInsets.fromLTRB(8, index == 0 ? 8 : 6, 8, 3),
              child: InkWell(
                onTap: () => Get.toNamed(_navItem['navigation']),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _navItem['title'],
                      style:
                          AcnooTextStyle.kSubtitleText.copyWith(fontSize: 15),
                    ),
                    Icon(UniconsLine.angle_right)
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
