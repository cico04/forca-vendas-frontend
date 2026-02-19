import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class SalesChart extends StatelessWidget {
  const SalesChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          const Text(
            "Vendas da Semana",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    centerSpaceRadius: 60,
                    sectionsSpace: 3,
                    sections: [
                      PieChartSectionData(
                          value: 25,
                          color: const Color(0xFF2196F3),
                          showTitle: false),
                      PieChartSectionData(
                          value: 20,
                          color: const Color(0xFF00C853),
                          showTitle: false),
                      PieChartSectionData(
                          value: 18,
                          color: const Color(0xFFFFC107),
                          showTitle: false),
                      PieChartSectionData(
                          value: 15,
                          color: const Color(0xFFFF7043),
                          showTitle: false),
                      PieChartSectionData(
                          value: 22,
                          color: const Color(0xFF9C27B0),
                          showTitle: false),
                    ],
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text("Total",
                        style: TextStyle(
                            fontSize: 14, color: Colors.grey)),
                    SizedBox(height: 4),
                    Text(
                      "R\$ 12.450",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
