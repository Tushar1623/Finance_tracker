import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/expense_service.dart';
import '../services/card_service.dart';
import '../models/expense.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize with empty data - no mock data
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Reports & Analytics',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 24,
            letterSpacing: 1.1,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Consumer2<ExpenseService, CardService>(
        builder: (context, expenseService, cardService, child) {
          // Check if there's any data
          final hasCards = cardService.cards.isNotEmpty;
          final hasExpenses = expenseService.expenses.isNotEmpty;

          return RefreshIndicator(
            onRefresh: () async {
              // Refresh data (empty for now)
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (hasCards || hasExpenses) ...[
                    // Summary Cards
                    _buildSummaryCards(expenseService, cardService),
                    const SizedBox(height: 24),

                    // Category-wise Spending (Pie Chart)
                    _buildCategorySpendingChart(expenseService),
                    const SizedBox(height: 24),

                    // Monthly Spending Trend (Bar Chart)
                    _buildMonthlyTrendChart(expenseService),
                    const SizedBox(height: 24),

                    // Card-wise Usage
                    _buildCardUsageSection(cardService),
                    const SizedBox(height: 24),

                    // Top Expenses
                    _buildTopExpensesSection(expenseService),
                  ] else ...[
                    // Empty State
                    Container(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF0FF0FC), Color(0xFF7C3AED)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.18),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.all(18),
                            child: const Icon(
                              Icons.analytics_outlined,
                              size: 56,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 22),
                          Text(
                            'No Data Available',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Add some credit cards and expenses to see your financial reports and analytics',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white60,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 28),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0FF0FC),
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              elevation: 3,
                            ),
                            onPressed: () {
                              // TODO: Navigate to add card
                            },
                            icon: const Icon(Icons.add),
                            label: const Text('Add Your First Card', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryCards(
    ExpenseService expenseService,
    CardService cardService,
  ) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        _buildSummaryCard(
          'Total Expenses',
          '₹${expenseService.totalExpenses.toStringAsFixed(0)}',
          Icons.receipt,
          Colors.orange,
        ),
        _buildSummaryCard(
          'Total Outstanding',
          '₹${cardService.totalOutstanding.toStringAsFixed(0)}',
          Icons.account_balance_wallet,
          Colors.red,
        ),
        _buildSummaryCard(
          'Available Credit',
          '₹${cardService.totalAvailableCredit.toStringAsFixed(0)}',
          Icons.credit_card,
          Colors.green,
        ),
        _buildSummaryCard(
          'Credit Utilization',
          cardService.totalCreditLimit > 0
              ? '${((cardService.totalOutstanding / cardService.totalCreditLimit) * 100).toStringAsFixed(1)}%'
              : '0%',
          Icons.pie_chart,
          Colors.blue,
        ),
      ],
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 0,
      color: Colors.white.withOpacity(0.08),
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withAlpha((0.1 * 255).round()),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const Spacer(),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySpendingChart(ExpenseService expenseService) {
    final categoryData = expenseService.categoryWiseExpenses;
    if (categoryData.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      elevation: 0,
      color: Colors.white.withOpacity(0.08),
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Category-wise Spending',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: categoryData.entries.map((entry) {
                    final percentage =
                        (entry.value / expenseService.totalExpenses) * 100;
                    return PieChartSectionData(
                      color: entry.key.color,
                      value: entry.value,
                      title: '${percentage.toStringAsFixed(1)}%',
                      radius: 60,
                      titleStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    );
                  }).toList(),
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: categoryData.entries.map((entry) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: entry.key.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      entry.key.displayName,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthlyTrendChart(ExpenseService expenseService) {
    final monthlyData = expenseService.getMonthlyExpenses();
    if (monthlyData.isEmpty) {
      return const SizedBox.shrink();
    }

    final sortedMonths = monthlyData.keys.toList()..sort();
    final barGroups = sortedMonths.asMap().entries.map((entry) {
      final month = entry.value;
      final amount = monthlyData[month]!;
      return BarChartGroupData(
        x: entry.key,
        barRods: [
          BarChartRodData(
            toY: amount,
            color: Theme.of(context).primaryColor,
            width: 20,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          ),
        ],
      );
    }).toList();

    return Card(
      elevation: 0,
      color: Colors.white.withOpacity(0.08),
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monthly Spending Trend',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY:
                      monthlyData.values.reduce((a, b) => a > b ? a : b) * 1.2,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() >= 0 &&
                              value.toInt() < sortedMonths.length) {
                            final month = sortedMonths[value.toInt()];
                            final parts = month.split('-');
                            return Text(
                              '${parts[1]}/${parts[0].substring(2)}',
                              style: const TextStyle(fontSize: 10),
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            '₹${value.toInt()}',
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: barGroups,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardUsageSection(CardService cardService) {
    return Card(
      elevation: 0,
      color: Colors.white.withOpacity(0.08),
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Card-wise Usage',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...cardService.cards.map((card) {
              final usagePercentage = card.usagePercentage;
              Color progressColor;
              if (usagePercentage > 100) {
                progressColor = Colors.red;
              } else if (usagePercentage > 80) {
                progressColor = Colors.orange;
              } else {
                progressColor = Colors.green;
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            card.name,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        Text(
                          '${usagePercentage.toStringAsFixed(1)}%',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: progressColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: usagePercentage / 100,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹${card.currentBalance.toStringAsFixed(0)} / ₹${card.creditLimit.toStringAsFixed(0)}',
                      style: TextStyle(fontSize: 12, color: Colors.white54),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildTopExpensesSection(ExpenseService expenseService) {
    final sortedExpenses = expenseService.expenses.toList()
      ..sort((a, b) => b.amount.compareTo(a.amount));

    final topExpenses = sortedExpenses.take(5).toList();

    return Card(
      elevation: 0,
      color: Colors.white.withOpacity(0.08),
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Top 5 Expenses',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...topExpenses.map((expense) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: expense.category.color.withAlpha((0.1 * 255).round()),
                  child: Icon(
                    expense.category.icon,
                    color: expense.category.color,
                  ),
                ),
                title: Text(
                  expense.merchant,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '${expense.category.displayName} • ${_formatDate(expense.date)}',
                  style: TextStyle(color: Colors.white54),
                ),
                trailing: Text(
                  '₹${expense.amount.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
