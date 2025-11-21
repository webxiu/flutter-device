import 'package:flutter/material.dart';
import '../models/system_info_model.dart';
import '../services/system_info_service.dart';
import '../widgets/device_info_widget.dart';
import '../widgets/battery_info_widget.dart';
import '../widgets/network_info_widget.dart';
import '../widgets/screen_info_widget.dart';
import '../widgets/storage_info_widget.dart';
import '../widgets/bluetooth_info_widget.dart';
import '../widgets/app_info_widget.dart';

/// 主页面
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SystemInfoService _systemInfoService = SystemInfoService();
  SystemInfoModel? _systemInfo;
  bool _isLoading = true;
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadSystemInfo();
      _setupListeners();
    });
  }

  void _setupListeners() {
    // 监听电池状态变化
    _systemInfoService.batteryStateStream.listen((_) {
      _refreshSystemInfo();
    });

    // 监听网络状态变化
    _systemInfoService.connectivityStream.listen((_) {
      _refreshSystemInfo();
    });
  }

  Future<void> _loadSystemInfo() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final mediaQuery = MediaQuery.of(context);
      final systemInfo = await _systemInfoService.getAllSystemInfo(mediaQuery);
      setState(() {
        _systemInfo = systemInfo;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('加载系统信息失败: $e')),
        );
      }
    }
  }

  Future<void> _refreshSystemInfo() async {
    if (_isRefreshing) return;
    
    setState(() {
      _isRefreshing = true;
    });

    try {
      final mediaQuery = MediaQuery.of(context);
      final systemInfo = await _systemInfoService.getAllSystemInfo(mediaQuery);
      setState(() {
        _systemInfo = systemInfo;
        _isRefreshing = false;
      });
    } catch (e) {
      setState(() {
        _isRefreshing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '系统信息监控',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: _isRefreshing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Icon(Icons.refresh),
            onPressed: _isRefreshing ? null : _refreshSystemInfo,
            tooltip: '刷新',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: _refreshSystemInfo,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DeviceInfoWidget(deviceInfo: _systemInfo?.deviceInfo),
                    BatteryInfoWidget(batteryInfo: _systemInfo?.batteryInfo),
                    NetworkInfoWidget(networkInfo: _systemInfo?.networkInfo),
                    ScreenInfoWidget(screenInfo: _systemInfo?.screenInfo),
                    StorageInfoWidget(storageInfo: _systemInfo?.storageInfo),
                    BluetoothInfoWidget(bluetoothInfo: _systemInfo?.bluetoothInfo),
                    AppInfoWidget(appInfo: _systemInfo?.appInfo),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
    );
  }
}

