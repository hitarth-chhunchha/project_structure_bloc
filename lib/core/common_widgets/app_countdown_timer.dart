import 'package:flutter/material.dart';

class AppCountDownTimer extends StatefulWidget {
  const AppCountDownTimer({
    super.key,
    required this.secondsRemaining,
    required this.whenTimeExpires,
    this.countDownFormatter,
    this.countDownTextStyle,
  });

  final int secondsRemaining;
  final VoidCallback whenTimeExpires;

  final Function(int seconds)? countDownFormatter;
  final TextStyle? countDownTextStyle;

  @override
  State createState() => _AppCountDownTimerState();
}

class _AppCountDownTimerState extends State<AppCountDownTimer> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Duration duration;

  String get timerDisplayString {
    final duration = _controller.duration! * _controller.value;
    final currentSeconds = (duration.inMilliseconds / 1000.0).ceil();
    if (widget.countDownFormatter != null) {
      return widget.countDownFormatter!(currentSeconds) as String;
    } else {
      return formatHHMMSS(currentSeconds);
    }
  }

  String formatHHMMSS(int seconds) {
    final hours = (seconds / 3600).truncate();
    seconds = (seconds % 3600).truncate();
    final minutes = (seconds / 60).truncate();

    final hoursStr = (hours).toString().padLeft(2, '0');
    final minutesStr = (minutes).toString().padLeft(2, '0');
    final secondsStr = (seconds % 60).toString().padLeft(2, '0');

    if (hours == 0) {
      return '$minutesStr:$secondsStr';
    }

    return '$hoursStr:$minutesStr:$secondsStr';
  }

  @override
  void initState() {
    super.initState();
    duration = Duration(seconds: widget.secondsRemaining);
    _controller = AnimationController(vsync: this, duration: duration);
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        widget.whenTimeExpires();
      }
    });
    _controller.reverse(from: 1.0);
  }

  @override
  void didUpdateWidget(AppCountDownTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.secondsRemaining != oldWidget.secondsRemaining) {
      duration = Duration(seconds: widget.secondsRemaining);
      _controller.duration = duration;
      _controller.reverse(from: 1.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, Widget? child) {
        return Text(
          timerDisplayString,
          style: widget.countDownTextStyle,
        );
      },
    );
  }
}
