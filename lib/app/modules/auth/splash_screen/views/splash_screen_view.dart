import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text('SplashScreenView'), centerTitle: true),
      body: Center(
        child: Obx(() {
          // Wait for video to be initialized before showing video and logo
          if (!controller.videoInitialized.value) {
            if (controller.videoFailed.value) {
            return Center(child: SvgPicture.asset('assets/icons/ob_logo.svg'));
          }
            // Show a loader, blank background, or splash image while loading
            return const SizedBox(); // or a CircularProgressIndicator()
          }
          
          return Stack(
            children: [
              Positioned.fill(child: _VideoBackground()),
              Positioned(
                top: 67.h,
                left: 47,
                right: 47,
                child: Center(
                  child: SvgPicture.asset('assets/icons/ob_logo.svg'),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _VideoBackground extends GetView<SplashScreenController> {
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
