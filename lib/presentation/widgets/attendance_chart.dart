import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class AttendanceChart extends StatelessWidget {
  final List<Map<String, dynamic>> attendanceData;

  const AttendanceChart({super.key, required this.attendanceData});

  @override
  Widget build(BuildContext context) {
    // Process data for chart
    final presentCount = attendanceData.where((record) => record['status'] == 'Present').length;
    final absentCount = attendanceData.where((record) => record['status'] == 'Absent').length;

    final List<ChartData> chartData = [
      ChartData('Present', presentCount.toDouble(), Colors.green),
      ChartData('Absent', absentCount.toDouble(), Colors.red),
    ];

    return SfCircularChart(
      legend: const Legend(
        isVisible: true,
        position: LegendPosition.bottom,
      ),
      series: <CircularSeries>[
        DoughnutSeries<ChartData, String>(
          dataSource: chartData,
          xValueMapper: (ChartData data, _) => data.x,
          yValueMapper: (ChartData data, _) => data.y,
          pointColorMapper: (ChartData data, _) => data.color,
          dataLabelSettings: const DataLabelSettings(isVisible: true),
        )
      ],
    );
  }
}

class ChartData {
  final String x;
  final double y;
  final Color color;

  ChartData(this.x, this.y, this.color);
}