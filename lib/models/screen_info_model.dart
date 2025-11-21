import 'package:flutter/material.dart';

/// 屏幕信息模型
class ScreenInfoModel {
  final Size? screenSize;
  final double? devicePixelRatio;
  final double? screenWidth;
  final double? screenHeight;
  final double? brightness;
  final Orientation? orientation;
  final EdgeInsets? padding;
  final double? textScaleFactor;

  ScreenInfoModel({
    this.screenSize,
    this.devicePixelRatio,
    this.screenWidth,
    this.screenHeight,
    this.brightness,
    this.orientation,
    this.padding,
    this.textScaleFactor,
  });
}

