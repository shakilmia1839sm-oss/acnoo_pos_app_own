import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/sms_history_controller.dart';

class SmsHistoryView extends GetView<SmsHistoryController> {
  const SmsHistoryView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('History')),
        body: AcnooScaffoldContainer(
            topBar: Container(
              height: 56.h,
              width: ScreenUtil().screenWidth,
              color: AcnooAppColors.kbg,
              child: TabBar(
                labelColor: AcnooAppColors.kPrimary,
                unselectedLabelColor: AcnooAppColors.k03,
                indicatorColor: Color(0xFF567DF5),
                physics: const BouncingScrollPhysics(),
                tabs: const [
                  Tab(child: Text('SMS')),
                  Tab(child: Text('Transaction'))
                ],
                controller: controller.tabController,
              ),
            ),
            child: TabBarView(
                controller: controller.tabController,
                children: [SMSHistory(), TransactionHistory()])));
  }
}

//-------SMS History tab--------//
class SMSHistory extends StatelessWidget {
  const SMSHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: REdgeInsets.fromLTRB(20, 16, 20, 0),
      itemCount: 5,
      itemBuilder: (context, index) => Container(
        padding: REdgeInsets.fromLTRB(16, 10, 12, 10),
        margin: REdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
            border: Border.all(color: AcnooAppColors.k03.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //Phone Number and Date
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '01733707613',
                  style: AcnooTextStyle.kHeadingText
                      .copyWith(fontSize: 14.sp, color: AcnooAppColors.k02),
                ),
                SizedBox(height: 4.h),
                Text('Date: 10 Jun 2022 - 10:30AM',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 12.sp, color: AcnooAppColors.k03))
              ],
            ),

            //Status & view details
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding:
                          REdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: index % 2 == 0
                              ? const Color(0x567DF4).withOpacity(0.10)
                              : const Color(0xffEE3E3C).withOpacity(0.10),
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(4)),
                      child: Text(
                        index % 2 == 0 ? "Send" : "Failed",
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 10.sp,
                            color: index % 2 == 0
                                ? const Color(0xff567DF4)
                                : const Color(0xffEE3E3C)),
                      ),
                    ),
                    RSizedBox(height: 4),
                    InkResponse(
                      onTap: () =>
                          Get.dialog(ShowSMSDetailsPopup(), arguments: index),
                      child: Text("View Details",
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              decoration: TextDecoration.underline,
                              fontSize: 12.sp,
                              color: AcnooAppColors.k03)),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ShowSMSDetailsPopup extends StatelessWidget {
  const ShowSMSDetailsPopup({super.key});

  @override
  Widget build(BuildContext context) {
    final index = Get.arguments;
    return Dialog(
      insetPadding: REdgeInsets.all(20),
      child: Padding(
        padding: REdgeInsets.fromLTRB(14, 0, 14, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: REdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                  border:
                      Border(bottom: BorderSide(color: AcnooAppColors.kLine))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Details',
                      style: AcnooTextStyle.kHeadingText
                          .copyWith(fontSize: 16, color: AcnooAppColors.k02)),
                  IconButton(
                      onPressed: () => Get.back(),
                      iconSize: 16.sp,
                      icon: CircleAvatar(
                          backgroundColor: AcnooAppColors.kbg,
                          foregroundColor: AcnooAppColors.k02,
                          radius: 16.r,
                          child: Icon(Icons.close)))
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('01733707613',
                    style: AcnooTextStyle.kHeadingText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02)),
                Container(
                  padding: REdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: index % 2 == 0
                          ? const Color(0x567DF4).withOpacity(0.10)
                          : const Color(0xffEE3E3C).withOpacity(0.10),
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(4)),
                  child: Text(
                    index % 2 == 0 ? "Send" : "Failed",
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 10.sp,
                        color: index % 2 == 0
                            ? const Color(0xff567DF4)
                            : const Color(0xffEE3E3C)),
                  ),
                ),
              ],
            ),
            RSizedBox(height: 6),
            RSizedBox(
                width: 290,
                child: Text(
                  'Your Bill  :150,000 I  Pay:120,000 Due:30,000 Thanks',
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
                )),
            RSizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Date: 10 Jun 2022 - 10:30AM ',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 12.sp, color: AcnooAppColors.k03)),
                Text.rich(TextSpan(
                    text: '- Riead store\n',
                    style:
                        AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12.sp),
                    children: [
                      TextSpan(
                          text: '(01855671612)',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 12.sp, color: AcnooAppColors.k03))
                    ]))
              ],
            )
          ],
        ),
      ),
    );
  }
}

//------Transaction History Tab-------//

class TransactionHistory extends StatelessWidget {
  const TransactionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: REdgeInsets.fromLTRB(20, 16, 20, 0),
      itemCount: 5,
      itemBuilder: (context, index) => Container(
        padding: REdgeInsets.fromLTRB(16, 10, 12, 10),
        margin: REdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
            border: Border.all(color: AcnooAppColors.k03.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //Phone Number and Date
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SMS 500',
                  style: AcnooTextStyle.kHeadingText
                      .copyWith(fontSize: 14.sp, color: AcnooAppColors.k02),
                ),
                SizedBox(height: 4.h),
                Text('Date: 10 Jun 2022 - 10:30AM',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 12.sp, color: AcnooAppColors.k03))
              ],
            ),

            //Status & view details
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding:
                          REdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: index % 2 == 0
                              ? const Color(0x567DF4).withOpacity(0.10)
                              : AcnooAppColors.k05.withOpacity(0.10),
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(4)),
                      child: Text(
                        index % 2 == 0 ? "Success" : "Pending",
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 10.sp,
                            color: index % 2 == 0
                                ? const Color(0xff567DF4)
                                : const Color(0xffEE3E3C)),
                      ),
                    ),
                    RSizedBox(height: 4),
                    InkResponse(
                      onTap: () => Get.dialog(ShowTransactionDetailsPopup(),
                          arguments: index),
                      child: Text("View Details",
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              decoration: TextDecoration.underline,
                              fontSize: 12.sp,
                              color: AcnooAppColors.k03)),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ShowTransactionDetailsPopup extends StatelessWidget {
  const ShowTransactionDetailsPopup({super.key});

  @override
  Widget build(BuildContext context) {
    final index = Get.arguments;
    return Dialog(
      insetPadding: REdgeInsets.all(20),
      child: Padding(
        padding: REdgeInsets.fromLTRB(14, 16, 14, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Details',
                    style: AcnooTextStyle.kHeadingText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02)),
                InkWell(
                    radius: 40,
                    onTap: () => Get.close(1),
                    child: Icon(Icons.close, size: 24.sp))
              ],
            ),
            const Divider(),
            SizedBox(height: 4.h),
            Row(
              children: [
                const Expanded(
                    child:
                        TileContainer(title: 'Date', content: '25 Jun 2023')),
                SizedBox(width: 10.w),
                const Expanded(
                  child: TileContainer(
                      title: 'Transaction id', content: 'M265CDF2'),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                const Expanded(
                    child: TileContainer(title: 'Amount', content: '৳150')),
                SizedBox(width: 10.w),
                const Expanded(
                  child:
                      TileContainer(title: 'Payment Method', content: 'bkash'),
                )
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                const Expanded(
                    child: TileContainer(title: 'SMS', content: '500')),
                SizedBox(width: 10.w),
                const Expanded(
                  child: TileContainer(
                      title: 'Phone Number', content: '01855671645'),
                )
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Expanded(
                  child: TileContainer(
                      title: 'Payment status',
                      content: index % 2 == 0 ? 'Success' : 'Pending'),
                ),
                const Expanded(
                  child: SizedBox(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
