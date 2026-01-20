class NavBarModel {
  final String icon;
  final String label;

  NavBarModel({required this.icon, required this.label});

  static final List<NavBarModel> navItemsCM = [
    NavBarModel(icon: 'assets/svg_icons/home.svg', label: 'Home'),
    NavBarModel(icon: 'assets/svg_icons/package.svg', label: 'Materials'),
    NavBarModel(icon: 'assets/svg_icons/MapPinArea.svg', label: 'Visit'),
    NavBarModel(icon: 'assets/svg_icons/ClipboardText.svg', label: 'Reports'),
    NavBarModel(icon: 'assets/svg_icons/User.svg', label: 'Profile'),
  ];

  static final List<NavBarModel> navItemsFS = [
    NavBarModel(icon: 'assets/svg_icons/home.svg', label: 'Home'),
    NavBarModel(icon: 'assets/svg_icons/task.svg', label: 'Task'),
    NavBarModel(icon: 'assets/svg_icons/people.svg', label: 'Team'),
    NavBarModel(icon: 'assets/svg_icons/ClipboardText.svg', label: 'Reports'),
    NavBarModel(icon: 'assets/svg_icons/User.svg', label: 'Profile'),
  ];
}
