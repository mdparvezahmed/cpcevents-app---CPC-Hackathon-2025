import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/admin_announcement_provider.dart';

class AdminAnnouncementManagementScreen extends StatelessWidget {
  const AdminAnnouncementManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminAnnouncementProvider>(
      context,
      listen: false,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Announcement Management')),
      body: StreamBuilder(
        stream: provider.announcementStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final announcements = snapshot.data ?? [];
          return ListView.builder(
            itemCount: announcements.length,
            itemBuilder: (context, i) {
              final ann = announcements[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(ann.title),
                  subtitle: Text('Scheduled: ${ann.scheduledAt}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          // TODO: Implement update announcement
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await provider.delete(ann.id);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement create announcement
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
