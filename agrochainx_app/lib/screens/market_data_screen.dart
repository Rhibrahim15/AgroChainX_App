import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // For charts

class MarketDataScreen extends StatefulWidget {
  const MarketDataScreen({super.key});

  @override
  State<MarketDataScreen> createState() => _MarketDataScreenState();
}

class _MarketDataScreenState extends State<MarketDataScreen> {
  // Sample data for commodities
  final List<Map<String, dynamic>> _commodities = [
    {
      'name': 'Wheat (Bushel)',
      'currentPrice': 7.25,
      'change': 0.15,
      'changePercent': 2.11,
      'chartData': [2.2, 2.5, 2.3, 2.8, 2.6, 2.9, 3.1], // Placeholder for actual chart data
    },
    {
      'name': 'Corn (Bushel)',
      'currentPrice': 5.80,
      'change': -0.05,
      'changePercent': -0.86,
      'chartData': [1.8, 2.0, 1.9, 2.1, 2.0, 2.2, 2.1],
    },
    {
      'name': 'Soybeans (Bushel)',
      'currentPrice': 13.50,
      'change': 0.30,
      'changePercent': 2.27,
      'chartData': [3.5, 3.8, 3.7, 4.0, 3.9, 4.2, 4.3],
    },
    {
      'name': 'Coffee (lb)',
      'currentPrice': 1.65,
      'change': -0.02,
      'changePercent': -1.20,
      'chartData': [1.2, 1.3, 1.2, 1.4, 1.3, 1.5, 1.4],
    },
    {
      'name': 'Milk (cwt)', // Hundredweight
      'currentPrice': 20.10,
      'change': 0.20,
      'changePercent': 1.01,
      'chartData': [4.0, 4.1, 4.0, 4.3, 4.2, 4.5, 4.4],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Market Data & Analytics',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Refreshing market data...')),
              );
              // In a real app, this would trigger data fetch
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Commodity Prices',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _commodities.length,
              itemBuilder: (context, index) {
                final commodity = _commodities[index];
                return _buildCommodityCard(commodity);
              },
            ),
            const SizedBox(height: 32),

            const Text(
              'Market Trends (Past 7 Days)',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200, // Height for the overall market trend chart
              child: _buildOverallLineChart(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommodityCard(Map<String, dynamic> commodity) {
    final bool isPositive = commodity['change'] > 0;
    final Color changeColor = isPositive ? Colors.green.shade400 : Colors.red.shade400;
    final IconData changeIcon = isPositive ? Icons.arrow_upward : Icons.arrow_downward;

    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  commodity['name'],
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '\$${commodity['currentPrice'].toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(changeIcon, color: changeColor, size: 16),
                    Text(
                      '${commodity['change'].toStringAsFixed(2)} (${commodity['changePercent'].toStringAsFixed(2)}%)',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        color: changeColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 50,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineTouchData: const FlLineTouchData(enabled: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: commodity['chartData'].asMap().entries.map<FlSpot>((entry) {
                        return FlSpot(entry.key.toDouble(), entry.value);
                      }).toList(),
                      isCurved: true,
                      color: changeColor,
                      barWidth: 2,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverallLineChart() {
    // Generate some more complex dummy data for overall trend
    List<FlSpot> overallSpots = [
      FlSpot(0, 3.0),
      FlSpot(1, 3.2),
      FlSpot(2, 3.1),
      FlSpot(3, 3.5),
      FlSpot(4, 3.3),
      FlSpot(5, 3.6),
      FlSpot(6, 3.4),
    ];

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: 0.5,
          verticalInterval: 1,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.white.withOpacity(0.1),
            strokeWidth: 1,
          ),
          getDrawingVerticalLine: (value) => FlLine(
            color: Colors.white.withOpacity(0.1),
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTotalAndAllowed: true, showBelowZero: true, showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              interval: 1,
              getTitlesWidget: (value, meta) {
                const style = TextStyle(
                  color: Color(0xFF8B949E),
                  fontFamily: 'Inter',
                  fontSize: 10,
                );
                Widget text;
                switch (value.toInt()) {
                  case 0: text = const Text('Day 1', style: style); break;
                  case 1: text = const Text('Day 2', style: style); break;
                  case 2: text = const Text('Day 3', style: style); break;
                  case 3: text = const Text('Day 4', style: style); break;
                  case 4: text = const Text('Day 5', style: style); break;
                  case 5: text = const Text('Day 6', style: style); break;
                  case 6: text = const Text('Day 7', style: style); break;
                  default: text = const Text('', style: style); break;
                }
                return SideTitleWidget(
                  axisSide: meta.axisSide,
                  space: 8.0,
                  child: text,
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              reservedSize: 40,
              getTitlesWidget: (value, meta) {
                const style = TextStyle(
                  color: Color(0xFF8B949E),
                  fontFamily: 'Inter',
                  fontSize: 10,
                );
                return Text('\$${value.toStringAsFixed(0)}', style: style, textAlign: TextAlign.left);
              },
            ),
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
        ),
        minX: 0,
        maxX: 6,
        minY: 0,
        maxY: 5, // Adjust based on your data range
        lineBarsData: [
          LineChartBarData(
            spots: overallSpots,
            isCurved: true,
            gradient: LinearGradient(
              colors: [
                const Color(0xFF1FBF75).withOpacity(0.5),
                const Color(0xFF1FBF75),
              ],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF1FBF75).withOpacity(0.3),
                  Colors.transparent,
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}