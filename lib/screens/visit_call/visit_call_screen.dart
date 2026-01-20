import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ubl/models/visit_call_models/outlet_model.dart';
import 'package:ubl/models/visit_call_models/store_details_model.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/visit_call_models/visit_call_filter_model.dart';
import '../../theme/colors.dart';
import 'outlet_details.dart';

class VisitCallScreen extends StatefulWidget {
  const VisitCallScreen({super.key});

  @override
  State<VisitCallScreen> createState() => _VisitCallScreenState();
}

class _VisitCallScreenState extends State<VisitCallScreen> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final Map<int, AnimationController> _controllers = {};
  final Map<int, Animation<double>> _animations = {};
  final Set<int> _expandedIndexes = {};
  final Map<String, bool> _filterSelections = {};

  String _searchQuery = '';
  Timer? _debounceTimer;
  String? _focusedOutletId;

  late List<RouteModel> _routes;
  List<RouteModel> _filteredRoutes = [];

  @override
  void initState() {
    super.initState();
    _routes = VisitCallData.getMockRoutes();
    _filteredRoutes = _routes;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      _performSearch(_searchController.text);
    });
  }

  void _performSearch(String query) {
    setState(() {
      _searchQuery = query.trim();
      _focusedOutletId = null;

      if (_searchQuery.isEmpty) {
        _filteredRoutes = _routes;
        return;
      }

      _filteredRoutes = _routes.where((route) => route.hasMatchingOutlet(_searchQuery)).toList();

      for (int i = 0; i < _filteredRoutes.length; i++) {
        final matchingOutlets = _filteredRoutes[i].getMatchingOutlets(_searchQuery);
        if (matchingOutlets.isNotEmpty) {
          if (!_expandedIndexes.contains(i)) {
            _toggleExpand(i);
          }
          _focusedOutletId ??= matchingOutlets.first.id;
        }
      }
    });
  }

  void _toggleExpand(int index) {
    if (!_controllers.containsKey(index)) {
      _controllers[index] = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
      _animations[index] = CurvedAnimation(parent: _controllers[index]!, curve: Curves.easeInOut);
    }

    setState(() {
      if (_expandedIndexes.contains(index)) {
        _expandedIndexes.remove(index);
        _controllers[index]?.reverse();
      } else {
        _expandedIndexes.add(index);
        _controllers[index]?.forward();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Visit Call"),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 16),
            Expanded(child: _filteredRoutes.isEmpty ? _buildEmptyState() : _buildRoutesList()),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 40,
      decoration: ShapeDecoration(
        color: DynamicColors.cardBackground,
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: Color(0xFFBFBFBF)),
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          SvgPicture.asset('assets/svg_icons/search.svg', width: 24, height: 24),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(
                color: Color(0xFF1C1C1E),
                fontSize: 14,
                fontFamily: 'Fustat',
                fontWeight: FontWeight.w500,
              ),
              decoration: const InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(
                  color: Color(0xFF626265),
                  fontSize: 14,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w500,
                  height: 1.50,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (_searchQuery.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();
                _performSearch('');
              },
              child: const Icon(Icons.close, size: 24, color: Color(0xFF626265)),
            ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: _showFilterBottomSheet,
            child: SvgPicture.asset('assets/svg_icons/filter.svg', width: 24, height: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 64, color: DynamicColors.textTertiary),
          const SizedBox(height: 16),
          Text('No outlets found', style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.textTertiary)),
          const SizedBox(height: 8),
          const Text('Try a different search term', style: AppTextStyles.bodysubtitleText),
        ],
      ),
    );
  }

  Widget _buildRoutesList() {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: _filteredRoutes.length,
      itemBuilder: (context, index) {
        return RepaintBoundary(child: _buildRouteItem(_filteredRoutes[index], index));
      },
    );
  }

  Widget _buildRouteItem(RouteModel route, int index) {
    final isExpanded = _expandedIndexes.contains(index);
    final animation = _animations[index] ?? const AlwaysStoppedAnimation(0.0);
    final matchingOutlets = _searchQuery.isEmpty ? route.outlets : route.getMatchingOutlets(_searchQuery);

    return Column(
      children: [
        GestureDetector(
          onTap: () => _toggleExpand(index),
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            height: 63, // Always 63px height for route cards
            decoration: ShapeDecoration(
              color: DynamicColors.cardBackground,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        route.name,
                        style: const TextStyle(
                          color: Color(0xFF1C1C1E),
                          fontSize: 14,
                          fontFamily: 'Fustat',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _searchQuery.isEmpty ? route.countsText : '${matchingOutlets.length} matching outlets',
                        style: const TextStyle(
                          color: Color(0xFF48484A),
                          fontSize: 12,
                          fontFamily: 'Fustat',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(isExpanded ? Icons.remove : Icons.add, color: DynamicColors.primaryColor, size: 24),
              ],
            ),
          ),
        ),
        ClipRect(
          child: SizeTransition(
            sizeFactor: animation,
            axisAlignment: -1,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: matchingOutlets.map((outlet) => RepaintBoundary(child: _buildOutletItem(outlet))).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOutletItem(OutletModel outlet) {
    final isFocused = _focusedOutletId == outlet.id;
    final isSuccess = outlet.status == 'Success';

    return GestureDetector(
      onTap: () => _onOutletTap(outlet),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        height: 80,
        decoration: ShapeDecoration(
          color: isFocused ? DynamicColors.primaryColor.withValues(alpha: 0.1) : DynamicColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isFocused ? const BorderSide(color: DynamicColors.primaryColor, width: 2) : BorderSide.none,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => _openMaps(outlet),
              child: Container(
                width: 48,
                height: 48,
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  color: const Color(0xFFF2F2F7),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/pinned_location.jpg'),
                    fit: BoxFit.cover,
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(400)),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          '${outlet.name} (${outlet.outletCode})',
                          style: const TextStyle(
                            color: Color(0xFF1C1C1E),
                            fontSize: 14,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (outlet.isTodaysPJP) ...[
                        const SizedBox(width: 4),
                        Container(
                          width: 13,
                          height: 13,
                          decoration: const ShapeDecoration(color: Color(0xFF464892), shape: OvalBorder()),
                          alignment: Alignment.center,
                          child: const Text(
                            'P',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Task : ${outlet.task}',
                    style: const TextStyle(
                      color: Color(0xFF48484A),
                      fontSize: 12,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            SvgPicture.asset(isSuccess ? 'assets/svg_icons/check.svg' : 'assets/svg_icons/warning.svg'),
          ],
        ),
      ),
    );
  }

  void _onOutletTap(OutletModel outlet) {
    {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => OutletDetails(store: _convertToStoreDetails(outlet))),
      );
    }
  }

  Future<void> _openMaps(OutletModel outlet) async {
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=${outlet.latitude},${outlet.longitude}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not open Google Maps')));
      }
    }
  }

  StoreDetailsModel _convertToStoreDetails(OutletModel outlet) {
    return StoreDetailsModel(
      name: outlet.name,
      task: outlet.task,
      phone: outlet.phone,
      address: outlet.address,
      status: outlet.status,
      channel: outlet.channel,
      outletCode: outlet.outletCode,
      storeID: outlet.id,
      latitude: outlet.latitude,
      longitude: outlet.longitude,
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: DynamicColors.cardBackground,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.6,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(top: 8),
                      width: 44,
                      height: 4,
                      decoration: ShapeDecoration(
                        color: const Color(0xFFDEDEDE),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text("Filter by", style: AppTextStyles.appbarText.copyWith(color: DynamicColors.primaryColor)),
                  const SizedBox(height: 16),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFilterSection(
                            "Route Type",
                            VisitCallFilterModel.defaultFilters().routeTypes,
                            setSheetState,
                          ),
                          const SizedBox(height: 16),
                          _buildFilterSection(
                            "Route Name",
                            VisitCallFilterModel.defaultFilters().routeNames,
                            setSheetState,
                          ),
                          const SizedBox(height: 16),
                          _buildFilterSection(
                            "PJP Type",
                            VisitCallFilterModel.defaultFilters().pjpTypes,
                            setSheetState,
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomButtonStyles.whiteHalfButton(
                            onPressed: () => Navigator.pop(context),
                            text: "Cancel",
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: CustomButtonStyles.blueHalfButton(
                            onPressed: () => Navigator.pop(context),
                            text: "Done",
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFilterSection(String title, List<FilterOption> options, StateSetter setSheetState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF1C1C1E),
            fontSize: 16,
            fontFamily: 'Fustat',
            fontWeight: FontWeight.w600,
          ),
        ),
        ...options.map((option) {
          return GestureDetector(
            onTap: () =>
                setSheetState(() => _filterSelections[option.label] = !(_filterSelections[option.label] ?? false)),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Checkbox(
                    value: _filterSelections[option.label] ?? false,
                    activeColor: DynamicColors.primaryColor,
                    side: const BorderSide(color: DynamicColors.primaryColor, width: 2),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                    onChanged: (value) => setSheetState(() => _filterSelections[option.label] = value ?? false),
                  ),
                  Expanded(child: Text(option.label, style: AppTextStyles.secondaryText)),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
