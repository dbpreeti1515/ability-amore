// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
//
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
//
// class DualBarChart extends StatelessWidget {
//   final List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
//   final List<double> calories = [2000, 2200, 2100, 2300, 1900, 1800, 1700];
//   final List<double> weights = [70, 69.5, 69.7, 69.2, 68.9, 68.7, 68.5];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Weight and Calories Chart'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: BarChart(
//           BarChartData(
//             barGroups: _createBarGroups(),
//             titlesData: _getTitles(),
//             borderData: FlBorderData(show: false),
//             gridData: FlGridData(show: true),
//             barTouchData: BarTouchData(enabled: true),
//             alignment: BarChartAlignment.spaceAround,
//             maxY: 2500, // Adjust max Y value based on the data
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// Create Bar Groups for dual data
//   List<BarChartGroupData> _createBarGroups() {
//     return List.generate(days.length, (index) {
//       return BarChartGroupData(
//         x: index,
//         barsSpace: 16,
//         barRods: [
//           BarChartRodData(
//             y: calories[index], // Calories data
//             colors: [Colors.green], // Green color for Calories
//             width: 10, // Width of the bar
//             borderRadius: const BorderRadius.all(Radius.circular(4)), // Rounded corners
//           ),
//           BarChartRodData(
//             y: weights[index] * 30, // Scale weight to match calorie values
//             colors: [Colors.blue], // Blue color for Weight
//             width: 10, // Width of the bar
//             borderRadius: const BorderRadius.all(Radius.circular(4)), // Rounded corners
//           ),
//         ],
//       );
//     });
//   }
//
//   /// Set Titles for the chart
//   FlTitlesData _getTitles() {
//     return FlTitlesData(
//       leftTitles: SideTitles(
//         showTitles: true,
//         reservedSize: 50,
//         getTitles: (value) {
//           if (value % 500 == 0) {
//             return '${value.toInt()} kcal';
//           }
//           return '';
//         },
//         margin: 8,
//         // textStyle: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12),
//       ),
//       bottomTitles: SideTitles(
//         showTitles: true,
//         margin: 12,
//         getTitles: (value) {
//           if (value.toInt() < days.length) {
//             return days[value.toInt()];
//           }
//           return '';
//         },
//         // textStyle: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12),
//       ),
//       rightTitles: SideTitles(
//         showTitles: true,
//         reservedSize: 50,
//         getTitles: (value) {
//           if (value % 20 == 0) {
//             return '${(value / 30).toStringAsFixed(1)} kg';
//           }
//           return '';
//         },
//         margin: 8,
//         // textStyle: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12),
//       ),
//       topTitles: SideTitles(showTitles: false),
//     );
//   }
// }
