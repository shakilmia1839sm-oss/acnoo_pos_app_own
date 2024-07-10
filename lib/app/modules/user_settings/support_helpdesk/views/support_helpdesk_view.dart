import 'package:flutter/material.dart';

import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../data/app_info/faq_list_model.dart' as faq;
import '../../../../data/app_info/tutorial_list_model.dart' as tutorial;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/empty_view.dart';
import '../controllers/support_helpdesk_controller.dart';

class SupportHelpdeskView extends StatelessWidget {
  const SupportHelpdeskView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SupportHelpdeskController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.tutorialAndFAQ.tr),
        ),
        body: DefaultTabController(
          length: 2,
          child: AcnooScaffoldContainer(
            topBar: Visibility(
              visible: !controller.isLoading.value,
              child: TabBar(
                tabs: [
                  LangKeys.tutorials.tr, // "Tutorials",
                  LangKeys.faqs.tr // "FAQs",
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
                ? const Center(child: CircularProgressIndicator())
                : TabBarView(
                    children: [
                      __TutorialsTab(tutorialList: controller.tutorialList),
                      __FAQListTab(faqList: controller.faqList),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class __FAQListTab extends StatelessWidget {
  const __FAQListTab({super.key, required this.faqList});
  final List<faq.Faq> faqList;

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return SingleChildScrollView(
      padding: REdgeInsets.symmetric(
        horizontal: _screenXPadding,
        vertical: _screenYPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LangKeys.faq.tr,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ).marginOnly(bottom: 16.h),

          // FAQ List
          ...faqList
              .map(
                (faqs) => Padding(
                  padding: REdgeInsets.only(bottom: 16),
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
                                faqs.question ?? '',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14.sp,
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
                          fontSize: 13.sp,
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
  }
}

class __TutorialsTab extends StatelessWidget {
  const __TutorialsTab({super.key, required this.tutorialList});

  final List<tutorial.Datum> tutorialList;

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return tutorialList.isEmpty
        ? AcnooEmptyScreen(yourMsg: LangKeys.noDataFound.tr)
        : ListView.builder(
            shrinkWrap: true,
            addAutomaticKeepAlives: false,
            padding: REdgeInsets.symmetric(
              horizontal: _screenXPadding,
              vertical: _screenYPadding,
            ),
            itemCount: tutorialList.length,
            itemBuilder: (context, index) {
              final _tutorial = tutorialList[index];

              return InkWell(
                onTap: () => showAdaptiveDialog(
                  context: context,
                  builder: (popupContext) => TutorialVideoPlayer(
                    videoId: _tutorial.video!,
                  ),
                ),
                child: __buildTutorialCard(context, _tutorial).marginOnly(
                  bottom: 24.h,
                ),
              );
            },
          );
  }

  Widget __buildTutorialCard(BuildContext context, tutorial.Datum data) {
    final _imageURL = "https://i.ytimg.com/vi/${data.video}/maxresdefault.jpg";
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
        const RSizedBox(height: 12),
        AspectRatio(
          aspectRatio: 366.w / 180.h,
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage(_imageURL)),
            ),
          ),
        )
      ],
    );
  }
}

class TutorialVideoPlayer extends StatefulWidget {
  const TutorialVideoPlayer({super.key, required this.videoId});

  final String videoId;

  @override
  State<TutorialVideoPlayer> createState() => _TutorialVideoPlayerState();
}

class _TutorialVideoPlayerState extends State<TutorialVideoPlayer> {
  late final _controller = YoutubePlayerController(
    initialVideoId: widget.videoId,
    flags: YoutubePlayerFlags(autoPlay: true),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        AcnooUtils.changeDeviceOrientation(context);
        return true;
      },
      child: Dialog.fullscreen(
        child: YoutubePlayer(
          controller: _controller,
          topActions: [
            const Spacer(),
            IconButton(
              onPressed: () {
                AcnooUtils.changeDeviceOrientation(context);
                Navigator.pop(context);
              },
              iconSize: 16.sp,
              icon: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AcnooAppColors.kWhite,
                ),
                child: Icon(Icons.close, size: 18.sp),
              ),
            )
          ],
        ),
      ),
    );
  }
}
