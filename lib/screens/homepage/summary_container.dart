import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:ubl/models/homepage_models/summary_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart' show AppTextStyles;
import 'package:ubl/utils/size_config.dart';
import 'package:ubl/widgets/diagonal_stripes_painter.dart';
import 'package:ubl/widgets/section_header.dart';

import '../../auth/auth_service.dart';
import '../day_summary/summary_screen.dart';

class StripedCircularProgress extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final double percent;
  final Color progressColor;
  final Color backgroundColor;
  final double stripeSpacing;
  final double stripeOpacity;

  const StripedCircularProgress({
    super.key,
    this.size = 104,
    this.strokeWidth = 13,

    required this.percent,
    this.progressColor = const Color(0xFF464892),
    this.backgroundColor = const Color(0xFFF2F2F7),
    this.stripeSpacing = 8,
    this.stripeOpacity = 0.10,
  });

  @override
  Widget build(BuildContext context) {
    final responsiveSize = SizeConfig.getWidth(size);
    final responsiveStroke = SizeConfig.getWidth(strokeWidth);

    return SizedBox(
      width: responsiveSize,
      height: responsiveSize,
      child: CustomPaint(
        painter: _StripedCircularProgressPainter(
          percent: percent,
          progressColor: progressColor,
          backgroundColor: backgroundColor,
          strokeWidth: responsiveStroke,
          stripeSpacing: stripeSpacing,
          stripeOpacity: stripeOpacity,
        ),
      ),
    );
  }
}

class _StripedCircularProgressPainter extends CustomPainter {
  final double percent;
  final Color progressColor;
  final Color backgroundColor;
  final double strokeWidth;
  final double stripeSpacing;
  final double stripeOpacity;

  _StripedCircularProgressPainter({
    required this.percent,
    required this.progressColor,
    required this.backgroundColor,
    required this.strokeWidth,
    required this.stripeSpacing,
    required this.stripeOpacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    // Draw background circle
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = backgroundColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );

    if (percent <= 0) return;

    final sweepAngle = 2 * math.pi * percent;
    final startAngle = -math.pi / 2;

    // Draw progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = progressColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Draw diagonal stripes using reusable painter
    DiagonalStripesPainter(
      stripeSpacing: stripeSpacing,
      opacity: stripeOpacity,
      clipPath: DiagonalStripesPainter.createArcClipPath(
        center: center,
        radius: radius,
        strokeWidth: strokeWidth,
        startAngle: startAngle,
        sweepAngle: sweepAngle,
      ),
    ).paint(canvas, size);
  }

  @override
  bool shouldRepaint(covariant _StripedCircularProgressPainter oldDelegate) {
    return oldDelegate.percent != percent ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.stripeSpacing != stripeSpacing ||
        oldDelegate.stripeOpacity != stripeOpacity;
  }
}

class SummaryContainer extends StatelessWidget {
  const SummaryContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final isFS = AuthService.isFS;
    final dashboardData = isFS ? MockSummaryData.fsData : MockSummaryData.cmData;

    return RepaintBoundary(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: SizeConfig.getSpacing(12)),
          _buildCard(dashboardData, isFS),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SectionHeader.seeDetails(
      title: "Today's Summary",
      onActionTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SummaryScreen())),
    );
  }

  Widget _buildCard(DashboardData dashboardData, bool isFS) {
    final padding = SizeConfig.getSpacing(16);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: DynamicColors.cardBackground,
        borderRadius: BorderRadius.circular(DynamicColors.cardRadius),
      ),
      child: isFS
          ? _buildFsSummaryTable()
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildOutletsRow(dashboardData),
                SizedBox(height: SizeConfig.getSpacing(12)),
                _buildProgressRow(dashboardData),
                if (dashboardData.compliance != null) ...[SizedBox(height: SizeConfig.getSpacing(12))],
              ],
            ),
    );
  }

  Widget _buildFsSummaryTable() {
    return Column(
      children: [
        Row(
          children: const [
            Expanded(
              flex: 3,
              child: Text(
                'Visit Call',
                style: TextStyle(
                  color: Color(0xFF1C1C1E),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                'Target',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF1C1C1E),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                'Achievement',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF1C1C1E),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                'Achv.%',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF1C1C1E),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.getSpacing(8)),
        ...allTodaySummaryFs.map(
          (item) => Column(
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      item.visitCall,
                      style: const TextStyle(
                        color: Color(0xFF1C1C1E),
                        fontSize: 14,
                        fontFamily: 'Fustat',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      item.target.toString(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF1C1C1E),
                        fontSize: 14,
                        fontFamily: 'Fustat',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      item.achievement.toString(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF1C1C1E),
                        fontSize: 14,
                        fontFamily: 'Fustat',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      '${item.achievementAccuracy}%',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF1C1C1E),
                        fontSize: 14,
                        fontFamily: 'Fustat',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: SizeConfig.getSpacing(4)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOutletsRow(DashboardData data) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Total outlets', style: AppTextStyles.bodyText),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '${data.visitedOutlets}', style: AppTextStyles.bodyText),
              TextSpan(text: '/${data.totalOutlets}', style: AppTextStyles.secondaryNumber),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProgressRow(DashboardData data) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        StripedCircularProgress(
          percent: data.progressPercentage,
          progressColor: DynamicColors.primaryColor,
          backgroundColor: DynamicColors.backgroundColor,
        ),
        SizedBox(width: SizeConfig.getSpacing(16)),
        Expanded(
          child: Column(
            children: data.summaryList.asMap().entries.map((entry) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: entry.key < data.summaryList.length - 1 ? SizeConfig.getSpacing(8) : 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(entry.value.data, style: AppTextStyles.secondaryText),
                    Text(
                      entry.value.value,
                      style: AppTextStyles.secondaryText.copyWith(textBaseline: TextBaseline.alphabetic),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
