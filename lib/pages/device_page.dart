import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:device_monitor/services/device_service.dart';
import 'package:device_monitor/widgets/category_card.dart';
import 'package:device_monitor/widgets/info_item.dart';

class DevicePage extends StatefulWidget {
  const DevicePage({super.key});

  @override
  State<DevicePage> createState() => _DevicePageState();
}

class _DevicePageState extends State<DevicePage> {
  final DeviceService _deviceService = DeviceService();
  Map<String, dynamic>? _deviceInfo;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDeviceInfo();
  }

  Future<void> _loadDeviceInfo() async {
    setState(() {
      _isLoading = true;
    });
    final info = await _deviceService.getDeviceInfo();
    setState(() {
      _deviceInfo = info;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设备信息'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  CategoryCard(
                    title: '基本信息',
                    color: Colors.blue,
                    child: Column(
                      children: [
                        InfoItem(
                          label: '设备型号',
                          value: _deviceInfo?['model'] ?? '未知',
                        ),
                        InfoItem(
                          label: '制造商',
                          value: _deviceInfo?['manufacturer'] ?? '未知',
                        ),
                        InfoItem(
                          label: '操作系统',
                          value: _deviceInfo?['osVersion'] ?? '未知',
                        ),
                        InfoItem(
                          label: 'SDK版本',
                          value: _deviceInfo?['sdkVersion'] ?? '未知',
                        ),
                        InfoItem(
                          label: '序列号',
                          value: _deviceInfo?['serialNumber'] ?? '未知',
                        ),
                        InfoItem(
                          label: '硬件',
                          value: _deviceInfo?['hardware'] ?? '未知',
                        ),
                      ],
                    ),
                  ),
                  if (_deviceInfo?['isPhysicalDevice'] == false)
                    CategoryCard(
                      title: '模拟器信息',
                      color: Colors.red,
                      child: const Text('当前运行在模拟器上'),
                    ),
                ],
              ),
            ),
    );
  }
}