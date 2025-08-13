import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/admin_event_provider.dart';
import '../models/admin_event.dart';

class AdminEventManagementScreen extends StatelessWidget {
  const AdminEventManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminEventProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: const Text('Event Management')),
      body: StreamBuilder<List<AdminEvent>>(
        stream: provider.eventStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final events = snapshot.data ?? [];
          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, i) {
              final event = events[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(event.title),
                  subtitle: Text(
                    'Date: ${event.date} \u2022 Registrations: ${event.registrations}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          // TODO: Implement update event
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.cancel, color: Colors.red),
                        onPressed: () async {
                          await provider.cancel(event.id);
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
          // TODO: Implement create event
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
