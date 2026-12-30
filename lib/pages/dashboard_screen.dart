import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'bottom_pages/home_page.dart';
import 'bottom_pages/profile_page.dart';
import 'bottom_pages/report_page.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, this.userName = 'Rahul'});

  final String userName;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(userName: widget.userName),
      const ReportPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        titleSpacing: 20,
        title: const Text.rich(
          TextSpan(
            children: [
              TextSpan(text: 'Community'),
              TextSpan(
                text: 'Voice',
                style: TextStyle(color: AppColors.primary),
              ),
            ],
          ),
          style: AppTextStyles.logo,
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Badge(
              smallSize: 8,
              backgroundColor: AppColors.error,
              child: Icon(Icons.notifications_none_rounded, size: 26),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 4, right: 16),
            child: GestureDetector(
              onTap: () => setState(() => _selectedIndex = 2),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.ink,
                child: Text(
                  widget.userName.isNotEmpty
                      ? widget.userName[0].toUpperCase()
                      : '?',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: AppColors.primary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.campaign_outlined),
            selectedIcon: Icon(
              Icons.campaign_rounded,
              color: AppColors.primary,
            ),
            label: 'Report',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded, color: AppColors.primary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
