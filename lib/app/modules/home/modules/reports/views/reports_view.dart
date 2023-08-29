import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../controllers/reports_controller.dart';

class ReportsView extends GetView<ReportsController> {
  const ReportsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox(),
        leadingWidth: 24.w,
        title: Text('Reports'),
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          child: Column(
            children: List.generate(
              controller.reportItems.length,
              (index) => Padding(
                padding: REdgeInsets.fromLTRB(
                  24,
                  index == 0 ? 24 : 0,
                  24,
                  index + 1 == controller.reportItems.length ? 0 : 24,
                ),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AcnooAppColors.kLine,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: ExpansionWidget(
                    initiallyExpanded: index == 0 ? true : false,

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
                            Icon(isExpanded
                                ? UniconsLine.angle_down
                                : UniconsLine.angle_right)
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
                          decoration: BoxDecoration(
                            border: navIndex + 1 ==
                                    controller.reportItems[index]['navigations']
                                        .length
                                ? null
                                : Border(
                                    bottom: BorderSide(
                                      color: AcnooAppColors.kLine,
                                    ),
                                  ),
                          ),
                          child: InkWell(
                            onTap: () => Get.toNamed(
                                controller.reportItems[index]['navigations']
                                    [navIndex]['navigation']),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  controller.reportItems[index]['navigations']
                                      [navIndex]['title'],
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
      ),
    );
  }
}
