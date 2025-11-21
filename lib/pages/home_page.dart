import 'package:flutter/material.dart';
import 'package:device_monitor/pages/battery_page.dart';
import 'package:device_monitor/pages/device_page.dart';
import 'package:device_monitor/pages/network_page.dart';
import 'package:device_monitor/pages/storage_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设备监控'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildCategoryCard(
            context,
            '设备信息',
            Colors.blue,
            Icons.devices,
            const DevicePage(),
          ),
          _buildCategoryCard(
            context,
            '电池信息',
            Colors.green,
            Icons.battery_full,
            const BatteryPage(),
          ),
          _buildCategoryCard(
            context,
            '网络信息',
            Colors.orange,
            Icons.network_check,
            const NetworkPage(),
          ),
          _buildCategoryCard(
            context,
            '存储信息',
            Colors.purple,
            Icons.sd_storage,
            const StoragePage(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context,
    String title,
    Color color,
    IconData icon,
    Widget destination,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.2),
                color.withOpacity(0.1),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: color,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey[800],
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}