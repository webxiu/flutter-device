import 'package:disk_space/disk_space.dart';

class StorageService {
  Future<Map<String, dynamic>> getStorageInfo() async {
    try {
      final total = await DiskSpace.getTotalDiskSpace;
      final free = await DiskSpace.getFreeDiskSpace;
      final used = total - free;
      
      return {
        'total': total,
        'free': free,
        'used': used,
      };
    } catch (e) {
      return {
        'error': '无法获取存储信息: $e',
      };
    }
  }
}