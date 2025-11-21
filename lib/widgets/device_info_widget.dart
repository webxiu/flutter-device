import 'package:flutter/material.dart';
import '../models/device_info_model.dart';
import 'info_card.dart';
import 'info_section.dart';

/// 设备信息组件
class DeviceInfoWidget extends StatelessWidget {
  final DeviceInfoModel? deviceInfo;

  const DeviceInfoWidget({
    super.key,
    this.deviceInfo,
  });

  @override
  Widget build(BuildContext context) {
    if (deviceInfo == null) {
      return const SizedBox.shrink();
    }

    return InfoSection(
      title: '📱 设备信息',
      backgroundColor: Colors.blue.shade50,
      headerColor: Colors.blue.shade700,
      children: [
        InfoCard(
          title: '品牌',
          value: deviceInfo!.brand,
          icon: Icons.branding_watermark,
          backgroundColor: Colors.blue,
          iconColor: Colors.blue.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '制造商',
          value: deviceInfo!.manufacturer,
          icon: Icons.business,
          backgroundColor: Colors.blue,
          iconColor: Colors.blue.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '型号',
          value: deviceInfo!.model,
          icon: Icons.phone_android,
          backgroundColor: Colors.blue,
          iconColor: Colors.blue.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '设备名称',
          value: deviceInfo!.device,
          icon: Icons.devices,
          backgroundColor: Colors.blue,
          iconColor: Colors.blue.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '产品名称',
          value: deviceInfo!.product,
          icon: Icons.inventory_2,
          backgroundColor: Colors.blue,
          iconColor: Colors.blue.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '硬件',
          value: deviceInfo!.hardware,
          icon: Icons.memory,
          backgroundColor: Colors.blue,
          iconColor: Colors.blue.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '序列号',
          value: deviceInfo!.serialNumber,
          icon: Icons.qr_code,
          backgroundColor: Colors.blue,
          iconColor: Colors.blue.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '设备ID',
          value: deviceInfo!.deviceId,
          icon: Icons.fingerprint,
          backgroundColor: Colors.blue,
          iconColor: Colors.blue.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '系统版本',
          value: deviceInfo!.systemVersion,
          icon: Icons.system_update,
          backgroundColor: Colors.blue,
          iconColor: Colors.blue.shade700,
        ),
        if (deviceInfo!.sdkInt != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: 'SDK版本',
            value: deviceInfo!.sdkInt.toString(),
            icon: Icons.code,
            backgroundColor: Colors.blue,
            iconColor: Colors.blue.shade700,
          ),
        ],
        if (deviceInfo!.board != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '主板',
            value: deviceInfo!.board,
            icon: Icons.developer_board,
            backgroundColor: Colors.blue,
            iconColor: Colors.blue.shade700,
          ),
        ],
        if (deviceInfo!.bootloader != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '引导程序',
            value: deviceInfo!.bootloader,
            icon: Icons.settings_applications,
            backgroundColor: Colors.blue,
            iconColor: Colors.blue.shade700,
          ),
        ],
        if (deviceInfo!.cpuAbi != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: 'CPU架构',
            value: deviceInfo!.cpuAbi,
            icon: Icons.speed,
            backgroundColor: Colors.blue,
            iconColor: Colors.blue.shade700,
          ),
        ],
        if (deviceInfo!.isPhysicalDevice != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '物理设备',
            value: deviceInfo!.isPhysicalDevice! ? '是' : '否',
            icon: Icons.phone_iphone,
            backgroundColor: Colors.blue,
            iconColor: Colors.blue.shade700,
          ),
        ],
      ],
    );
  }
}

