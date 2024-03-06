import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/constants.dart';
import '../controllers/support_helpdesk_controller.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../data/app_info/faq_list_model.dart' as faq;

class SupportHelpdeskView extends StatelessWidget {
  const SupportHelpdeskView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SupportHelpdeskController>(
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Support & Helpdesk'),
            ),
            body: DefaultTabController(
              length: 2,
              child: AcnooScaffoldContainer(
                topBar: TabBar(
                  tabs: [
                    "FAQs",
                    "Tutorials",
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
                  unselectedLabelColor: AcnooAppColors.kParagraphColor,
                ),
                child: TabBarView(
                  children: [
                    __FAQListTab(faqList: controller.faqList),
                    __TutorialsTab(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class __FAQListTab extends StatelessWidget {
  const __FAQListTab({super.key, required this.faqList});
  final List<faq.Faq> faqList;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FAQ',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ).marginOnly(bottom: 16.fHeight(_size)),

              // FAQ List
              ...faqList
                  .map(
                    (faqs) => Padding(
                      padding: EdgeInsets.only(bottom: 16.fHeight(_size)),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: AcnooAppColors.kLine),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ExpansionWidget(
                          titleBuilder: (animationValue, easeInValue,
                                  isExpanded, toggleFunction) =>
                              InkWell(
                            onTap: () => toggleFunction(animated: true),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    faqs.question ?? '',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Icon(
                                  isExpanded
                                      ? UniconsLine.angle_up
                                      : UniconsLine.angle_down,
                                ),
                              ],
                            ),
                          ),
                          content: Text(
                            faqs.answer ?? '',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 13,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList()
            ],
          ),
        );
      },
    );
  }
}

class __TutorialsTab extends StatelessWidget {
  const __TutorialsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return SingleChildScrollView();
      },
    );
  }
}
