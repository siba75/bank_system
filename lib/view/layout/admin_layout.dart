import 'package:bank_system/core/app_theem.dart';
import 'package:bank_system/view/layout/appbar_admin.dart';
import 'package:bank_system/view/screen/account_state_page.dart';
import 'package:bank_system/view/screen/aprove_transction_page.dart';
import 'package:bank_system/view/screen/manage_account_page.dart';
import 'package:bank_system/view/screen/manage_user_page.dart';
import 'package:flutter/material.dart';
import 'admin_sidebar.dart';

class AdminLayout extends StatefulWidget {
  const AdminLayout({super.key});

  @override
  State<AdminLayout> createState() => _AdminLayoutState();
}

class _AdminLayoutState extends State<AdminLayout> {
  String currentPage = 'dashboard';

  // عنوان الصفحة بحسب الزر المختار
  String get title {
    switch (currentPage) {
      case 'users':
        return 'إدارة المستخدمين';
      case 'accounts':
        return 'إدارة الحسابات';
      case 'transactions':
        return 'الموافقة على العمليات';
      case 'account_state':
        return 'حالة الحساب';

      default:
        return 'إدارة المستخدمين';
    }
  }

  Widget getPageWidget(String page) {
    switch (page) {
      case 'users':
        return const ManageUsersPage();
      case 'accounts':
        return const ManageAccountsPage();
      case 'transactions':
        return const ApproveTransactionsPage();
      case 'account_state':
        return const AccountStatePage();

      default:
        return const ManageUsersPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Row(
          children: [
            AdminSidebar(
              activePage: currentPage,
              onPageChange: (page) {
                setState(() => currentPage = page);
              },
            ),
            Expanded(
              child: Column(
                children: [
                  AdminAppBar(title: title),
                  Expanded(child: getPageWidget(currentPage)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
