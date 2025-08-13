import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/admin_login_screen.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/admin_member_management_screen.dart';
import 'screens/admin_event_management_screen.dart';
import 'screens/admin_announcement_management_screen.dart';
import 'screens/admin_analytics_screen.dart';
import 'providers/admin_auth_provider.dart';
import 'providers/admin_member_provider.dart';
import 'providers/admin_event_provider.dart';
import 'providers/admin_announcement_provider.dart';

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AdminAuthProvider()),
        ChangeNotifierProvider(create: (_) => AdminMemberProvider()),
        ChangeNotifierProvider(create: (_) => AdminEventProvider()),
        ChangeNotifierProvider(create: (_) => AdminAnnouncementProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/admin/login',
        routes: {
          '/admin/login': (_) => const AdminLoginScreen(),
          '/admin/dashboard': (_) => const AdminDashboardScreen(),
          '/admin/members': (_) => const AdminMemberManagementScreen(),
          '/admin/events': (_) => const AdminEventManagementScreen(),
          '/admin/announcements': (_) =>
              const AdminAnnouncementManagementScreen(),
          '/admin/analytics': (_) => const AdminAnalyticsScreen(),
        },
      ),
    );
  }
}
