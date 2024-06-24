import 'package:electronics_pos/core/helpers/extensions.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/constants.dart';
import '../controllers/splash_controller.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            body: SizedBox.fromSize(
              size: _size,
              child: AnimatedBuilder(
                animation: controller.animation,
                builder: (context, child) => Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      'assets/images/acnoo_assets/splash_bg.png',
                      height: 515.fHeight(_size),
                    ).marginSymmetric(horizontal: 20.fWidth(_size)),
                    Transform.scale(
                      scale: controller.animation.value,
                      child: CircleAvatar(
                        backgroundColor: AcnooAppColors.kWhite,
                        radius: (232 / 2.5).fWidth(_size),
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 40.fWidth(_size),
                          ),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                'assets/images/acnoo_assets/splash_logo.png',
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 45.fHeight(_size),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${LangKeys.copyright.tr}: ${LangKeys.companyName.tr}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontSize: 18.fWidth(_size),
                                  color: AcnooAppColors.kWhite,
                                ),
                          ),
                          SizedBox(height: 8.fHeight(_size)),
                          Text(
                            '${LangKeys.version.tr} ${LangKeys.stableVersion.tr}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontSize: 16.fWidth(_size),
                                  color: AcnooAppColors.kWhite,
                                ),
                          ),
                        ],
                      ),
                    )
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
