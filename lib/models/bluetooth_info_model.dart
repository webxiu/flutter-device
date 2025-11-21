/// 蓝牙信息模型
class BluetoothInfoModel {
  final bool? isSupported;
  final bool? isEnabled;
  final String? adapterName;
  final String? adapterState;
  final String? address;
  final String? type;

  BluetoothInfoModel({
    this.isSupported,
    this.isEnabled,
    this.adapterName,
    this.adapterState,
    this.address,
    this.type,
  });
}

