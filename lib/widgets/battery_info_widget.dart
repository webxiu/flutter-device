import 'package:flutter/material.dart';
import '../models/battery_info_model.dart';
import 'info_card.dart';
import 'info_section.dart';

/// 电池信息组件
class BatteryInfoWidget extends StatelessWidget {
  final BatteryInfoModel? batteryInfo;

  const BatteryInfoWidget({
    super.key,
    this.batteryInfo,
  });

  @override
  Widget build(BuildContext context) {
    if (batteryInfo == null) {
      return const SizedBox.shrink();
    }

    return InfoSection(
      title: '🔋 电池信息',
      backgroundColor: Colors.green.shade50,
      headerColor: Colors.green.shade700,
      children: [
        InfoCard(
          title: '电量',
          value: batteryInfo!.batteryLevel != null
              ? '${batteryInfo!.batteryLevel}%'
              : null,
          icon: Icons.battery_std,
          backgroundColor: Colors.green,
          iconColor: Colors.green.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '状态',
          value: batteryInfo!.batteryState,
          icon: Icons.power,
          backgroundColor: Colors.green,
          iconColor: Colors.green.shade700,
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: '充电状态',
          value: batteryInfo!.chargingStatus,
          icon: Icons.bolt,
          backgroundColor: Colors.green,
          iconColor: Colors.green.shade700,
        ),
        if (batteryInfo!.batteryTemperature != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '电池温度',
            value: '${batteryInfo!.batteryTemperature!.toStringAsFixed(1)}°C',
            icon: Icons.thermostat,
            backgroundColor: Colors.green,
            iconColor: Colors.green.shade700,
          ),
        ],
        if (batteryInfo!.batteryTechnology != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '电池技术',
            value: batteryInfo!.batteryTechnology,
            icon: Icons.science,
            backgroundColor: Colors.green,
            iconColor: Colors.green.shade700,
          ),
        ],
        if (batteryInfo!.batteryVoltage != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '电池电压',
            value: '${batteryInfo!.batteryVoltage}mV',
            icon: Icons.electrical_services,
            backgroundColor: Colors.green,
            iconColor: Colors.green.shade700,
          ),
        ],
      ],
    );
  }
}

