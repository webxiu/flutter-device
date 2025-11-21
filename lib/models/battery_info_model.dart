/// 电池信息模型
class BatteryInfoModel {
  final int? batteryLevel;
  final String? batteryState;
  final String? batteryStatus;
  final double? batteryTemperature;
  final String? batteryTechnology;
  final int? batteryVoltage;
  final bool? isCharging;
  final String? chargingStatus;

  BatteryInfoModel({
    this.batteryLevel,
    this.batteryState,
    this.batteryStatus,
    this.batteryTemperature,
    this.batteryTechnology,
    this.batteryVoltage,
    this.isCharging,
    this.chargingStatus,
  });
}

