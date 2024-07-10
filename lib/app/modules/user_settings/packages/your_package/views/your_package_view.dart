import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/user_info/subscriptions/plan_history_model.dart'
    as plan;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/your_package_controller.dart';

class YourPackageView extends StatelessWidget {
  const YourPackageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<YourPackageController>(
      init: YourPackageController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text(LangKeys.yourPackage.tr)),
        body: AcnooScaffoldContainer(
          child: controller.isLoading
              ? Center(child: CircularProgressIndicator.adaptive())
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      __BuildPlanStatusWidget(
                        activePlan: controller.planDetails?.activePlan,
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class __BuildPlanStatusWidget extends StatelessWidget {
  const __BuildPlanStatusWidget({
    super.key,
    required this.activePlan,
  });
  final plan.Plan? activePlan;

  double calculatePercentage(DateTime? startDate, DateTime? endDate) {
    if (startDate == null || endDate == null) return 1.00;

    DateTime _now = DateTime.now();

    Duration _totalDuration = endDate.difference(startDate);

    Duration _elapsedTime = _now.difference(startDate);

    double _percentageElapsed =
        (_elapsedTime.inSeconds / _totalDuration.inSeconds);

    return _percentageElapsed.clamp(0.00, 1.00);
  }

  bool _isExpired() {
    return activePlan?.durationTime != null && activePlan!.durationTime! <= 0;
  }

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return Container(
      padding: REdgeInsets.symmetric(
        horizontal: _screenXPadding,
        vertical: _screenYPadding,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            LangKeys.planStatus.tr,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const RSizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircularPercentIndicator(
                radius: 132 / 2,
                lineWidth: 16,
                backgroundColor: AcnooAppColors.kPrimary.withOpacity(0.20),
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: AcnooAppColors.kPrimary,
                center: Text.rich(
                  TextSpan(
                    text: switch (
                        activePlan?.durationType?.trim().toLowerCase()) {
                      'lifetime' => LangKeys.lifeTime.tr,
                      _ => '${activePlan?.durationType} ${LangKeys.left.tr}\n',
                    },
                    style: switch (
                        activePlan?.durationType?.trim().toLowerCase()) {
                      'lifetime' =>
                        Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AcnooAppColors.k02,
                            ),
                      _ => Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AcnooAppColors.kParagraphColor,
                          ),
                    },
                    children: activePlan?.durationType?.trim().toLowerCase() ==
                            'lifetime'
                        ? null
                        : [
                            TextSpan(
                              text: activePlan?.durationTime?.toString(),
                              style: Theme.of(context).textTheme.bodyLarge,
                            )
                          ],
                  ),
                  textAlign: TextAlign.center,
                ),
                percent: calculatePercentage(
                  activePlan?.startedAt,
                  activePlan?.endedAt,
                ),
              ),
              const RSizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Chip(
                    label: Text.rich(
                      TextSpan(
                        text: _isExpired()
                            ? LangKeys.expired.tr
                            : LangKeys.active.tr,
                      ),
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: _isExpired()
                                ? AcnooAppColors.k06
                                : AcnooAppColors.k09,
                          ),
                    ),
                    backgroundColor: AcnooAppColors.k09.withOpacity(0.15),
                  ),
                  Text(
                    '${LangKeys.package.tr}: ${activePlan?.plan?.name}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const RSizedBox(height: 16),
                  Text(
                    '${LangKeys.mobile.tr} + ${LangKeys.desktop.tr}',
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: AcnooAppColors.kParagraphColor),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
