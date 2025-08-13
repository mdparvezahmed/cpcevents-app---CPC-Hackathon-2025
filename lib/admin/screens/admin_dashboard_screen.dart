import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/admin_auth_provider.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy stats for now
    final memberCount = 120;
    final upcomingEvents = 5;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Provider.of<AdminAuthProvider>(context, listen: false).logout();
              Navigator.pushReplacementNamed(context, '/admin/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _StatCard(title: 'Members', value: memberCount.toString()),
                const SizedBox(width: 16),
                _StatCard(
                  title: 'Upcoming Events',
                  value: upcomingEvents.toString(),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    leading: const Icon(Icons.people),
                    title: const Text('Member Management'),
                    onTap: () => Navigator.pushNamed(context, '/admin/members'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.event),
                    title: const Text('Event Management'),
                    onTap: () => Navigator.pushNamed(context, '/admin/events'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.announcement),
                    title: const Text('Announcement Management'),
                    onTap: () =>
                        Navigator.pushNamed(context, '/admin/announcements'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.analytics),
                    title: const Text('Analytics'),
                    onTap: () =>
                        Navigator.pushNamed(context, '/admin/analytics'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
