import 'package:flutter/material.dart';
import '../models/screen_info_model.dart';
import 'info_card.dart';
import 'info_section.dart';

/// 屏幕信息组件
class ScreenInfoWidget extends StatelessWidget {
  final ScreenInfoModel? screenInfo;

  const ScreenInfoWidget({
    super.key,
    this.screenInfo,
  });

  @override
  Widget build(BuildContext context) {
    if (screenInfo == null) {
      return const SizedBox.shrink();
    }

    return InfoSection(
      title: '📺 屏幕信息',
      backgroundColor: Colors.purple.shade50,
      headerColor: Colors.purple.shade700,
      children: [
        if (screenInfo!.screenWidth != null && screenInfo!.screenHeight != null) ...[
          InfoCard(
            title: '屏幕尺寸',
            value: '${screenInfo!.screenWidth!.toStringAsFixed(0)} × ${screenInfo!.screenHeight!.toStringAsFixed(0)}',
            icon: Icons.aspect_ratio,
            backgroundColor: Colors.purple,
            iconColor: Colors.purple.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (screenInfo!.devicePixelRatio != null) ...[
          InfoCard(
            title: '像素密度',
            value: screenInfo!.devicePixelRatio!.toStringAsFixed(2),
            icon: Icons.high_quality,
            backgroundColor: Colors.purple,
            iconColor: Colors.purple.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (screenInfo!.brightness != null) ...[
          InfoCard(
            title: '屏幕亮度',
            value: '${(screenInfo!.brightness! * 100).toStringAsFixed(0)}%',
            icon: Icons.brightness_6,
            backgroundColor: Colors.purple,
            iconColor: Colors.purple.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (screenInfo!.orientation != null) ...[
          InfoCard(
            title: '屏幕方向',
            value: screenInfo!.orientation == Orientation.portrait ? '竖屏' : '横屏',
            icon: Icons.screen_rotation,
            backgroundColor: Colors.purple,
            iconColor: Colors.purple.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (screenInfo!.textScaleFactor != null) ...[
          InfoCard(
            title: '文字缩放',
            value: screenInfo!.textScaleFactor!.toStringAsFixed(2),
            icon: Icons.text_fields,
            backgroundColor: Colors.purple,
            iconColor: Colors.purple.shade700,
          ),
        ],
      ],
    );
  }
}

