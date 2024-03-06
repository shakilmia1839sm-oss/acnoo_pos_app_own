import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../widgets/constants.dart';
import '../../../../widgets/empty_view.dart';
import '../controllers/support_helpdesk_controller.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../data/app_info/faq_list_model.dart' as faq;
import '../../../../data/app_info/tutorial_list_model.dart' as tutorial;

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
                topBar: Visibility(
                  visible: !controller.isLoading.value,
                  child: TabBar(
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
                ),
                child: controller.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : TabBarView(
                        children: [
                          __FAQListTab(faqList: controller.faqList),
                          __TutorialsTab(
                            tutorialList: controller.tutorialList,
                          ),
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
  const __TutorialsTab({super.key, required this.tutorialList});

  final List<tutorial.Datum> tutorialList;

  Future<void> _launchURL(String? tutorialURL) async {
    if (tutorialURL != null && tutorialURL.isNotEmpty) {
      Uri uri = Uri.parse(tutorialURL);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No email address added!',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return tutorialList.isEmpty
            ? AcnooEmptyScreen(yourMsg: 'No data found')
            : ListView.builder(
                shrinkWrap: true,
                addAutomaticKeepAlives: false,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                itemCount: tutorialList.length,
                itemBuilder: (context, index) {
                  final _tutorial = tutorialList[index];

                  return InkWell(
                    onTap: () => _launchURL(_tutorial.video),
                    child: __buildTutorialCard(context, _tutorial).marginOnly(
                      bottom: 24.fHeight(_size),
                    ),
                  );
                },
              );
      },
    );
  }

  Widget __buildTutorialCard(BuildContext context, tutorial.Datum data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          data.title ?? 'N/A',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 12),
        AspectRatio(
          aspectRatio: 366 / 180,
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage(data.thumbnail ?? '')),
            ),
          ),
        )
      ],
    );
  }
}
