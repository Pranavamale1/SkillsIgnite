import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../models/transaction_model.dart'; // Naya import

class StudentWalletScreen extends StatelessWidget {
  const StudentWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar hata diya hai kyunki yeh ab StudentDashboardScreen ka hissa hai
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          // Check agar user null hai (logout ke time)
          if (provider.currentUser == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = provider.currentUser!;
          // Ab hum userTransactions ko seedha provider se le rahe hain
          final transactions = provider.userTransactions;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Balance Card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    gradient: AppColors.studentGradient,
                    borderRadius: BorderRadius.circular(AppBorderRadius.lg),
                    boxShadow: AppShadows.large,
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Available Balance',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        // Wallet balance ab real-time update hoga
                        Helpers.formatCurrency(user.walletBalance),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ElevatedButton.icon(
                        onPressed: () {
                          // Show UPI withdrawal dialog
                          _showWithdrawalDialog(context);
                        },
                        icon: const Icon(Icons.account_balance),
                        label: const Text('Withdraw to UPI'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.studentBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),

                // Transaction History
                Text('Transaction History', style: AppTextStyles.heading3),
                const SizedBox(height: AppSpacing.md),

                if (transactions.isEmpty)
                  _buildEmptyState()
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: transactions.length,
                    separatorBuilder:
                        (context, index) =>
                            const SizedBox(height: AppSpacing.md),
                    itemBuilder: (context, index) {
                      // Naya model use kiya
                      return _buildTransactionCard(transactions[index]);
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          children: [
            Icon(
              Icons.account_balance_wallet_outlined,
              size: 80,
              color: AppColors.gray400,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'No transactions yet',
              style: AppTextStyles.heading4.copyWith(color: AppColors.gray600),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Your funding transactions will appear here',
              style: AppTextStyles.body.copyWith(color: AppColors.gray500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Naya model (Transaction) use kiya
  Widget _buildTransactionCard(Transaction transaction) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    transaction.pitchTitle,
                    style: AppTextStyles.heading4,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  Helpers.formatCurrency(transaction.amount),
                  style: AppTextStyles.heading4.copyWith(
                    color: AppColors.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                const Icon(Icons.business, size: 16, color: AppColors.gray500),
                const SizedBox(width: 4),
                Text(transaction.companyName, style: AppTextStyles.bodySmall),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: AppColors.gray500,
                ),
                const SizedBox(width: 4),
                Text(
                  // Ab 'timestamp' use ho raha hai
                  Helpers.formatDateTime(transaction.timestamp),
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showWithdrawalDialog(BuildContext context) {
    // Iska logic abhi implement nahi kiya hai,
    // kyunki iske liye naya transaction (type 'withdrawal') banana padega
    final upiController = TextEditingController();
    final amountController = TextEditingController();

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Withdraw to UPI'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: upiController,
                  decoration: const InputDecoration(
                    labelText: 'UPI ID',
                    hintText: 'yourname@upi',
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: amountController,
                  decoration: const InputDecoration(
                    labelText: 'Amount',
                    prefixText: '₹ ',
                  ),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  // TODO: 'withdrawal' type ka naya transaction AppProvider mein add karein
                  // provider.addTransaction(...)
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Withdrawal request submitted! (Not Implemented)',
                      ),
                      backgroundColor: AppColors.success,
                    ),
                  );
                },
                child: const Text('Withdraw'),
              ),
            ],
          ),
    );
  }
}
