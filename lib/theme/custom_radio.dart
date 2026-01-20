import 'package:flutter/material.dart';
import 'package:ubl/theme/colors.dart';

class CustomRadio extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;
  final String label;
  final TextStyle? labelStyle;

  const CustomRadio({super.key, required this.selected, required this.onTap, required this.label, this.labelStyle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: Row(
        children: [
          Container(
            margin: EdgeInsetsGeometry.symmetric(vertical: 8),
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: DynamicColors.primaryColor, width: selected ? 7 : 2),
            ),
            child: Center(
              child: selected
                  ? Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 10),
          Text(label, style: labelStyle),
        ],
      ),
    );
  }
}
