import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';

class AboutUsView extends GetView {
  const AboutUsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('About Us')),
      body: AcnooScaffoldContainer(
          child: Padding(
        padding: REdgeInsets.fromLTRB(24, 24, 32, 0),
        child: Column(
          children: [
            Text(
              'Welcome to our Acnoo ISP management app! We are a team of dedicated developers who are passionate about providing reliable and efficient solutions for managing internet service providers.',
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
            ),
            SizedBox(height: 20.h),
            Text(
              'Our goal is to make it easier for ISPs to manage their network, billing, and customer service operations in one place. We believe that by streamlining these processes, ISPs can improve their overall performance and customer satisfaction.',
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
            ),
            SizedBox(height: 20.h),
            Text(
              'We have years of experience working with ISPs of all sizes, from small local providers to large international corporations. Our team is made up of experts in software development, network engineering, and customer support, who are committed to delivering the best possible experience for our users.',
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
            ),
            SizedBox(height: 16.h),
            Text(
              'At our core, we value transparency, collaboration, and innovation. We strive to maintain open communication with our clients and listen to their feedback, so that we can continue to improve and evolve our product.',
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
            ),
            SizedBox(height: 20.h)
          ],
        ),
      )),
    );
  }
}
