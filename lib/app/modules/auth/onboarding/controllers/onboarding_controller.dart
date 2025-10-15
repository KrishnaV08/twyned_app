import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:twyned_app/app/helpers/constants/app_colors.dart';
import 'package:twyned_app/app/routes/app_pages.dart';
import 'package:video_player/video_player.dart';

class OnboardingController extends GetxController {
  late VideoPlayerController videoController;
  final RxBool videoInitialized = false.obs;
  final RxInt currentStep = 0.obs;
  final RxBool videoFailed = false.obs;
  Timer? autoStepTimer;

  final String ob1 = 'assets/images/ob_1.mp4';
  final String ob2 = 'assets/images/ob_2.mp4';
  final String ob3 = 'assets/images/ob_3.mp4';
  final String getStarted = 'assets/images/get_started.mp4';

  String get progress {
    switch (currentStep.value) {
      case 0:
        return 'assets/icons/progress_1.svg';
      case 1:
        return 'assets/icons/progress_2.svg';
      case 2:
        return 'assets/icons/progress_3.svg';
      default:
        return 'assets/icons/progress_3.svg';
    }
  }

  Widget getStepText(int step) {
    switch (step) {
      case 0:
        return RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Start dating with ',
            style: TextStyle(
              fontSize: 32,
              fontFamily: 'Neuton',
              fontWeight: FontWeight.w400,
              color: AppColors.textColor,
            ),
            children: [
              TextSpan(
                text: 'intention.',
                style: TextStyle(
                  color: AppColors.red,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        );
      case 1:
        return RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Match, ',
            style: TextStyle(
              fontSize: 32,
              fontFamily: 'Neuton',
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
            children: [
              TextSpan(
                text: 'set a time',
                style: TextStyle(
                  color: Color(0xFFC61046),
                  fontWeight: FontWeight.w400,
                ),
              ),
              TextSpan(text: ', and meet.'),
            ],
          ),
        );
      case 2:
        return RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Dating made simple, intentional, and ',
            style: TextStyle(
              fontSize: 32,
              fontFamily: 'Neuton',
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
            children: [
              TextSpan(
                text: 'real.',
                style: TextStyle(
                  color: Color(0xFFC61046),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        );
      default:
        return Container();
    }
  }

  String get videoAsset {
    switch (currentStep.value) {
      case 0:
        return ob1;
      case 1:
        return ob2;
      case 2:
        return ob3;
      case 3:
        return getStarted;
      default:
        return ob1;
    }
  }

  @override
  void onInit() {
    super.onInit();
    ever(currentStep, (_) async {
      await loadVideo();
    });
    loadVideo();
  }

  Future<void> loadVideo() async {
    try {
      await _disposeVideo(silent: true);
      autoStepTimer?.cancel(); // Cancel previous timer

      videoController = VideoPlayerController.asset(videoAsset);
      videoController.setLooping(true);
      await videoController.setVolume(0.0);
      await videoController.initialize();
      videoInitialized.value = true;
      await videoController.play();
      await videoController.setPlaybackSpeed(1.0);

      // Start timer only if not on final step
      if (currentStep.value < 3) {
        autoStepTimer = Timer(Duration(seconds: 7), () {
          if (currentStep.value < 3) {
            currentStep.value++;
          }
        });
      }
    } catch (e) {
      videoInitialized.value = false;
      videoFailed.value = true;
      print("Video load failed: $e");
    }
  }

  Future<void> _disposeVideo({bool silent = false}) async {
    autoStepTimer?.cancel(); // cancel timer to prevent extra step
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
