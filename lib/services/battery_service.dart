import 'package:battery_plus/battery_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';

class BatteryService {
  final Battery _battery = Battery();

  Future<Map<String, dynamic>> getBatteryInfo() async {
    final batteryLevel = await _battery.batteryLevel;
    final isCharging = await _battery.isInBatterySaveMode;
    
    // 注意：实际项目中可能需要使用其他插件获取更详细的电池信息
    // 这里使用模拟数据
    return {
      'level': batteryLevel,
      'isCharging': isCharging,
      'temperature': 32.5, // 模拟数据
      'health': '良好', // 模拟数据
      'technology': 'Li-ion', // 模拟数据
    };
  }
}