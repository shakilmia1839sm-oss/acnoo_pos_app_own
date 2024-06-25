import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/reports_controller.dart';

class ReportsView extends StatelessWidget {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReportsController>(
      init: ReportsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          leading: SizedBox(),
          leadingWidth: 20,
          title: Text(LangKeys.reports.tr),
        ),
        body: AcnooScaffoldContainer(
          // childBgColor: AcnooAppColors.kbg,
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AcnooAppColors.kWhite,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: controller.reportItems
                      .map((reportItem) => __buildItemRow(
                            context,
                            logoPath: reportItem['icon'],
                            title: reportItem['title'],
                            hasFeature: reportItem["hasFeature"],
                            onTap: () {
                              if (reportItem['navigation'] == null ||
                                  !reportItem["hasFeature"]) {
                                showScaffoldToast(
                                  context: context,
                                  message: 'Comming Soon!',
                                );
                              } else {
                                Get.toNamed(
                                  reportItem['navigation'],
                                  arguments: reportItem['arguments'],
                                );
                              }
                            },
                          ))
                      .toList(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget __buildItemRow(
    BuildContext context, {
    required String logoPath,
    required String title,
    void Function()? onTap,
    bool hasFeature = true,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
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
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(logoPath),
                  const Gap(12),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.k02,
                        ),
                  ),
                ],
              ),
              Icon(
                FeatherIcons.chevronRight,
                size: 20,
                color: AcnooAppColors.kParagraphColor,
              )
            ],
          ),
        ),
      ),
    );
  }
}
