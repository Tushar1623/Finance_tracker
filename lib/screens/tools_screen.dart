import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:ui';

class ToolsScreen extends StatefulWidget {
  const ToolsScreen({super.key});

  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Financial Tools',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 1.1,
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 2,
                    offset: const Offset(1, 1),
                  ),
                ],
              ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Calculate & Plan',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    letterSpacing: 0.5,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 2,
                        offset: const Offset(1, 1),
                      ),
                    ],
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              'Use these tools to plan your finances better',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                    fontSize: 14,
                    letterSpacing: 0.3,
                  ),
            ),
            const SizedBox(height: 24),
            _buildToolCard(
              'EMI Calculator',
              'Calculate monthly EMI for loans and credit cards',
              Icons.calculate,
              Colors.greenAccent[400] ?? Colors.greenAccent,
              () => _showEMICalculator(context),
            ),
            const SizedBox(height: 16),
            _buildToolCard(
              'SIP Calculator',
              'Calculate returns on Systematic Investment Plans',
              Icons.trending_up,
              Colors.blueAccent[400] ?? Colors.blueAccent,
              () => _showSIPCalculator(context),
            ),
            const SizedBox(height: 16),
            _buildToolCard(
              'Interest Calculator',
              'Calculate credit card interest and charges',
              Icons.credit_card,
              Colors.purpleAccent[400] ?? Colors.purpleAccent,
              () => _showInterestCalculator(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 1.0, end: 1.0),
        duration: const Duration(milliseconds: 200),
        builder: (context, scale, child) {
          return GestureDetector(
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [
                    color.withOpacity(0.25),
                    color.withOpacity(0.1),
                    const Color(0xFF1A1D24),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  width: 1.5,
                  color: color.withOpacity(0.3),
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            color.withOpacity(0.9),
                            color.withOpacity(0.7),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(icon, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.2,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 2,
                                  offset: const Offset(1, 1),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 13,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: color.withOpacity(0.9),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showEMICalculator(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const EMICalculator(),
    );
  }

  void _showSIPCalculator(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const SIPCalculator(),
    );
  }

  void _showInterestCalculator(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const InterestCalculator(),
    );
  }
}

class EMICalculator extends StatefulWidget {
  const EMICalculator({super.key});

  @override
  State<EMICalculator> createState() => _EMICalculatorState();
}

class _EMICalculatorState extends State<EMICalculator> {
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _tenureController = TextEditingController();
  double? _monthlyEMI;
  double? _totalAmount;
  double? _totalInterest;

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _tenureController.dispose();
    super.dispose();
  }

  void _calculateEMI() {
    final principal = double.tryParse(_principalController.text);
    final rate = double.tryParse(_rateController.text);
    final tenure = double.tryParse(_tenureController.text);

    if (principal != null && rate != null && tenure != null) {
      final monthlyRate = rate / 12 / 100;
      final numberOfPayments = tenure * 12;

      if (monthlyRate > 0) {
        final emi =
            principal *
            monthlyRate *
            pow(1 + monthlyRate, numberOfPayments) /
            (pow(1 + monthlyRate, numberOfPayments) - 1);
        final totalAmount = emi * numberOfPayments;
        final totalInterest = totalAmount - principal;

        setState(() {
          _monthlyEMI = emi;
          _totalAmount = totalAmount;
          _totalInterest = totalInterest;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color: const Color(0x14FFFFFF),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'EMI Calculator',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _principalController,
              decoration: const InputDecoration(
                labelText: 'Principal Amount (₹)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _rateController,
              decoration: const InputDecoration(
                labelText: 'Annual Interest Rate (%)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _tenureController,
              decoration: const InputDecoration(
                labelText: 'Tenure (Years)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _calculateEMI,
                child: const Text('Calculate EMI'),
              ),
            ),
            if (_monthlyEMI != null) ...[
              const SizedBox(height: 24),
              _buildResultCard(
                'Monthly EMI',
                '₹${_monthlyEMI!.toStringAsFixed(2)}',
                Colors.blue,
              ),
              const SizedBox(height: 12),
              _buildResultCard(
                'Total Amount',
                '₹${_totalAmount!.toStringAsFixed(2)}',
                Colors.green,
              ),
              const SizedBox(height: 12),
              _buildResultCard(
                'Total Interest',
                '₹${_totalInterest!.toStringAsFixed(2)}',
                Colors.orange,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(String title, String value, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SIPCalculator extends StatefulWidget {
  const SIPCalculator({super.key});

  @override
  State<SIPCalculator> createState() => _SIPCalculatorState();
}

class _SIPCalculatorState extends State<SIPCalculator> {
  final _monthlyAmountController = TextEditingController();
  final _rateController = TextEditingController();
  final _tenureController = TextEditingController();
  double? _totalInvestment;
  double? _totalReturns;
  double? _maturityAmount;

  @override
  void dispose() {
    _monthlyAmountController.dispose();
    _rateController.dispose();
    _tenureController.dispose();
    super.dispose();
  }

  void _calculateSIP() {
    final monthlyAmount = double.tryParse(_monthlyAmountController.text);
    final rate = double.tryParse(_rateController.text);
    final tenure = double.tryParse(_tenureController.text);

    if (monthlyAmount != null && rate != null && tenure != null) {
      final monthlyRate = rate / 12 / 100;
      final numberOfPayments = tenure * 12;

      if (monthlyRate > 0) {
        final maturityValue =
            monthlyAmount *
            ((pow(1 + monthlyRate, numberOfPayments) - 1) / monthlyRate) *
            (1 + monthlyRate);
        final totalInvestment = monthlyAmount * numberOfPayments;
        final totalReturns = maturityValue - totalInvestment;

        setState(() {
          _totalInvestment = totalInvestment;
          _totalReturns = totalReturns;
          _maturityAmount = maturityValue;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color: const Color(0x14FFFFFF),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'SIP Calculator',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _monthlyAmountController,
              decoration: const InputDecoration(
                labelText: 'Monthly Investment (₹)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _rateController,
              decoration: const InputDecoration(
                labelText: 'Expected Return Rate (%)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _tenureController,
              decoration: const InputDecoration(
                labelText: 'Investment Period (Years)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _calculateSIP,
                child: const Text('Calculate Returns'),
              ),
            ),
            if (_maturityAmount != null) ...[
              const SizedBox(height: 24),
              _buildResultCard(
                'Total Investment',
                '₹${_totalInvestment!.toStringAsFixed(2)}',
                Colors.blue,
              ),
              const SizedBox(height: 12),
              _buildResultCard(
                'Total Returns',
                '₹${_totalReturns!.toStringAsFixed(2)}',
                Colors.green,
              ),
              const SizedBox(height: 12),
              _buildResultCard(
                'Maturity Amount',
                '₹${_maturityAmount!.toStringAsFixed(2)}',
                Colors.orange,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(String title, String value, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InterestCalculator extends StatefulWidget {
  const InterestCalculator({super.key});

  @override
  State<InterestCalculator> createState() => _InterestCalculatorState();
}

class _InterestCalculatorState extends State<InterestCalculator> {
  final _balanceController = TextEditingController();
  final _rateController = TextEditingController();
  final _daysController = TextEditingController();
  double? _interestAmount;
  double? _totalAmount;

  @override
  void dispose() {
    _balanceController.dispose();
    _rateController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  void _calculateInterest() {
    final balance = double.tryParse(_balanceController.text);
    final rate = double.tryParse(_rateController.text);
    final days = double.tryParse(_daysController.text);

    if (balance != null && rate != null && days != null) {
      final interest = balance * (rate / 100) * (days / 365);
      final total = balance + interest;

      setState(() {
        _interestAmount = interest;
        _totalAmount = total;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: const Color(0x14FFFFFF),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Interest Calculator',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _balanceController,
              decoration: const InputDecoration(
                labelText: 'Outstanding Balance (₹)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _rateController,
              decoration: const InputDecoration(
                labelText: 'Interest Rate (% per annum)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _daysController,
              decoration: const InputDecoration(
                labelText: 'Number of Days',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _calculateInterest,
                child: const Text('Calculate Interest'),
              ),
            ),
            if (_interestAmount != null) ...[
              const SizedBox(height: 24),
              _buildResultCard(
                'Interest Amount',
                '₹${_interestAmount!.toStringAsFixed(2)}',
                Colors.red,
              ),
              const SizedBox(height: 12),
              _buildResultCard(
                'Total Amount',
                '₹${_totalAmount!.toStringAsFixed(2)}',
                Colors.orange,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(String title, String value, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
