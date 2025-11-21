/// 网络信息模型
class NetworkInfoModel {
  final String? connectionType;
  final String? wifiName;
  final String? wifiBSSID;
  final String? wifiIP;
  final String? wifiIPv6;
  final String? wifiSubmask;
  final String? wifiBroadcast;
  final String? wifiGatewayIP;
  final String? wifiGatewayIPv6;
  final int? wifiLinkSpeed;
  final int? wifiRSSI;
  final String? cellularIP;
  final String? cellularIPv6;
  final String? cellularSubmask;
  final String? cellularBroadcast;
  final String? cellularGatewayIP;
  final String? cellularGatewayIPv6;
  final String? networkSpeed;

  NetworkInfoModel({
    this.connectionType,
    this.wifiName,
    this.wifiBSSID,
    this.wifiIP,
    this.wifiIPv6,
    this.wifiSubmask,
    this.wifiBroadcast,
    this.wifiGatewayIP,
    this.wifiGatewayIPv6,
    this.wifiLinkSpeed,
    this.wifiRSSI,
    this.cellularIP,
    this.cellularIPv6,
    this.cellularSubmask,
    this.cellularBroadcast,
    this.cellularGatewayIP,
    this.cellularGatewayIPv6,
    this.networkSpeed,
  });
}

