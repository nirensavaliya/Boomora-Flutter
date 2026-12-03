import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../commons/get_storage_data.dart';
import '../../routes/app_pages.dart';
import 'package:boomora/app/commons/app_color.dart';

class AdminHomePlaceholder extends StatelessWidget {
  const AdminHomePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return _HomeScaffold(
      title: 'Admin',
      subtitle: 'Manage invoices and operations',
      actions: [
        _HomeAction(
          icon: Icons.receipt_long_rounded,
          label: 'Sale Invoice',
          caption: 'Create and view invoices',
          onTap: () => Get.toNamed(Routes.SALE_INVOICE),
        ),
      ],
    );
  }
}

class EmployeeHomePlaceholder extends StatelessWidget {
  const EmployeeHomePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return _HomeScaffold(
      title: 'Employee',
      subtitle: 'Your work, all in one place',
      actions: [
        _HomeAction(
          icon: Icons.receipt_long_rounded,
          label: 'Sale Invoice',
          caption: 'Create and view invoices',
          onTap: () => Get.toNamed(Routes.SALE_INVOICE),
        ),
      ],
    );
  }
}

class CustomerHomePlaceholder extends StatelessWidget {
  const CustomerHomePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeScaffold(
      title: 'Customer',
      subtitle: 'Welcome back',
      actions: [],
    );
  }
}

class PdfViewPlaceholder extends StatelessWidget {
  const PdfViewPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>?;
    final url = args?['html']?.toString() ?? '';
    final fileName = args?['fileName']?.toString() ?? 'PDF';

    return Scaffold(
      appBar: AppBar(title: Text(fileName)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SelectableText(
          url.isEmpty ? 'No PDF URL provided' : url,
        ),
      ),
    );
  }
}

class _HomeAction {
  const _HomeAction({
    required this.icon,
    required this.label,
    required this.caption,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String caption;
  final VoidCallback onTap;
}

class _HomeScaffold extends StatelessWidget {
  const _HomeScaffold({
    required this.title,
    required this.subtitle,
    required this.actions,
  });

  final String title;
  final String subtitle;
  final List<_HomeAction> actions;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColor.navy,
        body: Column(
          children: [
            // ---------- Header ----------
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                22,
                media.padding.top + 18,
                22,
                34,
              ),
              decoration:  BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColor.navy, AppColor.navyLight],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -60,
                    right: -70,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            AppColor.orange.withOpacity(0.25),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/app_icon_foreground.png',
                        height: 46,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'BOOMORA',
                              style: TextStyle(
                                fontSize: 11,
                                letterSpacing: 3,
                                fontWeight: FontWeight.w600,
                                color: AppColor.orange,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$title Home',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              subtitle,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.65),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ---------- Body sheet ----------
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F7FB),
                  borderRadius:
                  BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: ClipRRect(
                  borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(30)),
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(20, 26, 20, 12),
                          children: [
                            if (actions.isNotEmpty) ...[
                               Text(
                                'Quick Actions',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColor.navy,
                                ),
                              ),
                              const SizedBox(height: 14),
                              for (final a in actions) ...[
                                _ActionCard(action: a),
                                const SizedBox(height: 12),
                              ],
                            ] else
                              const _EmptyState(),
                          ],
                        ),
                      ),

                      // Logout button
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          20,
                          8,
                          20,
                          16 + media.padding.bottom,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: _confirmLogout,
                            icon: const Icon(Icons.logout_rounded, size: 20),
                            label: const Text(
                              'Logout',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red.shade600,
                              backgroundColor: Colors.white,
                              side: BorderSide(
                                color: Colors.red.shade200,
                              ),
                              padding:
                              const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.action});

  final _HomeAction action;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: action.onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColor.navy.withOpacity(0.06)),
            boxShadow: [
              BoxShadow(
                color: AppColor.navy.withOpacity(0.05),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient:  LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFFA000), AppColor.orange],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(action.icon, color: Colors.white, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      action.label,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColor.navy,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      action.caption,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColor.navy.withOpacity(0.35),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 60),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.navy.withOpacity(0.06),
            ),
            child: Icon(
              Icons.dashboard_customize_outlined,
              size: 36,
              color: AppColor.navy.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 16),
           Text(
            'Nothing here yet',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColor.navy,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'New features will appear here soon.',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

void _confirmLogout() {
  Get.dialog(
    AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title:  Text(
        'Logout',
        style: TextStyle(fontWeight: FontWeight.w700, color: AppColor.navy),
      ),
      content: const Text('Are you sure you want to logout?'),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child:  Text('Cancel', style: TextStyle(color: AppColor.navy)),
        ),
        ElevatedButton(
          onPressed: () {
            Get.back();
            _logout();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.orange,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text('Logout'),
        ),
      ],
    ),
  );
}

Future<void> _logout() async {
  await GetStorageData.removeData(GetStorageData.token);
  await GetStorageData.removeData(GetStorageData.role);
  await GetStorageData.removeData(GetStorageData.isOtpVerified);
  await GetStorageData.saveBoolean(GetStorageData.isCustomer, false);
  await GetStorageData.saveBoolean(GetStorageData.isEmployee, false);
  await GetStorageData.saveBoolean(GetStorageData.isAdmin, false);
  await GetStorageData.saveBoolean(GetStorageData.demoCustomer, false);
  Get.offAllNamed(Routes.LOGIN, arguments: {'isEmployee': true});
}