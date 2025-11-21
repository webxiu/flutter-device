import 'package:flutter/material.dart';
import 'package:device_monitor/services/battery_service.dart';
import 'package:device_monitor/utils/formatters.dart';
import 'package:device_monitor/widgets/category_card.dart';
import 'package:device_monitor/widgets/info_item.dart';

class BatteryPage extends StatefulWidget {
  const BatteryPage({super.key});

  @override
  State<BatteryPage> createState() => _BatteryPageState();
}

class _BatteryPageState extends State<BatteryPage> {
  final BatteryService _batteryService = BatteryService();
  Map<String, dynamic>? _batteryInfo;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBatteryInfo();
  }

  Future<void> _loadBatteryInfo() async {
    setState(() {
      _isLoading = true;
    });
    final info = await _batteryService.getBatteryInfo();
    setState(() {
      _batteryInfo = info;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('电池信息'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  CategoryCard(
                    title: '电池状态',
                    color: Colors.green,
                    child: Column(
                      children: [
                        InfoItem(
                          label: '电量',
                          value: '${_batteryInfo?['level']}%',
                        ),
                        InfoItem(
                          label: '充电状态',
                          value: _batteryInfo?['isCharging'] ? '充电中' : '未充电',
                        ),
                        InfoItem(
                          label: '温度',
                          value: Formatters.formatTemperature(
                              _batteryInfo?['temperature'] ?? 0),
                        ),
                        InfoItem(
                          label: '健康状态',
                          value: _batteryInfo?['health'] ?? '未知',
                        ),
                        InfoItem(
                          label: '电池类型',
                          value: _batteryInfo?['technology'] ?? '未知',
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