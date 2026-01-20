class AllocationInfoModel {
  final String allocatedBy;
  final DateTime allocationDate;
  final int itemCategories;
  final int totalItems;

  const AllocationInfoModel({
    required this.allocatedBy,
    required this.allocationDate,
    required this.itemCategories,
    required this.totalItems,
  });

  String get formattedDate {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${allocationDate.day} ${months[allocationDate.month - 1]} ${allocationDate.year}';
  }
}

final List<AllocationInfoModel> sampleAllocationList = [
  AllocationInfoModel(
    allocatedBy: 'Jhoe Doe',
    allocationDate: DateTime(2025, 9, 20),
    itemCategories: 5,
    totalItems: 200,
  ),
];
