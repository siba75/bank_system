import 'package:flutter/material.dart';
import 'package:bank_system/core/app_theem.dart';

class Transaction {
  String id;
  String fromAccount;
  String toAccount;
  double amount;
  String date;
  String status;
  int approvalLevel;
  int requiredLevel;

  Transaction({
    required this.id,
    required this.fromAccount,
    required this.toAccount,
    required this.amount,
    required this.date,
    required this.status,
    required this.approvalLevel,
    required this.requiredLevel,
  });
}

class ApproveTransactionsPage extends StatefulWidget {
  const ApproveTransactionsPage({super.key});

  @override
  State<ApproveTransactionsPage> createState() =>
      _ApproveTransactionsPageState();
}

class _ApproveTransactionsPageState extends State<ApproveTransactionsPage> {
  List<Transaction> transactions = [
    Transaction(
      id: '1',
      fromAccount: '1000-0001',
      toAccount: '2000-0002',
      amount: 150000,
      date: '2024-12-16 10:30',
      status: 'قيد الانتظار',
      approvalLevel: 1,
      requiredLevel: 2,
    ),
    Transaction(
      id: '2',
      fromAccount: '3000-0003',
      toAccount: '1000-0001',
      amount: 250000,
      date: '2024-12-16 09:15',
      status: 'قيد الانتظار',
      approvalLevel: 1,
      requiredLevel: 3,
    ),
    Transaction(
      id: '3',
      fromAccount: '2000-0002',
      toAccount: '3000-0003',
      amount: 75000,
      date: '2024-12-16 08:45',
      status: 'قيد الانتظار',
      approvalLevel: 0,
      requiredLevel: 1,
    ),
    Transaction(
      id: '4',
      fromAccount: '1000-0001',
      toAccount: '3000-0003',
      amount: 500000,
      date: '2024-12-15 16:20',
      status: 'قيد الانتظار',
      approvalLevel: 2,
      requiredLevel: 3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 245, 200, 214),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Text(
                  '${transactions.length} عملية تنتظر الموافقة',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Transactions List
              Expanded(
                child: ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final txn = transactions[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min, // ارتفاع حسب المحتوى
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'عملية تحويل #${txn.id}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      240,
                                      176,
                                      197,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    txn.status,
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'من الحساب: ${txn.fromAccount}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'إلى الحساب: ${txn.toAccount}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'المبلغ: ${txn.amount.toStringAsFixed(0)} ر.س',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              'التاريخ: ${txn.date}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  'مستوى الموافقة: ',
                                  style: TextStyle(color: AppColors.siba),
                                ),
                                Row(
                                  children: List.generate(txn.requiredLevel, (
                                    i,
                                  ) {
                                    return Container(
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                      ),
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: i < txn.approvalLevel
                                            ? Colors.green
                                            : Colors.grey.shade300,
                                        shape: BoxShape.circle,
                                      ),
                                    );
                                  }),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '(${txn.approvalLevel}/${txn.requiredLevel})',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(Icons.check_circle),
                                    label: const Text('موافقة'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                        255,
                                        130,
                                        196,
                                        132,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(Icons.cancel),
                                    label: const Text('رفض'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                        255,
                                        253,
                                        127,
                                        120,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                    ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
