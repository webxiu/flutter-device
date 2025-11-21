import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import '../models/network_info_model.dart';

/// 网络信息服务
class NetworkInfoService {
  final Connectivity _connectivity = Connectivity();
  final NetworkInfo _networkInfo = NetworkInfo();

  Future<NetworkInfoModel> getNetworkInfo() async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      String connectionType = 'Unknown';
      
      switch (connectivityResult) {
        case ConnectivityResult.mobile:
          connectionType = '移动网络';
          break;
        case ConnectivityResult.wifi:
          connectionType = 'WiFi';
          break;
        case ConnectivityResult.ethernet:
          connectionType = '以太网';
          break;
        case ConnectivityResult.none:
          connectionType = '无连接';
          break;
        default:
          connectionType = 'Unknown';
      }

      String? wifiName;
      String? wifiBSSID;
      String? wifiIP;
      String? wifiIPv6;
      String? wifiSubmask;
      String? wifiBroadcast;
      String? wifiGatewayIP;
      String? wifiGatewayIPv6;
      int? wifiLinkSpeed;
      int? wifiRSSI;

      String? cellularIP;
      String? cellularIPv6;
      String? cellularSubmask;
      String? cellularBroadcast;
      String? cellularGatewayIP;
      String? cellularGatewayIPv6;

      if (Platform.isAndroid || Platform.isIOS) {
        try {
          if (connectivityResult == ConnectivityResult.wifi) {
            // 注意：network_info_plus 不提供 WiFi 名称和 BSSID
            // 这些信息需要额外的权限和平台特定代码
            wifiName = null; // 需要通过平台通道获取
            wifiBSSID = null; // 需要通过平台通道获取
            wifiIP = await _networkInfo.getWifiIP();
            wifiIPv6 = await _networkInfo.getWifiIPv6();
            wifiSubmask = await _networkInfo.getWifiSubmask();
            wifiBroadcast = await _networkInfo.getWifiBroadcast();
            wifiGatewayIP = await _networkInfo.getWifiGatewayIP();
            // 注意：network_info_plus 4.1.0 不提供 getWifiGatewayIPv6 方法
            wifiGatewayIPv6 = null;
            wifiLinkSpeed = null; // 需要通过平台通道获取
            wifiRSSI = null; // 需要通过平台通道获取
          } else if (connectivityResult == ConnectivityResult.mobile) {
            cellularIP = await _networkInfo.getWifiIP(); // 注意：这个API可能返回移动网络IP
            cellularIPv6 = await _networkInfo.getWifiIPv6();
            cellularSubmask = await _networkInfo.getWifiSubmask();
            cellularBroadcast = await _networkInfo.getWifiBroadcast();
            cellularGatewayIP = await _networkInfo.getWifiGatewayIP();
            // 注意：network_info_plus 4.1.0 不提供 getWifiGatewayIPv6 方法
            cellularGatewayIPv6 = null;
          }
        } catch (e) {
          // 某些信息可能无法获取
        }
      }

      return NetworkInfoModel(
        connectionType: connectionType,
        wifiName: wifiName,
        wifiBSSID: wifiBSSID,
        wifiIP: wifiIP,
        wifiIPv6: wifiIPv6,
        wifiSubmask: wifiSubmask,
        wifiBroadcast: wifiBroadcast,
        wifiGatewayIP: wifiGatewayIP,
        wifiGatewayIPv6: wifiGatewayIPv6,
        wifiLinkSpeed: wifiLinkSpeed,
        wifiRSSI: wifiRSSI,
        cellularIP: cellularIP,
        cellularIPv6: cellularIPv6,
        cellularSubmask: cellularSubmask,
        cellularBroadcast: cellularBroadcast,
        cellularGatewayIP: cellularGatewayIP,
        cellularGatewayIPv6: cellularGatewayIPv6,
        networkSpeed: null, // 需要额外的包来获取网络速度
      );
    } catch (e) {
      return NetworkInfoModel();
    }
  }

  Stream<ConnectivityResult> get connectivityStream => _connectivity.onConnectivityChanged;
}

