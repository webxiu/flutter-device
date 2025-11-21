import 'dart:io';
import 'package:battery_plus/battery_plus.dart';
import '../models/battery_info_model.dart';

/// 电池信息服务
class BatteryInfoService {
  final Battery _battery = Battery();

  Future<BatteryInfoModel> getBatteryInfo() async {
    try {
      final batteryLevel = await _battery.batteryLevel;
      final batteryState = await _battery.batteryState;
      
      String batteryStateStr = 'Unknown';
      String batteryStatusStr = 'Unknown';
      bool isCharging = false;
      
      switch (batteryState) {
        case BatteryState.charging:
          batteryStateStr = '充电中';
          batteryStatusStr = 'Charging';
          isCharging = true;
          break;
        case BatteryState.discharging:
          batteryStateStr = '放电中';
          batteryStatusStr = 'Discharging';
          isCharging = false;
          break;
        case BatteryState.full:
          batteryStateStr = '已充满';
          batteryStatusStr = 'Full';
          isCharging = false;
          break;
        case BatteryState.unknown:
          batteryStateStr = '未知';
          batteryStatusStr = 'Unknown';
          break;
      }

      // 获取电池温度（Android only）
      double? batteryTemperature;
      String? batteryTechnology;
      int? batteryVoltage;
      
      if (Platform.isAndroid) {
        // 注意：这些信息需要系统权限，可能无法直接获取
        // 这里返回null，实际使用时可能需要通过平台通道获取
        batteryTemperature = null;
        batteryTechnology = null;
        batteryVoltage = null;
      }

      return BatteryInfoModel(
        batteryLevel: batteryLevel,
        batteryState: batteryStateStr,
        batteryStatus: batteryStatusStr,
        batteryTemperature: batteryTemperature,
        batteryTechnology: batteryTechnology,
        batteryVoltage: batteryVoltage,
        isCharging: isCharging,
        chargingStatus: isCharging ? '正在充电' : '未充电',
      );
    } catch (e) {
      return BatteryInfoModel();
    }
  }

  Stream<BatteryState> get batteryStateStream => _battery.onBatteryStateChanged;
}

