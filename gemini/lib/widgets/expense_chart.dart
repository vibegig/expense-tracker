import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ExpenseChart extends StatelessWidget {
  final Map<String, double> dataMap;

  const ExpenseChart({super.key, required this.dataMap});

  @override
  Widget build(BuildContext context) {
    if (dataMap.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('No data to display')),
      );
    }

    final List<PieChartSectionData> sections = [];
    final colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.amber,
      Colors.indigo,
      Colors.pink,
      Colors.brown,
    ];

    int index = 0;
    dataMap.forEach((key, value) {
      final isLarge = value > 0; 
      // Simple logic to just show all slices
      sections.add(
        PieChartSectionData(
          color: colors[index % colors.length],
          value: value,
          title: '${value.toStringAsFixed(0)}', // Shorten amount for chart
          radius: 50,
          titleStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
      index++;
    });

    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            child: PieChart(
              PieChartData(
                sections: sections,
                centerSpaceRadius: 40,
                sectionsSpace: 2,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Legend
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: dataMap.length,
              itemBuilder: (ctx, i) {
                final key = dataMap.keys.elementAt(i);
                final value = dataMap[key]!;
                return Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      color: colors[i % colors.length],
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '$key: \$${value.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
