import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:twyned_app/app/helpers/constants/app_colors.dart';
import 'package:twyned_app/app/helpers/widgets/custom_buttons.dart';
import 'package:video_player/video_player.dart';

import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text('SplashScreenView'), centerTitle: true),
      body: Center(
        child: Obx(() {
          if (!controller.videoInitialized.value) {
            if (controller.videoFailed.value) {
              return Center(
                child: SvgPicture.asset('assets/icons/ob_logo.svg'),
              );
            }
            return const SizedBox();
          }
          return Stack(
            children: [
              Positioned.fill(child: _VideoBackground()),

              Positioned(
                bottom: 0.h,
                left: 0,
                right: 0,
                child: Container(
                  height: 423, // Adjust the height as needed
                  // margin: EdgeInsets.symmetric(horizontal: 24), // Optional
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x00E4C5C9), // 00 alpha = fully transparent
                        Color.fromARGB(
                          255,
                          228,
                          197,
                          201,
                        ), // B3 alpha (~70% opacity)
                        Color(0xFFE4C5C9), // FF alpha = fully opaque
                      ],
                      stops: [0.0, 0.70, 1.0], // Soften the transition
                    ),

                    borderRadius: BorderRadius.circular(
                      16,
                    ), // Optional rounded corners
                  ),

                  child: Padding(
                    padding: EdgeInsets.all(14.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 40),
                        controller.getStepText(controller.currentStep.value),
                      ],
                    ),
                  ),
                ),
              ),
              controller.currentStep.value != 3
                  ? Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SvgPicture.asset(controller.progress),
                          InkWell(
                            onTap: () {
                              controller.currentStep.value++;
                            },
                            child: SvgPicture.asset(
                              'assets/icons/arrow_left.svg',
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  : Positioned(
                    bottom: 40.h,
                    left: 20,
                    right: 20,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: CustomButtons.primaryButton(
                                text: "Get started",
                                onPressed: () {},
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an account?  ",
                              style: Theme.of(
                                context,
                              ).textTheme.headlineMedium!.copyWith(
                                color: AppColors.textColor,
                                fontFamily: 'Lato',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Get.offNamed(
                                //   Routes.SIGNIN,
                                //   arguments: [
                                //     {"selectedRole": controller.selectedRole},
                                //   ],
                                // );
                              },
                              child: Text(
                                'Sign In',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineLarge!.copyWith(
                                  color: AppColors.primary,
                                  fontFamily: 'Lato',

                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h),

                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: Theme.of(
                              context,
                            ).textTheme.headlineMedium!.copyWith(
                              color: AppColors.textColor,
                              fontFamily: 'Lato',

                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              TextSpan(
                                text: "By continuing, you agree to our ",
                              ),
                              TextSpan(
                                text: "Terms of Service",
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              TextSpan(
                                text:
                                    ". Learn how we process your data in our ",
                              ),
                              TextSpan(
                                text: "Privacy Policy",
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              TextSpan(text: " and "),
                              TextSpan(
                                text: "Cookies Policy",
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              TextSpan(text: "."),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
            ],
          );
        }),
      ),
    );
  }
}

class _VideoBackground extends GetView<OnboardingController> {
  const _VideoBackground();

  @override
  Widget build(BuildContext context) {
    final vc = controller.videoController;
    final size = vc.value.size;

    return FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(
        width: size.width,
        height: size.height,
        child: VideoPlayer(vc),
      ),
    );
  }
}
