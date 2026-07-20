import 'package:alexavierhar_flutter/features/dashboard/data/model/chart_data.dart';

List<ChartData> buildChartData(
  List<String> months,
  List<double> values,
) {
  return List.generate(
    months.length,
    (i) => ChartData(
      months[i],
      values[i].toDouble(),
      0,
    ),
  );
}
