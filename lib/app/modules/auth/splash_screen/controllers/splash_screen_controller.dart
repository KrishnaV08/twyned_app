import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:twyned_app/app/routes/app_pages.dart';
import 'package:video_player/video_player.dart';

class SplashScreenController extends GetxController {
  late VideoPlayerController videoController;
  final RxBool videoInitialized = false.obs;
  RxBool videoFailed = false.obs;
  final String videoAsset = 'assets/images/splash_video.mp4';

  @override
  void onInit() async {
    await _initVideo();
    super.onInit();
  }

  Future<void> _initVideo() async {
    videoController = VideoPlayerController.asset(videoAsset);
    videoController.setLooping(true);
    await videoController.setVolume(0.0);

    try {
      await videoController.initialize();
      videoInitialized.value = true;
      await videoController.play();
      await videoController.setPlaybackSpeed(1.0);

      update();
      Get.forceAppUpdate();

      // ✅ Add this section for the 3-second timer and navigation
      Future.delayed(Duration(seconds: 3), () {
        // Replace '/nextPage' with your actual route
        Get.offNamed(Routes.ONBOARDING);
      });
    } catch (e) {
      videoInitialized.value = false;
      videoFailed.value = true;
      print(videoFailed.value);
    }
  }

  Future<void> _disposeVideo({bool silent = false}) async {
    if (videoInitialized.value || !silent) {
      try {
        await videoController.dispose();
      } catch (_) {}
    }
    videoInitialized.value = false;
  }

  @override
  void onClose() {
    _disposeVideo();
    super.onClose();
  }
}
