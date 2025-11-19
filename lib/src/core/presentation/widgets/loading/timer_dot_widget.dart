import 'package:flutter/material.dart';
import 'package:product_catalog/src/core/presentation/widgets/loading/countdown_timer.dart';
import 'package:product_catalog/src/core/theme/resources.dart';

class TimerDotWidget extends StatelessWidget {
  final Color dotColor;
  final double dotSize;
  final Color ringColor;
  final CountDownController? controller;
  final Function()? onTap;
  final Function()? onComplete;
  final bool isCurrent;
  final double strokeRingWidth;
  final double strokeFillWidth;
  final double ringSize;
  final int duration;

  const TimerDotWidget({
    super.key,
    this.dotColor = AppColors.white,
    this.onComplete,
    this.controller,
    this.onTap,
    this.isCurrent = false,
    this.dotSize = 4.0,
    required this.ringColor,
    this.strokeRingWidth = 1.4,
    this.strokeFillWidth = 1.7,
    this.ringSize = 16.0,
    this.duration = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: const BorderRadius.all(Radius.circular(100)),
      child: InkWell(
        borderRadius: const BorderRadius.all(Radius.circular(100)),
        onTap: onTap,
        child: Stack(
          children: [
            Positioned.fill(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: dotSize,
                    width: dotSize,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: dotColor,
                    ),
                  ),
                ],
              ),
            ),

            if (isCurrent)
              CountDownTimer(
                width: ringSize,
                height: ringSize,
                duration: duration,
                strokeRingWidth: strokeRingWidth,
                strokeFillWidth: strokeFillWidth,
                strokeCap: StrokeCap.round,
                fillColor: AppColors.primary500,
                ringColor: ringColor,
                isTimerTextShown: false,
                onComplete: onComplete,
                controller: controller,
              )
            else
              const SizedBox(height: 16.0, width: 16.0),
          ],
        ),
      ),
    );
  }
}
