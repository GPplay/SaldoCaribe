import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/shimmer_loading.dart';
import '../models/transaction.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  bool _isLoading = true;
  final String _balance = '\$2,000';
  final String _accountType = 'Cuenta Prepago';
  final String _cardNumber = '**** **** **** 1234';
  
  final List<Transaction> _transactions = [
    Transaction(
      date: '2024-01-15',
      name: 'Pago Transporte',
      station: 'Estación Centro',
      amount: -2500,
      resultingBalance: 200000,
    ),
    Transaction(
      date: '2024-01-14',
      name: 'Recarga',
      station: 'Portal Norte',
      amount: 50000,
      resultingBalance: 202500,
    ),
    Transaction(
      date: '2024-01-13',
      name: 'Pago Transporte',
      station: 'Estación Sur',
      amount: -2500,
      resultingBalance: 152500,
    ),
    Transaction(
      date: '2024-01-12',
      name: 'Pago Transporte',
      station: 'Estación Universidad',
      amount: -2500,
      resultingBalance: 155000,
    ),
    Transaction(
      date: '2024-01-11',
      name: 'Recarga',
      station: 'Portal Sur',
      amount: 30000,
      resultingBalance: 157500,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _simulateLoading();
  }

  void _simulateLoading() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  void _copyCardNumber() {
    Clipboard.setData(ClipboardData(text: _cardNumber));
    Fluttertoast.showToast(
      msg: AppStrings.numberCopied,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.success,
      textColor: Colors.white,
    );
  }

  String _formatCurrency(int amount) {
    final isNegative = amount < 0;
    final absoluteAmount = amount.abs();
    final formattedAmount = '\$${(absoluteAmount / 100).toStringAsFixed(0)}';
    return isNegative ? '-$formattedAmount' : formattedAmount;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.resultsTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _isLoading = true;
              });
              _simulateLoading();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          AppStrings.balance,
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        if (_isLoading)
                          const ShimmerLoading(width: 100, height: 32)
                        else
                          Text(
                            _balance,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 16),
                    _buildInfoRow(AppStrings.accountType, _accountType),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      AppStrings.cardNumber, 
                      _cardNumber,
                      onTap: _copyCardNumber,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Transactions Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  AppStrings.recentTransactions,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    // Navigate to full transaction history
                  },
                  icon: const Icon(Icons.arrow_forward, size: 16),
                  label: const Text('Ver todas'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Transactions List
            if (_isLoading)
              Column(
                children: List.generate(
                  5,
                  (index) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const ShimmerLoading(width: 120, height: 16),
                                const ShimmerLoading(width: 80, height: 16),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const ShimmerLoading(width: 150, height: 14),
                                const ShimmerLoading(width: 60, height: 14),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _transactions.length,
                itemBuilder: (context, index) {
                  final transaction = _transactions[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  transaction.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Text(
                                _formatCurrency(transaction.amount),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: transaction.amount < 0
                                      ? AppColors.error
                                      : AppColors.success,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                transaction.station,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                transaction.date,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
          Row(
            children: [
              if (_isLoading)
                const ShimmerLoading(width: 120, height: 16)
              else
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              if (onTap != null) ...[
                const SizedBox(width: 8),
                const Icon(
                  Icons.copy,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}