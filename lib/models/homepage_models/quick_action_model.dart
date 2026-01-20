class QuickActions {
  String action;
  QuickActions({required this.action});
}

List<QuickActions> cmActions = [
  QuickActions(action: "Visit Call"),
  QuickActions(action: "Inventory"),
  QuickActions(action: "AI Results"),
  QuickActions(action: "Upload"),
];

List<QuickActions> fsActions = [
  QuickActions(action: "Visit Call"),
  QuickActions(action: "Material Allocation"),
  QuickActions(action: "Location Validation"),
  QuickActions(action: "Payment Monitoring"),
  QuickActions(action: "Challenge"),
  QuickActions(action: "Leave Management"),
  QuickActions(action: "Upload") /*
  QuickActions(action: "Team Summary"),
  QuickActions(action: "Training Materials"),
  QuickActions(action: "Payment Monitoring"),
  QuickActions(action: ""),*/,
];

List<QuickActions> allActions = cmActions;
