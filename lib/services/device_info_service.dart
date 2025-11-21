import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import '../models/device_info_model.dart';

/// 设备信息服务
class DeviceInfoService {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  Future<DeviceInfoModel> getDeviceInfo() async {
    if (Platform.isAndroid) {
      final androidInfo = await _deviceInfo.androidInfo;
      // 使用 Android ID 作为设备ID
      final deviceId = androidInfo.id;
      
      return DeviceInfoModel(
        brand: androidInfo.brand,
        manufacturer: androidInfo.manufacturer,
        model: androidInfo.model,
        device: androidInfo.device,
        product: androidInfo.product,
        hardware: androidInfo.hardware,
        serialNumber: androidInfo.id,
        deviceId: deviceId,
        androidId: androidInfo.id,
        systemVersion: 'Android ${androidInfo.version.release}',
        sdkInt: androidInfo.version.sdkInt,
        display: androidInfo.displayMetrics.toString(),
        host: androidInfo.host,
        fingerprint: androidInfo.fingerprint,
        board: androidInfo.board,
        bootloader: androidInfo.bootloader,
        cpuAbi: androidInfo.supportedAbis.isNotEmpty ? androidInfo.supportedAbis[0] : null,
        cpuAbi2: androidInfo.supportedAbis.length > 1 ? androidInfo.supportedAbis[1] : null,
        tags: androidInfo.tags,
        type: androidInfo.type,
        isPhysicalDevice: androidInfo.isPhysicalDevice,
        systemFeatures: androidInfo.systemFeatures.join(', '),
      );
    } else if (Platform.isIOS) {
      final iosInfo = await _deviceInfo.iosInfo;
      // 使用 identifierForVendor 作为设备ID
      final deviceId = iosInfo.identifierForVendor;
      
      return DeviceInfoModel(
        brand: 'Apple',
        manufacturer: 'Apple',
        model: iosInfo.model,
        device: iosInfo.name,
        product: iosInfo.utsname.machine,
        hardware: iosInfo.utsname.machine,
        serialNumber: iosInfo.identifierForVendor,
        deviceId: deviceId,
        systemVersion: 'iOS ${iosInfo.systemVersion}',
        sdkInt: null,
        display: null,
        host: iosInfo.utsname.nodename,
        fingerprint: null,
        board: null,
        bootloader: null,
        cpuAbi: null,
        cpuAbi2: null,
        tags: null,
        type: null,
        isPhysicalDevice: iosInfo.isPhysicalDevice,
        systemFeatures: null,
      );
    }
    
    return DeviceInfoModel();
  }
}

