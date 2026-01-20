class VisitCallFilterModel {
  List<FilterOption> routeTypes;
  List<FilterOption> routeNames;
  List<FilterOption> pjpTypes;

  VisitCallFilterModel({required this.routeTypes, required this.routeNames, required this.pjpTypes});

  factory VisitCallFilterModel.defaultFilters() {
    return VisitCallFilterModel(
      routeTypes: [
        FilterOption(label: "Today's Route"),
        FilterOption(label: "Pending Route"),
      ],
      routeNames: [
        FilterOption(label: "Dhaka to Sylhet Expressway"),
        FilterOption(label: "Chittagong Coastal Road"),
        FilterOption(label: "Rajshahi River Route"),
        FilterOption(label: "Khulna Greenway"),
      ],
      pjpTypes: [
        FilterOption(label: "PJP"),
        FilterOption(label: "Non - PJP"),
      ],
    );
  }
}

class FilterOption {
  String label;

  FilterOption({required this.label});
}
