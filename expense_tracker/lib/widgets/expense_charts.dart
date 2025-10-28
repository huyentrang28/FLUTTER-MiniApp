import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/expense.dart';
import '../models/expense_category.dart';
import '../services/expense_service.dart';

class ExpenseCharts extends StatefulWidget {
  final List<Expense> expenses;

  const ExpenseCharts({Key? key, required this.expenses}) : super(key: key);

  @override
  State<ExpenseCharts> createState() => _ExpenseChartsState();
}

class _ExpenseChartsState extends State<ExpenseCharts> {
  int _selectedChartIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.expenses.isEmpty) {
      return const Center(
        child: Text('No data to display'),
      );
    }

    return Column(
      children: [
        // Chart type selector
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildChartTypeButton('Pie', 0, Icons.pie_chart),
              _buildChartTypeButton('Bar', 1, Icons.bar_chart),
              _buildChartTypeButton('Line', 2, Icons.show_chart),
            ],
          ),
        ),
        
        // Chart display
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            child: _buildSelectedChart(),
          ),
        ),
      ],
    );
  }

  Widget _buildChartTypeButton(String label, int index, IconData icon) {
    final isSelected = _selectedChartIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedChartIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).primaryColor : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[600],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedChart() {
    switch (_selectedChartIndex) {
      case 0:
        return _buildPieChart();
      case 1:
        return _buildBarChart();
      case 2:
        return _buildLineChart();
      default:
        return _buildPieChart();
    }
  }

  Widget _buildPieChart() {
    final categoryTotals = ExpenseService.getCategoryTotals(widget.expenses);
    final totalAmount = ExpenseService.getTotalAmount(widget.expenses);

    if (categoryTotals.isEmpty) {
      return const Center(child: Text('No data available'));
    }

    final pieChartData = categoryTotals.entries.map((entry) {
      final category = ExpenseCategory.getCategoryByName(entry.key);
      final percentage = (entry.value / totalAmount * 100);
      
      return PieChartSectionData(
        color: category.color,
        value: entry.value,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 60,
        titleStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();

    return Column(
      children: [
        Expanded(
          child: PieChart(
            PieChartData(
              sections: pieChartData,
              centerSpaceRadius: 40,
              sectionsSpace: 2,
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildPieChartLegend(categoryTotals),
      ],
    );
  }

  Widget _buildPieChartLegend(Map<String, double> categoryTotals) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: categoryTotals.entries.map((entry) {
        final category = ExpenseCategory.getCategoryByName(entry.key);
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: category.color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              '${category.name} (\$${entry.value.toStringAsFixed(2)})',
              style: const TextStyle(fontSize: 12),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildBarChart() {
    final categoryTotals = ExpenseService.getCategoryTotals(widget.expenses);
    
    if (categoryTotals.isEmpty) {
      return const Center(child: Text('No data available'));
    }

    final sortedCategories = categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: sortedCategories.isNotEmpty 
            ? sortedCategories.first.value * 1.2 
            : 100,
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            tooltipBgColor: Colors.blueGrey.withOpacity(0.8),
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final category = sortedCategories[group.x.toInt()];
              return BarTooltipItem(
                '${category.key}\n\$${category.value.toStringAsFixed(2)}',
                const TextStyle(color: Colors.white),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() < sortedCategories.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      sortedCategories[value.toInt()].key,
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Text(
                  '\$${value.toInt()}',
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: sortedCategories.asMap().entries.map((entry) {
          final index = entry.key;
          final category = entry.value;
          final categoryInfo = ExpenseCategory.getCategoryByName(category.key);
          
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: category.value,
                color: categoryInfo.color,
                width: 20,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLineChart() {
    final dailyTotals = ExpenseService.getExpensesByDate(widget.expenses);
    
    if (dailyTotals.isEmpty) {
      return const Center(child: Text('No data available'));
    }

    final sortedDates = dailyTotals.keys.toList()..sort();
    final maxAmount = dailyTotals.values.reduce((a, b) => a > b ? a : b);

    return LineChart(
      LineChartData(
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() < sortedDates.length) {
                  final date = sortedDates[value.toInt()];
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      '${date.month}/${date.day}',
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Text(
                  '\$${value.toInt()}',
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: sortedDates.asMap().entries.map((entry) {
              final index = entry.key;
              final date = entry.value;
              return FlSpot(index.toDouble(), dailyTotals[date]!);
            }).toList(),
            isCurved: true,
            color: Colors.blue,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: Colors.blue.withOpacity(0.1),
            ),
          ),
        ],
        minX: 0,
        maxX: (sortedDates.length - 1).toDouble(),
        minY: 0,
        maxY: maxAmount * 1.2,
      ),
    );
  }
}
