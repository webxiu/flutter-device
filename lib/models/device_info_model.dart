/// 设备信息模型
class DeviceInfoModel {
  final String? brand;
  final String? manufacturer;
  final String? model;
  final String? device;
  final String? product;
  final String? hardware;
  final String? serialNumber;
  final String? deviceId;
  final String? androidId;
  final String? systemVersion;
  final int? sdkInt;
  final String? display;
  final String? host;
  final String? fingerprint;
  final String? board;
  final String? bootloader;
  final String? cpuAbi;
  final String? cpuAbi2;
  final String? tags;
  final String? type;
  final bool? isPhysicalDevice;
  final String? systemFeatures;

  DeviceInfoModel({
    this.brand,
    this.manufacturer,
    this.model,
    this.device,
    this.product,
    this.hardware,
    this.serialNumber,
    this.deviceId,
    this.androidId,
    this.systemVersion,
    this.sdkInt,
    this.display,
    this.host,
    this.fingerprint,
    this.board,
    this.bootloader,
    this.cpuAbi,
    this.cpuAbi2,
    this.tags,
    this.type,
    this.isPhysicalDevice,
    this.systemFeatures,
  });
}

