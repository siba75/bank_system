import 'package:bank_system/core/app_theem.dart';
import 'package:flutter/material.dart';

class AdminSidebar extends StatelessWidget {
  final String activePage;
  final Function(String) onPageChange;

  const AdminSidebar({
    super.key,
    required this.activePage,
    required this.onPageChange,
  });

  Widget _item(IconData icon, String id, String title) {
    final bool isActive = activePage == id;

    return InkWell(
      onTap: () => onPageChange(id),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: isActive ? AppColors.primary : Colors.white),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                color: isActive ? AppColors.primary : Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Text(
            'النظام المصرفي',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'لوحة التحكم الإدارية',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 30),
          _item(Icons.people, 'users', 'إدارة المستخدمين'),
          _item(Icons.account_balance, 'accounts', 'إدارة الحسابات'),
          _item(Icons.check_circle, 'transactions', 'الموافقة على العمليات'),
          _item(Icons.toggle_on, 'account_state', 'حالة الحساب'),
        ],
      ),
    );
  }
}
