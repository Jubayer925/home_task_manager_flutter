import 'package:flutter/material.dart';
import 'package:alexavierhar_flutter/features/equity_insight/widget/your_mortage.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/features/equity_insight/widget/overpayment_dialogue.dart';

class FullScreenMortgageChartScreen extends StatefulWidget {
  final List<MortgageChartData> data1;
  final List<MortgageChartData> data2;
  final List<MortgageChartData> data3;
  final List<MortgageChartData> data4;
  final List<MortgageChartData> data5;
  final double maxYAxis;
  final double yInterval;
  final double maxXAxis;
  final double xInterval;

  const FullScreenMortgageChartScreen({
    Key? key,
    required this.data1,
    required this.data2,
    required this.data3,
    required this.data4,
    this.data5 = const [],
    required this.maxYAxis,
    required this.yInterval,
    required this.maxXAxis,
    required this.xInterval,
  }) : super(key: key);

  @override
  _FullScreenMortgageChartScreenState createState() => _FullScreenMortgageChartScreenState();
}

class _FullScreenMortgageChartScreenState extends State<FullScreenMortgageChartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SafeArea(
        child: RotatedBox(
          quarterTurns: 1,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: YourMortageWidget(
              data1: widget.data1,
              data2: widget.data2,
              data3: widget.data3,
              data4: widget.data4,
              data5: widget.data5,
              maxYAxis: widget.maxYAxis,
              yInterval: widget.yInterval,
              maxXAxis: widget.maxXAxis,
              xInterval: widget.xInterval,
              isFullScreen: true,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => OverPaymentDialogue(),
                );
              },
              rotedOnTap: () {
                Navigator.pop(context);
              },
            ),
          ),
        ),
      ),
    );
  }
}
