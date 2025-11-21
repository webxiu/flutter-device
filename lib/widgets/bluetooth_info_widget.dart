import 'package:flutter/material.dart';
import '../models/bluetooth_info_model.dart';
import 'info_card.dart';
import 'info_section.dart';

/// 蓝牙信息组件
class BluetoothInfoWidget extends StatelessWidget {
  final BluetoothInfoModel? bluetoothInfo;

  const BluetoothInfoWidget({
    super.key,
    this.bluetoothInfo,
  });

  @override
  Widget build(BuildContext context) {
    if (bluetoothInfo == null) {
      return const SizedBox.shrink();
    }

    return InfoSection(
      title: '📶 蓝牙信息',
      backgroundColor: Colors.indigo.shade50,
      headerColor: Colors.indigo.shade700,
      children: [
        InfoCard(
          title: '是否支持',
          value: bluetoothInfo!.isSupported != null
              ? (bluetoothInfo!.isSupported! ? '是' : '否')
              : null,
          icon: Icons.bluetooth,
          backgroundColor: Colors.indigo,
          iconColor: Colors.indigo.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '是否开启',
          value: bluetoothInfo!.isEnabled != null
              ? (bluetoothInfo!.isEnabled! ? '是' : '否')
              : null,
          icon: Icons.bluetooth_connected,
          backgroundColor: Colors.indigo,
          iconColor: Colors.indigo.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '适配器状态',
          value: bluetoothInfo!.adapterState,
          icon: Icons.settings_bluetooth,
          backgroundColor: Colors.indigo,
          iconColor: Colors.indigo.shade700,
        ),
        if (bluetoothInfo!.address != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '蓝牙地址',
            value: bluetoothInfo!.address,
            icon: Icons.location_on,
            backgroundColor: Colors.indigo,
            iconColor: Colors.indigo.shade700,
          ),
        ],
        if (bluetoothInfo!.adapterName != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '适配器名称',
            value: bluetoothInfo!.adapterName,
            icon: Icons.label,
            backgroundColor: Colors.indigo,
            iconColor: Colors.indigo.shade700,
          ),
        ],
        if (bluetoothInfo!.type != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '类型',
            value: bluetoothInfo!.type,
            icon: Icons.category,
            backgroundColor: Colors.indigo,
            iconColor: Colors.indigo.shade700,
          ),
        ],
      ],
    );
  }
}

