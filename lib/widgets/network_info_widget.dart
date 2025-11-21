import 'package:flutter/material.dart';
import '../models/network_info_model.dart';
import 'info_card.dart';
import 'info_section.dart';

/// 网络信息组件
class NetworkInfoWidget extends StatelessWidget {
  final NetworkInfoModel? networkInfo;

  const NetworkInfoWidget({
    super.key,
    this.networkInfo,
  });

  @override
  Widget build(BuildContext context) {
    if (networkInfo == null) {
      return const SizedBox.shrink();
    }

    return InfoSection(
      title: '🌐 网络信息',
      backgroundColor: Colors.orange.shade50,
      headerColor: Colors.orange.shade700,
      children: [
        InfoCard(
          title: '连接类型',
          value: networkInfo!.connectionType,
          icon: Icons.network_check,
          backgroundColor: Colors.orange,
          iconColor: Colors.orange.shade700,
        ),
        if (networkInfo!.wifiName != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: 'WiFi名称',
            value: networkInfo!.wifiName,
            icon: Icons.wifi,
            backgroundColor: Colors.orange,
            iconColor: Colors.orange.shade700,
          ),
        ],
        if (networkInfo!.wifiBSSID != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: 'WiFi BSSID',
            value: networkInfo!.wifiBSSID,
            icon: Icons.router,
            backgroundColor: Colors.orange,
            iconColor: Colors.orange.shade700,
          ),
        ],
        if (networkInfo!.wifiIP != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: 'WiFi IP地址',
            value: networkInfo!.wifiIP,
            icon: Icons.language,
            backgroundColor: Colors.orange,
            iconColor: Colors.orange.shade700,
          ),
        ],
        if (networkInfo!.wifiIPv6 != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: 'WiFi IPv6',
            value: networkInfo!.wifiIPv6,
            icon: Icons.dns,
            backgroundColor: Colors.orange,
            iconColor: Colors.orange.shade700,
          ),
        ],
        if (networkInfo!.wifiSubmask != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '子网掩码',
            value: networkInfo!.wifiSubmask,
            icon: Icons.network_ping,
            backgroundColor: Colors.orange,
            iconColor: Colors.orange.shade700,
          ),
        ],
        if (networkInfo!.wifiGatewayIP != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '网关IP',
            value: networkInfo!.wifiGatewayIP,
            icon: Icons.router,
            backgroundColor: Colors.orange,
            iconColor: Colors.orange.shade700,
          ),
        ],
        if (networkInfo!.wifiLinkSpeed != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '连接速度',
            value: '${networkInfo!.wifiLinkSpeed} Mbps',
            icon: Icons.speed,
            backgroundColor: Colors.orange,
            iconColor: Colors.orange.shade700,
          ),
        ],
        if (networkInfo!.wifiRSSI != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '信号强度',
            value: '${networkInfo!.wifiRSSI} dBm',
            icon: Icons.signal_wifi_4_bar,
            backgroundColor: Colors.orange,
            iconColor: Colors.orange.shade700,
          ),
        ],
        if (networkInfo!.cellularIP != null) ...[
          const SizedBox(height: 12),
          InfoCard(
            title: '移动网络IP',
            value: networkInfo!.cellularIP,
            icon: Icons.sim_card,
            backgroundColor: Colors.orange,
            iconColor: Colors.orange.shade700,
          ),
        ],
      ],
    );
  }
}

