import 'package:flutter/material.dart';
import 'package:device_monitor/services/storage_service.dart';
import 'package:device_monitor/utils/formatters.dart';
import 'package:device_monitor/widgets/category_card.dart';
import 'package:device_monitor/widgets/info_item.dart';

class StoragePage extends StatefulWidget {
  const StoragePage({super.key});

  @override
  State<StoragePage> createState() => _StoragePageState();
}

class _StoragePageState extends State<StoragePage> {
  final StorageService _storageService = StorageService();
  Map<String, dynamic>? _storageInfo;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStorageInfo();
  }

  Future<void> _loadStorageInfo() async {
    setState(() {
      _isLoading = true;
    });
    final info = await _storageService.getStorageInfo();
    setState(() {
      _storageInfo = info;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('存储信息'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  CategoryCard(
                    title: '存储空间',
                    color: Colors.purple,
                    child: Column(
                      children: [
                        InfoItem(
                          label: '总空间',
                          value: Formatters.formatBytes(
                              _storageInfo?['total'] ?? 0, 2),
                        ),
                        InfoItem(
                          label: '已用空间',
                          value: Formatters.formatBytes(
                              _storageInfo?['used'] ?? 0, 2),
                        ),
                        InfoItem(
                          label: '可用空间',
                          value: Formatters.formatBytes(
                              _storageInfo?['free'] ?? 0, 2),
                        ),
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: (_storageInfo?['used'] ?? 0) /
                              (_storageInfo?['total'] ?? 1),
                          backgroundColor: Colors.purple[100],
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(Colors.purple),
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