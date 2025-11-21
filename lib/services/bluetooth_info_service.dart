import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../models/bluetooth_info_model.dart';

/// 蓝牙信息服务
class BluetoothInfoService {
  Future<BluetoothInfoModel> getBluetoothInfo() async {
    try {
      final isSupported = await FlutterBluePlus.isSupported;
      
      if (!isSupported) {
        return BluetoothInfoModel(
          isSupported: false,
          isEnabled: false,
        );
      }

      final adapterState = await FlutterBluePlus.adapterState.first;
      final isEnabled = adapterState == BluetoothAdapterState.on;
      
      String adapterStateStr = 'Unknown';
      switch (adapterState) {
        case BluetoothAdapterState.unknown:
          adapterStateStr = '未知';
          break;
        case BluetoothAdapterState.off:
          adapterStateStr = '关闭';
          break;
        case BluetoothAdapterState.on:
          adapterStateStr = '开启';
          break;
        case BluetoothAdapterState.turningOn:
          adapterStateStr = '正在开启';
          break;
        case BluetoothAdapterState.turningOff:
          adapterStateStr = '正在关闭';
          break;
        case BluetoothAdapterState.unavailable:
          adapterStateStr = '不可用';
          break;
        case BluetoothAdapterState.unauthorized:
          adapterStateStr = '未授权';
          break;
      }

      String? address;
      String? adapterName;
      
      if (isEnabled) {
        try {
          // 注意：获取蓝牙适配器名称需要异步调用
          adapterName = await FlutterBluePlus.adapterName;
          // address 需要通过其他方式获取，这里暂时设为null
          address = null;
        } catch (e) {
          // 某些信息可能无法获取
        }
      }

      return BluetoothInfoModel(
        isSupported: isSupported,
        isEnabled: isEnabled,
        adapterName: adapterName,
        adapterState: adapterStateStr,
        address: address,
        type: 'BLE',
      );
    } catch (e) {
      return BluetoothInfoModel(
        isSupported: false,
        isEnabled: false,
      );
    }
  }
}

