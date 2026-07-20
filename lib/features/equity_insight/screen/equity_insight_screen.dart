import 'package:alexavierhar_flutter/common/widgets/cuatom_app_bar.dart';
import 'package:alexavierhar_flutter/features/equity_insight/widget/add_mortagage_details.dart';
import 'package:alexavierhar_flutter/features/equity_insight/widget/trends_overview.dart';
import 'package:alexavierhar_flutter/features/equity_insight/widget/your_mortage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import '../../../common/widgets/custom_drawer.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';

import '../../../util/text_style/app_text_style.dart';
import '../../dashboard/widget/countdown.dart';
import '../../settings/controller/settings_controller.dart';
import '../controller/add_mortgage_controller.dart';
import '../widget/alert_message.dart';
import '../widget/overpayment_dialogue.dart';
import '../widget/saved_container.dart';
import '../widget/value_widget.dart';
import 'package:alexavierhar_flutter/features/equity_insight/screen/full_screen_mortgage_chart_screen.dart';

class EquityInsightScreen extends StatelessWidget {
  static const String routeName = '/equity_insight_screen';

  const EquityInsightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddMortgageController controller =
        Get.isRegistered<AddMortgageController>()
            ? Get.find<AddMortgageController>()
            : Get.put(AddMortgageController(
                dioClient: Get.find(), equityInsideRepo: Get.find()));
    final SettingsController settingsController = Get.find<SettingsController>();

    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      drawer: MyCustomDrawer(),
      appBar: CustomAppBar(
        title: 'Equity Insight',
        action: Obx(() {
          settingsController.currentUserAccess.value;
          
          bool hasMortgageData = controller.mortgageDataModel?.data != null && 
                                 controller.mortgageDataModel?.success == true &&
                                 controller.mortgageDataModel?.data?.mortgageId != null;

          return GestureDetector(
            onTap: () async {
              if (settingsController.hasAddAccess("Equity Insight")) {
                if (hasMortgageData) {
                  await controller.fetchPreviewMortgageData();
                }
                showDialog(
                  context: context,
                  builder: (context) => AddMortgageDialogue(),
                );
              } else {
                settingsController.showAddDeniedMessage();
              }
            },
            child: hasMortgageData ?
            Container(
                height: 30.h,
                width: 30.w,
                decoration: BoxDecoration(
                  color: AppColors.btnColor,
                  borderRadius: BorderRadius.circular(8.r)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7.0),
                  child: SvgPicture.asset(AppImages.editIcon,color: AppColors.whiteColor,),
                )) :
            SvgPicture.asset(AppImages.taskIcn,),
          );
        }),
      ),


      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Obx(() {
            if (controller.isLoadingData.value) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Column(
                  children: [
                    SizedBox(height: 20.h),
                    Container(
                        height: 100.h,
                        decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(16.r))),
                    SizedBox(height: 20.h),


                    Row(children: [
                      Expanded(
                          child: Container(
                              height: 140.h,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16.r)))),
                      SizedBox(width: 12.w),
                      Expanded(
                          child: Container(
                              height: 140.h,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16.r)))),
                    ]),

                    SizedBox(height: 12.h),
                    Row(children: [
                      Expanded(
                          child: Container(
                              height: 140.h,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16.r)))),
                      SizedBox(width: 12.w),
                      Expanded(child: SizedBox()),
                    ]),
                    SizedBox(height: 35.h),
                    Container(
                        height: 200.h,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.r))),
                    SizedBox(height: 35.h),
                    Container(
                        height: 350.h,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.r))),
                    SizedBox(height: 35.h),
                    Container(
                        height: 400.h,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.r))),
                    SizedBox(height: 35.h),
                    Container(
                        height: 100.h,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.r))),
                    SizedBox(height: 35.h),
                  ],
                ),
              );
            }

            if (controller.mortgageDataModel == null ||
                controller.mortgageDataModel?.data == null ||
                controller.mortgageDataModel?.success == false) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        SizedBox(height: 80.h,),

                        Image.asset(
                          AppImages.equityInsightEmpty,
                          height: 100.h,
                          width: 100.w,
                        ),

                        SizedBox(height: 14.h),

                        Text(
                          "See your home's value grow",
                          textAlign: TextAlign.center,
                          style: AppTextStyle.title18().copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(height: 9.h),

                        Text(
                          "Tap '+' to add your property and mortgage information, and track your equity and home value overtime",
                          textAlign: TextAlign.center,
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            color: const Color(0xff121212).withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );


            }

            var apiData = controller.mortgageDataModel?.data;
            var mc = apiData?.mortgageCountdown;
            var to = apiData?.trendsOverview;
            var mdc = apiData?.overpaymentSimulator?.chartData;
            var impact = apiData?.overpaymentSimulator?.impact;

            // calculating initial values for equity
            double maxChartValue = apiData?.propertyValue?.toDouble() ?? 350000;
            double maxMonths = 0;
            if (mdc != null && mdc.isNotEmpty) {
              for (var data in mdc) {
                double baseBal = data.baseSchedule?.balance?.toDouble() ?? 0;
                double baseEq = data.baseSchedule?.equity?.toDouble() ?? 0;
                double simBal = data.overpaymentSimulator?.balance?.toDouble() ?? 0;
                double simEq = data.overpaymentSimulator?.equity?.toDouble() ?? 0;
                double propVal = data.propertyValuation?.toDouble() ?? 0;
                double m = data.month?.toDouble() ?? 0;
                
                if (baseBal > maxChartValue) maxChartValue = baseBal;
                if (baseEq > maxChartValue) maxChartValue = baseEq;
                if (simBal > maxChartValue) maxChartValue = simBal;
                if (simEq > maxChartValue) maxChartValue = simEq;
                if (propVal > maxChartValue) maxChartValue = propVal;
                if (m > maxMonths) maxMonths = m;
              }
            }

            // Calculate Y axis dynamically with tighter padding (highest * 1.1)
            double maxChartValueK = maxChartValue / 1000;
            double targetMaxY = maxChartValueK * 1.1;
            double rawYInterval = targetMaxY / 5;
            
            double yInterval = 10;
            if (rawYInterval > 0) {
              double magnitude = 1;
              double temp = rawYInterval;
              while (temp > 10) {
                temp /= 10;
                magnitude *= 10;
              }
              while (temp < 1 && temp > 0) {
                temp *= 10;
                magnitude /= 10;
              }
              
              double step = temp;
              if (step <= 1) step = 1;
              else if (step <= 2) step = 2;
              else if (step <= 2.5) step = 2.5;
              else if (step <= 5) step = 5;
              else step = 10;
              
              yInterval = step * magnitude;
            }
            double maxYAxis = yInterval * 5;

            // Calculate X axis dynamically
            double maxYears = maxMonths / 12;
            double maxXAxis = ((maxYears / 5).ceil() * 5).toDouble();
            if (maxXAxis < 5) maxXAxis = 5; // Ensure at least 5 years
            double xInterval = 5;

            List<MortgageChartData> data1 = [];
            List<MortgageChartData> data2 = [];
            List<MortgageChartData> data3 = [];
            List<MortgageChartData> data4 = [];

            if (mdc != null && mdc.isNotEmpty) {
              double lastSimEq = 0;
              double prevBaseBal = -1;
              double prevSimBal = -1;
              bool hasStoppedSim = false;
              
              int step = mdc.length > 20 ? (mdc.length ~/ 20) : 1;

              for (int i = 0; i < mdc.length; i++) {
                var data = mdc[i];
                double year = (data.month ?? 0) / 12;
                double propVal = (data.propertyValuation?.toDouble() ?? 0) / 1000;
                double baseBal = (data.baseSchedule?.balance?.toDouble() ?? 0) / 1000;
                double baseEq = (data.baseSchedule?.equity?.toDouble() ?? 0) / 1000;
                
                double simBal = 0;
                double simEq = propVal;

                if (data.overpaymentSimulator != null) {
                  simBal = (data.overpaymentSimulator?.balance?.toDouble() ?? 0) / 1000;
                  simEq = (data.overpaymentSimulator?.equity?.toDouble() ?? 0) / 1000;
                  lastSimEq = simEq;
                } else {
                  simBal = 0;
                  simEq = lastSimEq > 0 ? lastSimEq : propVal;
                }

                bool isBasePayoff = (baseBal == 0 && prevBaseBal > 0);
                bool isSimPayoff = (simBal == 0 && prevSimBal > 0);

                if (i == 0 || i == mdc.length - 1 || i % step == 0 || isBasePayoff || isSimPayoff) {
                  data1.add(MortgageChartData(year, baseBal)); // Base Schedule Balance -> Solid Blue Line
                  data3.add(MortgageChartData(year, baseEq));  // Base Schedule Equity -> Solid Orange Line
                  
                  if (!hasStoppedSim) {
                    data2.add(MortgageChartData(year, simBal));  // Simulator Balance -> Dashed Green Line
                    data4.add(MortgageChartData(year, simEq));   // Simulator Equity -> Dashed Light Blue Line
                    if (simBal == 0) {
                      hasStoppedSim = true;
                    }
                  }
                }

                prevBaseBal = baseBal;
                prevSimBal = simBal;
              }
            } else {
               data1 = [MortgageChartData(0, 40), MortgageChartData(3, 25), MortgageChartData(6, 15), MortgageChartData(9, 5), MortgageChartData(12, 1), MortgageChartData(15, 0)];
               data2 = [MortgageChartData(0, 40), MortgageChartData(3, 22), MortgageChartData(6, 12), MortgageChartData(9, 2), MortgageChartData(12, 0), MortgageChartData(15, 0)];
               data3 = [MortgageChartData(0, 0), MortgageChartData(3, 15), MortgageChartData(6, 25), MortgageChartData(9, 35), MortgageChartData(12, 39), MortgageChartData(15, 40)];
               data4 = [MortgageChartData(0, 0), MortgageChartData(3, 18), MortgageChartData(6, 28), MortgageChartData(9, 38), MortgageChartData(12, 40), MortgageChartData(15, 40)];
               maxYAxis = 40;
               yInterval = 10;
               maxXAxis = 15;
               xInterval = 3;
            }

            double progressFraction = (mc?.progressPercentage?.toDouble() ?? 0) / 100.0;
            double pLeft = mc?.paymentsLeft?.toDouble() ?? 0;
            double totalM = pLeft;
            if (progressFraction < 1 && progressFraction > 0) {
               totalM = pLeft / (1.0 - progressFraction);
            }
            double monthsPaid = totalM * progressFraction;
            double currentYear = monthsPaid / 12;
            
            double currentY = maxYAxis;
            
            if (mdc != null && mdc.isNotEmpty) {
               double targetMonth = currentYear * 12;
               double closestDist = double.infinity;
               for (var data in mdc) {
                  double m = data.month?.toDouble() ?? 0;
                  if ((m - targetMonth).abs() < closestDist) {
                     closestDist = (m - targetMonth).abs();
                     currentY = (data.baseSchedule?.balance?.toDouble() ?? 0) / 1000;
                  }
               }
            } else {
               currentY = 20; // fallback
            }

            List<MortgageChartData> data5 = [
              MortgageChartData(currentYear, 0),
              MortgageChartData(currentYear, currentY)
            ];

            final NumberFormat numberFormat = NumberFormat('#,###');
            final NumberFormat numberFormatDecimal = NumberFormat('#,##0.00');

            String _formatAmount(dynamic amount, String defaultVal, {bool showDecimal = false}) {
              if (amount == null) return defaultVal;
              try {
                final double value = double.parse(amount.toString());
                return showDecimal ? numberFormatDecimal.format(value) : numberFormat.format(value);
              } catch (_) {
                return amount.toString();
              }
            }

            String _formatDate(String? dateStr) {
              if (dateStr == null || dateStr.isEmpty) return "N/A";
              try {
                final DateTime date = DateTime.parse(dateStr);
                return DateFormat('MMM d, yyyy').format(date);
              } catch (_) {
                return dateStr;
              }
            }

            final String formattedPaidEquity =
                _formatAmount(apiData?.homeEquity, '70,000');
            final String formattedMortgageBalance =
                _formatAmount(apiData?.mortgageBalance, '180,000');
            final String formattedHomeValue = _formatAmount(apiData?.propertyValue, '250,000');

            final double progressPercent = mc?.progressPercentage?.toDouble() ?? 30.0;
            final double remainingPercent = 100.0 - progressPercent;

            // overpayment data received,
            final dynamic totalSaving = _formatAmount(impact?.interestSaved, '0.00', showDecimal: true);
            final dynamic monthSaved = impact?.timeSavedLabel ?? "0m";
            final dynamic title  = impact?.content ?? "Impact of overpayment over time";



            return Column(
              children: [
                SizedBox(height: 20.h),

                AlertMessage(
                  message:
                  "This tool is for modelling and illustration purposes only and does not constitute financial advice.Lenders use different calculation methods and rounding practices,so actual payments, balances and interest may vary.",
                ),


                SizedBox(height: 20.h),
                ValueWidget(
                  homeValue: "£$formattedHomeValue",
                  mortgageBalance: "£$formattedMortgageBalance",
                  paidEquity: "£$formattedPaidEquity",
                ),
                SizedBox(height: 20.h),


                // trends overview
                TrendsOverview(trendsOverview: to, formatAmount: (amount, defaultVal) => _formatAmount(amount, defaultVal, showDecimal: true)),
                SizedBox(height: 20.h),


                // count down
                CountDownWidget(
                  paymentLeft: mc?.paymentsLeft?.toInt() ?? 120,
                  timeLeft: mc?.timeRemainingLabel ?? "10Y, 0M",
                  completed: progressPercent,
                  remaining: remainingPercent,
                  paymentAmount: _formatAmount(mc?.monthlyPayment, '0.00', showDecimal: true),
                  nextPayment: _formatDate(mc?.nextDueDate),
                ),
                SizedBox(height: 35.h),

                // mortage
                YourMortageWidget(
                  data1: data1,
                  data2: data2,
                  data3: data3,
                  data4: data4,
                  data5: data5,
                  maxYAxis: maxYAxis,
                  yInterval: yInterval,
                  maxXAxis: maxXAxis,
                  xInterval: xInterval,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => OverPaymentDialogue(),
                    );
                  },
                  rotedOnTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FullScreenMortgageChartScreen(
                          data1: data1,
                          data2: data2,
                          data3: data3,
                          data4: data4,
                          data5: data5,
                          maxYAxis: maxYAxis,
                          yInterval: yInterval,
                          maxXAxis: maxXAxis,
                          xInterval: xInterval,
                        ),
                      ),
                    );
                  },
                ),


                SizedBox(height: 35.h),
                SavedContainer(
                  totalSavings: totalSaving,
                  time: monthSaved,
                  notification: title,
                ),
                SizedBox(height: 35.h),
              ],
            );
          }),
        ),
      ),
    );


  }
}
