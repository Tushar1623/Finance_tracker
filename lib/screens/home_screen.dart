import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/card_service.dart';
import '../services/expense_service.dart';
import '../widgets/summary_card.dart';
import '../widgets/card_tile.dart';
import 'cards_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize with empty data - no mock data
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Consumer<CardService>(
        builder: (context, cardService, _) {
          if (cardService.cards.isEmpty) return const SizedBox.shrink();
          return FloatingActionButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const AddCardDialog(),
              );
            },
            child: const Icon(Icons.add),
            tooltip: 'Add Card',
          );
        },
      ),
      appBar: AppBar(
        title: const Text(
          'Finance Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Implement notifications
            },
          ),
        ],
      ),
      body: Consumer2<CardService, ExpenseService>(
        builder: (context, cardService, expenseService, child) {
          // Check if there's any data
          final hasCards = cardService.cards.isNotEmpty;
          final hasExpenses = expenseService.expenses.isNotEmpty;

          return RefreshIndicator(
            onRefresh: () async {
              // Refresh data (empty for now)
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    hasCards || hasExpenses
                        ? 'Here\'s your financial overview'
                        : 'Start by adding your first credit card',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Summary Cards
                  if (hasCards || hasExpenses) ...[
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.2,
                      children: [
                        SummaryCard(
                          title: 'Total Outstanding',
                          value: '₹${cardService.totalOutstanding.toStringAsFixed(0)}',
                          icon: Icons.account_balance_wallet,
                          color: Colors.red,
                          onTap: () {
                            // TODO: Navigate to detailed view
                          },
                        ),
                        SummaryCard(
                          title: 'Available Credit',
                          value: '₹${cardService.totalAvailableCredit.toStringAsFixed(0)}',
                          icon: Icons.credit_card,
                          color: Colors.green,
                          onTap: () {
                            // TODO: Navigate to detailed view
                          },
                        ),
                        SummaryCard(
                          title: 'Total Expenses',
                          value: '₹${expenseService.totalExpenses.toStringAsFixed(0)}',
                          icon: Icons.receipt,
                          color: Colors.orange,
                          onTap: () {
                            // TODO: Navigate to detailed view
                          },
                        ),
                        SummaryCard(
                          title: 'Credit Utilization',
                          value: cardService.totalCreditLimit > 0
                              ? '${((cardService.totalOutstanding / cardService.totalCreditLimit) * 100).toStringAsFixed(1)}%'
                              : '0%',
                          icon: Icons.pie_chart,
                          color: Colors.blue,
                          onTap: () {
                            // TODO: Navigate to detailed view
                          },
                        ),
                      ],
                    ),
                  ] else ...[
                    // Empty State
                    Container(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        children: [
                          Icon(
                            Icons.credit_card_outlined,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No Credit Cards Added',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Add your first credit card to start tracking your finances',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => const AddCardDialog(),
                              );
                            },
                            icon: const Icon(Icons.add),
                            label: const Text('Add Your First Card'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),

                  // Upcoming Due Dates
                  if (hasCards && cardService.cardsWithUpcomingDue.isNotEmpty) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Upcoming Due Dates',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // TODO: Navigate to all cards
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: cardService.cardsWithUpcomingDue.length,
                        itemBuilder: (context, index) {
                          final card = cardService.cardsWithUpcomingDue[index];
                          return SizedBox(
                            width: 300,
                            child: CardTile(
                              card: card,
                              onTap: () {
                                // TODO: Navigate to card details
                              },
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Recent Cards
                  if (hasCards) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Your Cards',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // TODO: Navigate to all cards
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: cardService.cards.length > 2 ? 2 : cardService.cards.length,
                      itemBuilder: (context, index) {
                        final card = cardService.cards[index];
                        return CardTile(
                          card: card,
                          onTap: () {
                            // TODO: Navigate to card details
                          },
                        );
                      },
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
}