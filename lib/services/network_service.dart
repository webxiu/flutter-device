import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:wifi_info_flutter/wifi_info_flutter.dart';

class NetworkService {
  final Connectivity _connectivity = Connectivity();
  final NetworkInfo _networkInfo = NetworkInfo();

  Future<Map<String, dynamic>> getNetworkInfo() async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      final wifiName = await _networkInfo.getWifiName();
      final wifiIP = await _networkInfo.getWifiIP();
      final wifiIPv6 = await _networkInfo.getWifiIPv6();
      final wifiBSSID = await _networkInfo.getWifiBSSID();
      
      // 模拟蜂窝网络IP和速度测试
      return {
        'connectionType': connectivityResult.name,
        'wifiName': wifiName ?? '未知',
        'wifiIP': wifiIP ?? '未知',
        'wifiIPv6': wifiIPv6 ?? '未知',
        'wifiMacAddress': wifiBSSID ?? '未知',
        'cellularIP': '10.0.0.1', // 模拟数据
        'downloadSpeed': 15.5, // 模拟数据 (Mbps)
        'uploadSpeed': 5.2, // 模拟数据 (Mbps)
      };
    } catch (e) {
      return {
        'error': '无法获取网络信息: $e',
      };
    }
  }
}