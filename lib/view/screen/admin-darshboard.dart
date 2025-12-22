// import 'package:bank_system/layout/admin_sidebar.dart';
// import 'package:bank_system/widget/dashboard_card,dart';
// import 'package:flutter/material.dart';

// class AdminDashboardScreen extends StatelessWidget {
//   const AdminDashboardScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Row(
//         children: [
//           //  AdminSidebar(),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Dashboard',
//                     style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 24),
//                   Row(
//                     children: const [
//                       DashboardCard(title: 'Total Accounts', value: '120'),
//                       SizedBox(width: 16),
//                       DashboardCard(title: 'Transactions Today', value: '340'),
//                       SizedBox(width: 16),
//                       DashboardCard(title: 'Active Users', value: '75'),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
