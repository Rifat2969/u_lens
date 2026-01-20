/// Outlet model with route association for Visit Call screen
class OutletModel {
  final String id;
  final String name;
  final String outletCode;
  final String routeName;
  final String routeType;
  final String task;
  final String phone;
  final String address;
  final String status;
  final String channel;
  final double latitude;
  final double longitude;
  final bool isTodaysPJP;

  const OutletModel({
    required this.id,
    required this.name,
    required this.outletCode,
    required this.routeName,
    required this.routeType,
    required this.task,
    required this.phone,
    required this.address,
    required this.status,
    required this.channel,
    required this.latitude,
    required this.longitude,
    this.isTodaysPJP = false,
  });

  /// Check if outlet matches search query (route, code, or name)
  bool matchesSearch(String query) {
    if (query.isEmpty) return true;
    final lowerQuery = query.toLowerCase();
    return name.toLowerCase().contains(lowerQuery) ||
        outletCode.toLowerCase().contains(lowerQuery) ||
        routeName.toLowerCase().contains(lowerQuery);
  }
}

/// Route model grouping outlets
class RouteModel {
  final String name;
  final String type;
  final List<OutletModel> outlets;

  const RouteModel({
    required this.name,
    required this.type,
    required this.outlets,
  });

  int get totalOutlets => outlets.length;
  int get visitedOutlets => outlets.where((o) => o.status == 'Success').length;
  String get countsText => '$totalOutlets Outlets - $visitedOutlets Visited';

  /// Check if any outlet in route matches search
  bool hasMatchingOutlet(String query) {
    if (query.isEmpty) return true;
    return outlets.any((outlet) => outlet.matchesSearch(query));
  }

  /// Get matching outlets for search
  List<OutletModel> getMatchingOutlets(String query) {
    if (query.isEmpty) return outlets;
    return outlets.where((outlet) => outlet.matchesSearch(query)).toList();
  }
}

/// Mock data for routes and outlets
class VisitCallData {
  static List<RouteModel> getMockRoutes() {
    return [
      RouteModel(
        name: 'Gulshan 1',
        type: 'Urban',
        outlets: [
          const OutletModel(
            id: '1',
            name: 'Zakir Store',
            outletCode: 'JD97J9',
            routeName: 'Gulshan 1',
            routeType: 'Urban',
            task: 'CSDT, SOVM, SOS, SACHET',
            phone: '+880123456789',
            address: '123 Main Street, Gulshan',
            status: 'Success',
            channel: 'GBS',
            latitude: 23.7808875,
            longitude: 90.2792371,
            isTodaysPJP: true,
          ),
          const OutletModel(
            id: '2',
            name: 'Mahir Store',
            outletCode: 'JD97J2',
            routeName: 'Gulshan 1',
            routeType: 'Urban',
            task: 'POSM, SOS, SACHET',
            phone: '+880123456790',
            address: '456 Lake Road, Gulshan',
            status: 'Pending',
            channel: 'BGS',
            latitude: 23.7900000,
            longitude: 90.2800000,
          ),
          const OutletModel(
            id: '3',
            name: 'Rakib Store',
            outletCode: 'JD97J7',
            routeName: 'Gulshan 1',
            routeType: 'Urban',
            task: 'CSD, SOS, SACHET',
            phone: '+880123456791',
            address: '789 Park Avenue, Gulshan',
            status: 'Pending',
            channel: 'SBG',
            latitude: 23.7950000,
            longitude: 90.2850000,
          ),
        ],
      ),
      RouteModel(
        name: 'Gulshan 2',
        type: 'Urban',
        outlets: [
          const OutletModel(
            id: '4',
            name: 'Karim Grocery',
            outletCode: 'JD9629',
            routeName: 'Gulshan 2',
            routeType: 'Urban',
            task: 'SOVM, POSM',
            phone: '+880123456792',
            address: '101 Circle Road, Gulshan 2',
            status: 'Success',
            channel: 'GBS',
            latitude: 23.7920000,
            longitude: 90.2820000,
            isTodaysPJP: true,
          ),
          const OutletModel(
            id: '5',
            name: 'Rahim Mart',
            outletCode: 'JD9665',
            routeName: 'Gulshan 2',
            routeType: 'Urban',
            task: 'SOS, SACHET',
            phone: '+880123456793',
            address: '202 Avenue Road, Gulshan 2',
            status: 'Pending',
            channel: 'BGS',
            latitude: 23.7930000,
            longitude: 90.2830000,
          ),
        ],
      ),
      RouteModel(
        name: 'Banani',
        type: 'Urban',
        outlets: [
          const OutletModel(
            id: '6',
            name: 'Hasan Store',
            outletCode: 'BAN-001',
            routeName: 'Banani',
            routeType: 'Urban',
            task: 'POSM, CSD',
            phone: '+880123456794',
            address: '11 Block A, Banani',
            status: 'Success',
            channel: 'GBS',
            latitude: 23.7940000,
            longitude: 90.2840000,
          ),
          const OutletModel(
            id: '7',
            name: 'Jamal Grocery',
            outletCode: 'BAN-002',
            routeName: 'Banani',
            routeType: 'Urban',
            task: 'SOVM, SOS',
            phone: '+880123456795',
            address: '22 Block B, Banani',
            status: 'Pending',
            channel: 'SBG',
            latitude: 23.7960000,
            longitude: 90.2860000,
          ),
          const OutletModel(
            id: '8',
            name: 'Salam Shop',
            outletCode: 'BAN-003',
            routeName: 'Banani',
            routeType: 'Urban',
            task: 'SACHET, POSM',
            phone: '+880123456796',
            address: '33 Block C, Banani',
            status: 'Pending',
            channel: 'BGS',
            latitude: 23.7970000,
            longitude: 90.2870000,
            isTodaysPJP: true,
          ),
        ],
      ),
    ];
  }
}
