import 'package:flutter/material.dart';
import 'package:device_monitor/services/network_service.dart';
import 'package:device_monitor/utils/formatters.dart';
import 'package:device_monitor/widgets/category_card.dart';
import 'package:device_monitor/widgets/info_item.dart';

class NetworkPage extends StatefulWidget {
  const NetworkPage({super.key});

  @override
  State<NetworkPage> createState() => _NetworkPageState();
}

class _NetworkPageState extends State<NetworkPage> {
  final NetworkService _networkService = NetworkService();
  Map<String, dynamic>? _networkInfo;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadNetworkInfo();
  }

  Future<void> _loadNetworkInfo() async {
    setState(() {
      _isLoading = true;
    });
    final info = await _networkService.getNetworkInfo();
    setState(() {
      _networkInfo = info;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('网络信息'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  CategoryCard(
                    title: '连接信息',
                    color: Colors.orange,
                    child: Column(
                      children: [
                        InfoItem(
                          label: '连接类型',
                          value: _networkInfo?['connectionType'] ?? '未知',
                        ),
                        InfoItem(
                          label: 'WiFi名称',
                          value: _networkInfo?['wifiName'] ?? '未知',
                        ),
                        InfoItem(
                          label: 'WiFi IP地址',
                          value: _networkInfo?['wifiIP'] ?? '未知',
                        ),
                        InfoItem(
                          label: 'WiFi IPv6地址',
                          value: _networkInfo?['wifiIPv6'] ?? '未知',
                        ),
                        InfoItem(
                          label: 'WiFi MAC地址',
                          value: _networkInfo?['wifiMacAddress'] ?? '未知',
                        ),
                        InfoItem(
                          label: '蜂窝网络IP',
                          value: _networkInfo?['cellularIP'] ?? '未知',
                        ),
                      ],
                    ),
                  ),
                  CategoryCard(
                    title: '速度测试',
                    color: Colors.amber,
                    child: Column(
                      children: [
                        InfoItem(
                          label: '下载速度',
                          value: Formatters.formatSpeed(
                              _networkInfo?['downloadSpeed'] ?? 0),
                        ),
                        InfoItem(
                          label: '上传速度',
                          value: Formatters.formatSpeed(
                              _networkInfo?['uploadSpeed'] ?? 0),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}