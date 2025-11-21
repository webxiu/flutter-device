import 'package:flutter/material.dart';
import 'package:screen_brightness/screen_brightness.dart';
import '../models/screen_info_model.dart';

/// 屏幕信息服务
class ScreenInfoService {
  final ScreenBrightness _screenBrightness = ScreenBrightness();

  Future<ScreenInfoModel> getScreenInfo(MediaQueryData mediaQuery) async {
    try {
      final brightness = await _screenBrightness.current;
      
      return ScreenInfoModel(
        screenSize: mediaQuery.size,
        devicePixelRatio: mediaQuery.devicePixelRatio,
        screenWidth: mediaQuery.size.width,
        screenHeight: mediaQuery.size.height,
        brightness: brightness,
        orientation: mediaQuery.orientation,
        padding: mediaQuery.padding,
        textScaleFactor: mediaQuery.textScaleFactor,
      );
    } catch (e) {
      return ScreenInfoModel(
        screenSize: mediaQuery.size,
        devicePixelRatio: mediaQuery.devicePixelRatio,
        screenWidth: mediaQuery.size.width,
        screenHeight: mediaQuery.size.height,
        brightness: null,
        orientation: mediaQuery.orientation,
        padding: mediaQuery.padding,
        textScaleFactor: mediaQuery.textScaleFactor,
      );
    }
  }
}

