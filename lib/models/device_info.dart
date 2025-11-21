class DeviceInfo {
  // 设备信息
  final String model;
  final String manufacturer;
  final String osVersion;
  final String sdkVersion;
  final String serialNumber;
  final String hardware;

  // 电池信息
  final int batteryLevel;
  final bool isCharging;
  final double batteryTemperature;
  final String batteryHealth;
  final String batteryTechnology;

  // 网络信息
  final String wifiName;
  final String wifiIP;
  final String wifiIPv6;
  final String wifiMacAddress;
  final String cellularIP;
  final int networkType;
  final double downloadSpeed;
  final double uploadSpeed;

  // 存储信息
  final double totalStorage;
  final double availableStorage;
  final double usedStorage;

  // 屏幕信息
  final double screenWidth;
  final double screenHeight;
  final double pixelRatio;
  final double screenDensity;

  DeviceInfoPlugin({
    required this.model,
    required this.manufacturer,
    required this.osVersion,
    required this.sdkVersion,
    required this.serialNumber,
    required this.hardware,
    required this.batteryLevel,
    required this.isCharging,
    required this.batteryTemperature,
    required this.batteryHealth,
    required this.batteryTechnology,
    required this.wifiName,
    required this.wifiIP,
    required this.wifiIPv6,
    required this.wifiMacAddress,
    required this.cellularIP,
    required this.networkType,
    required this.downloadSpeed,
    required this.uploadSpeed,
    required this.totalStorage,
    required this.availableStorage,
    required this.usedStorage,
    required this.screenWidth,
    required this.screenHeight,
    required this.pixelRatio,
    required this.screenDensity,
  });
}