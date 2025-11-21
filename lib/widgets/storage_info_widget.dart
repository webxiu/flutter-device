import 'package:flutter/material.dart';
import '../models/storage_info_model.dart';
import 'info_card.dart';
import 'info_section.dart';

/// 存储信息组件
class StorageInfoWidget extends StatelessWidget {
  final StorageInfoModel? storageInfo;

  const StorageInfoWidget({
    super.key,
    this.storageInfo,
  });

  @override
  Widget build(BuildContext context) {
    if (storageInfo == null) {
      return const SizedBox.shrink();
    }

    return InfoSection(
      title: '💾 存储信息',
      backgroundColor: Colors.teal.shade50,
      headerColor: Colors.teal.shade700,
      children: [
        if (storageInfo!.totalSpaceGB != null) ...[
          InfoCard(
            title: '总容量',
            value: '${storageInfo!.totalSpaceGB!.toStringAsFixed(2)} GB',
            icon: Icons.storage,
            backgroundColor: Colors.teal,
            iconColor: Colors.teal.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (storageInfo!.usedSpaceGB != null) ...[
          InfoCard(
            title: '已使用',
            value: '${storageInfo!.usedSpaceGB!.toStringAsFixed(2)} GB',
            icon: Icons.folder,
            backgroundColor: Colors.teal,
            iconColor: Colors.teal.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (storageInfo!.freeSpaceGB != null) ...[
          InfoCard(
            title: '可用空间',
            value: '${storageInfo!.freeSpaceGB!.toStringAsFixed(2)} GB',
            icon: Icons.folder_open,
            backgroundColor: Colors.teal,
            iconColor: Colors.teal.shade700,
          ),
          const SizedBox(height: 12),
        ],
        if (storageInfo!.usagePercent != null) ...[
          InfoCard(
            title: '使用率',
            value: '${storageInfo!.usagePercent!.toStringAsFixed(1)}%',
            icon: Icons.pie_chart,
            backgroundColor: Colors.teal,
            iconColor: Colors.teal.shade700,
          ),
        ],
      ],
    );
  }
}

