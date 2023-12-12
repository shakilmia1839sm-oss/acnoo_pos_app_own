import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'constants.dart';

class AcnooEmptyScreen extends StatelessWidget {
  const AcnooEmptyScreen({Key? key, this.yourMsg}) : super(key: key);

  final String? yourMsg;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        yourMsg ?? '',
        textAlign: TextAlign.center,
        style: AcnooTextStyle.kSubtitleText.copyWith(
          fontSize: 20.sp,
          color: AcnooAppColors.k02,
        ),
      ),
    );

    // Padding(
    //   padding: REdgeInsets.symmetric(horizontal: 46),
    //   child: Column(
    //     mainAxisAlignment: MainAxisAlignment.center,
    //     children: [
    //       // Flexible(
    //       //   child: Container(
    //       //     height: 215.h,
    //       //     margin: REdgeInsets.only(right: 46),
    //       //     decoration: const BoxDecoration(
    //       //       image: DecorationImage(
    //       //         fit: BoxFit.fitHeight,
    //       //         image:
    //       //             AssetImage('assets/images/acnoo_assets/blank_screen.png'),
    //       //       ),
    //       //     ),
    //       //   ),
    //       // ),
    //       // RSizedBox(height: 10),
    //       Text(
    //         yourMsg ?? '',
    //         textAlign: TextAlign.center,
    //         style: AcnooTextStyle.kSubtitleText.copyWith(
    //           fontSize: 20.sp,
    //           color: AcnooAppColors.k02,
    //         ),
    //       )
    //     ],
    //   ),
    // );
  }
}
