import 'package:flutter/material.dart';
import 'info_card.dart';
import 'info_section.dart';

/// 应用信息组件
class AppInfoWidget extends StatelessWidget {
  final Map<String, dynamic>? appInfo;

  const AppInfoWidget({
    super.key,
    this.appInfo,
  });

  @override
  Widget build(BuildContext context) {
    if (appInfo == null || appInfo!.isEmpty) {
      return const SizedBox.shrink();
    }

    return InfoSection(
      title: '📦 应用信息',
      backgroundColor: Colors.red.shade50,
      headerColor: Colors.red.shade700,
      children: [
        if (appInfo!['appName'] != null) ...[
          InfoCard(
            title: '应用名称',
            value: appInfo!['appName']?.toString(),
            icon: Icons.apps,
            backgroundColor: Colors.red,
            iconColor: Colors.red.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (appInfo!['packageName'] != null) ...[
          InfoCard(
            title: '包名',
            value: appInfo!['packageName']?.toString(),
            icon: Icons.inventory,
            backgroundColor: Colors.red,
            iconColor: Colors.red.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (appInfo!['version'] != null) ...[
          InfoCard(
            title: '版本号',
            value: appInfo!['version']?.toString(),
            icon: Icons.tag,
            backgroundColor: Colors.red,
            iconColor: Colors.red.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (appInfo!['buildNumber'] != null) ...[
          InfoCard(
            title: '构建号',
            value: appInfo!['buildNumber']?.toString(),
            icon: Icons.build,
            backgroundColor: Colors.red,
            iconColor: Colors.red.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (appInfo!['installerStore'] != null) ...[
          InfoCard(
            title: '安装来源',
            value: appInfo!['installerStore']?.toString(),
            icon: Icons.store,
            backgroundColor: Colors.red,
            iconColor: Colors.red.shade700,
          ),
        ],
      ],
    );
  }
}

