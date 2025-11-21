import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../models/system_info_model.dart';
import 'device_info_service.dart';
import 'battery_info_service.dart';
import 'network_info_service.dart';
import 'screen_info_service.dart';
import 'storage_info_service.dart';
import 'bluetooth_info_service.dart';

/// 系统信息服务（汇总所有服务）
class SystemInfoService {
  final DeviceInfoService _deviceInfoService = DeviceInfoService();
  final BatteryInfoService _batteryInfoService = BatteryInfoService();
  final NetworkInfoService _networkInfoService = NetworkInfoService();
  final ScreenInfoService _screenInfoService = ScreenInfoService();
  final StorageInfoService _storageInfoService = StorageInfoService();
  final BluetoothInfoService _bluetoothInfoService = BluetoothInfoService();

  Future<SystemInfoModel> getAllSystemInfo(MediaQueryData mediaQuery) async {
    try {
      // 获取应用信息
      final packageInfo = await PackageInfo.fromPlatform();
      final appInfo = {
        'appName': packageInfo.appName,
        'packageName': packageInfo.packageName,
        'version': packageInfo.version,
        'buildNumber': packageInfo.buildNumber,
        'buildSignature': packageInfo.buildSignature,
        'installerStore': packageInfo.installerStore,
      };

      // 获取传感器信息（示例）
      final sensorInfo = <String, dynamic>{
        'accelerometer': 'Available',
        'gyroscope': 'Available',
        'magnetometer': 'Available',
      };

      // 并行获取所有信息
      final results = await Future.wait([
        _deviceInfoService.getDeviceInfo(),
        _batteryInfoService.getBatteryInfo(),
        _networkInfoService.getNetworkInfo(),
        _screenInfoService.getScreenInfo(mediaQuery),
        _storageInfoService.getStorageInfo(),
        _bluetoothInfoService.getBluetoothInfo(),
      ]);

      return SystemInfoModel(
        deviceInfo: results[0] as dynamic,
        batteryInfo: results[1] as dynamic,
        networkInfo: results[2] as dynamic,
        screenInfo: results[3] as dynamic,
        storageInfo: results[4] as dynamic,
        bluetoothInfo: results[5] as dynamic,
        sensorInfo: sensorInfo,
        appInfo: appInfo,
      );
    } catch (e) {
      return SystemInfoModel();
    }
  }

  // 实时更新电池信息
  Stream<dynamic> get batteryStateStream => _batteryInfoService.batteryStateStream;

  // 实时更新网络信息
  Stream<dynamic> get connectivityStream => _networkInfoService.connectivityStream;
}

