import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../controllers/support_helpdesk_controller.dart';

class SupportHelpdeskView extends GetView<SupportHelpdeskController> {
  const SupportHelpdeskView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Support & Helpdesk'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Image.asset(
              'assets/images/acnoo_assets/whatsapp_icon.png',
              height: 32.h,
              width: 32.h,
            ),
          )
        ],
      ),
      body: AcnooScaffoldContainer(
        topBar: DecoratedBox(
          decoration: BoxDecoration(color: AcnooAppColors.kbg),
          child: TabBar(
            controller: controller.tabController,
            labelColor: AcnooAppColors.kPrimary,
            unselectedLabelColor: AcnooAppColors.k03,
            tabs: [
              Tab(text: 'FAQs'),
              Tab(text: 'Tutorials'),
            ],
          ),
        ),
        child: TabBarView(
          controller: controller.tabController,
          children: [
            FAQTab(),
            TutorialsTab(),
          ],
        ),
      ),
    );
  }
}

class FAQTab extends GetView<SupportHelpdeskController> {
  const FAQTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'FAQ',
          style: AcnooTextStyle.kSubtitleText.copyWith(
            fontSize: 18.spMax,
            fontWeight: FontWeight.w600,
          ),
        ).marginOnly(top: 20.h, left: 24.w, right: 24.w, bottom: 0.h),
        Expanded(
          child: ListView.builder(
            padding: REdgeInsets.symmetric(horizontal: 20),
            itemCount: controller.faqs.length,
            itemBuilder: (context, index) => Padding(
              padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
              child: Container(
                padding: REdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: AcnooAppColors.kLine),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ExpansionWidget(
                  titleBuilder: (animationValue, easeInValue, isExpanded,
                          toggleFunction) =>
                      InkWell(
                    onTap: () => toggleFunction(animated: true),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            controller.faqs.keys.toList()[index],
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Icon(isExpanded
                            ? UniconsLine.angle_up
                            : UniconsLine.angle_down),
                      ],
                    ),
                  ),
                  content: Text(
                    controller.faqs.values.toList()[index],
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 13.spMax,
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class TutorialsTab extends StatelessWidget {
  const TutorialsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: REdgeInsets.symmetric(horizontal: 20),
      itemCount: 10,
      itemBuilder: (context, index) => Padding(
        padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How to use Add Sales',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            RSizedBox.vertical(16),
            Container(
              height: 180.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: AssetImage(
                    'assets/images/acnoo_assets/demo_tuts.png',
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
