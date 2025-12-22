import 'package:flutter/material.dart';
import 'package:bank_system/core/app_theem.dart';

class Account {
  String id;
  String accountNumber;
  String ownerName;
  double balance;
  String type;
  String status;
  List<Account>? children;

  Account({
    required this.id,
    required this.accountNumber,
    required this.ownerName,
    required this.balance,
    required this.type,
    required this.status,
    this.children,
  });
}

class ManageAccountsPage extends StatefulWidget {
  const ManageAccountsPage({super.key});

  @override
  State<ManageAccountsPage> createState() => _ManageAccountsPageState();
}

class _ManageAccountsPageState extends State<ManageAccountsPage> {
  List<Account> accounts = [
    Account(
      id: '1',
      accountNumber: '1000-0001',
      ownerName: 'حساب رئيسي -  name',
      balance: 500000,
      type: 'حساب رئيسي',
      status: 'نشط',
      children: [
        Account(
          id: '1-1',
          accountNumber: '1000-0001-01',
          ownerName: 'حساب فرعي - توفير',
          balance: 150000,
          type: 'حساب فرعي',
          status: 'نشط',
        ),
        Account(
          id: '1-2',
          accountNumber: '1000-0001-02',
          ownerName: 'حساب فرعي - استثمار',
          balance: 350000,
          type: 'حساب فرعي',
          status: 'نشط',
        ),
      ],
    ),
    Account(
      id: '2',
      accountNumber: '2000-0002',
      ownerName: 'حساب رئيسي -  name',
      balance: 750000,
      type: 'حساب رئيسي',
      status: 'نشط',
      children: [
        Account(
          id: '2-1',
          accountNumber: '2000-0002-01',
          ownerName: 'حساب فرعي - جاري',
          balance: 250000,
          type: 'حساب فرعي',
          status: 'نشط',
        ),
      ],
    ),
    Account(
      id: '3',
      accountNumber: '3000-0003',
      ownerName: 'حساب رئيسي -  name',
      balance: 300000,
      type: 'حساب رئيسي',
      status: 'مجمّد',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        // appBar: AppBar(
        //   title: const Text('إدارة الحسابات'),
        //   backgroundColor: AppColors.primary,
        // ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 236, 163, 187),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'عرض هرمي: ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      TextSpan(
                        text: 'اضغط على السهم لعرض الحسابات الفرعية',
                        style: TextStyle(color: AppColors.siba),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: ListView(
                    children: accounts
                        .map((acc) => AccountItem(account: acc))
                        .toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AccountItem extends StatefulWidget {
  final Account account;
  final int level;

  const AccountItem({super.key, required this.account, this.level = 0});

  @override
  State<AccountItem> createState() => _AccountItemState();
}

class _AccountItemState extends State<AccountItem> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final hasChildren =
        widget.account.children != null && widget.account.children!.isNotEmpty;
    return Column(
      children: [
        Container(
          color: Colors.transparent,
          padding: EdgeInsets.only(right: 16.0 + widget.level * 32, left: 16),
          child: Row(
            children: [
              if (hasChildren)
                IconButton(
                  icon: Icon(
                    expanded ? Icons.expand_more : Icons.chevron_left,
                    color: AppColors.siba,
                  ),
                  onPressed: () => setState(() => expanded = !expanded),
                ),
              Expanded(
                child: Text(
                  widget.account.accountNumber,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(child: Text(widget.account.ownerName)),
              Text('${widget.account.balance.toStringAsFixed(0)} ر.س'),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: widget.account.type == 'حساب رئيسي'
                      ? AppColors.white
                      : AppColors.siba,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  widget.account.type,
                  style: TextStyle(
                    color: widget.account.type == 'حساب رئيسي'
                        ? AppColors.primary
                        : AppColors.blue,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: widget.account.status == 'نشط'
                      ? const Color.fromARGB(255, 248, 239, 239)
                      : const Color.fromARGB(255, 249, 220, 232),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  widget.account.status,
                  style: TextStyle(
                    color: widget.account.status == 'نشط'
                        ? AppColors.green
                        : AppColors.yellow,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.cancel, color: Colors.red),
                onPressed: () {},
              ),
            ],
          ),
        ),
        if (expanded && hasChildren)
          ...widget.account.children!.map(
            (child) => AccountItem(account: child, level: widget.level + 1),
          ),
      ],
    );
  }
}
