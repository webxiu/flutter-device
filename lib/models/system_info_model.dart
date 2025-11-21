import 'device_info_model.dart';
import 'battery_info_model.dart';
import 'network_info_model.dart';
import 'screen_info_model.dart';
import 'storage_info_model.dart';
import 'bluetooth_info_model.dart';

/// 系统信息汇总模型
class SystemInfoModel {
  final DeviceInfoModel? deviceInfo;
  final BatteryInfoModel? batteryInfo;
  final NetworkInfoModel? networkInfo;
  final ScreenInfoModel? screenInfo;
  final StorageInfoModel? storageInfo;
  final BluetoothInfoModel? bluetoothInfo;
  final Map<String, dynamic>? sensorInfo;
  final Map<String, dynamic>? appInfo;

  SystemInfoModel({
    this.deviceInfo,
    this.batteryInfo,
    this.networkInfo,
    this.screenInfo,
    this.storageInfo,
    this.bluetoothInfo,
    this.sensorInfo,
    this.appInfo,
  });
}

