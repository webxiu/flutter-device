/// 存储信息模型
class StorageInfoModel {
  final double? totalSpace;
  final double? freeSpace;
  final double? usedSpace;
  final double? totalSpaceGB;
  final double? freeSpaceGB;
  final double? usedSpaceGB;
  final double? usagePercent;

  StorageInfoModel({
    this.totalSpace,
    this.freeSpace,
    this.usedSpace,
    this.totalSpaceGB,
    this.freeSpaceGB,
    this.usedSpaceGB,
    this.usagePercent,
  });
}

