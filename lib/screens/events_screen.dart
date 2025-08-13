import '../../providers/event_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../providers/event_registration_provider.dart';
import '../../models/event_registration.dart';
import 'event_registration_screen.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).user;
    final isAdmin =
        user?.email == 'newcodew@gmail.com' || (user?.isAdmin ?? false);

    return Scaffold(
      // No AppBar for a minimal look
      body: Consumer<EventProvider>(
        builder: (context, provider, _) {
          return StreamBuilder<List<Event>>(
            stream: provider.eventStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final events = (snapshot.data ?? [])
                  .where((e) => e.title.isNotEmpty && e.date.isNotEmpty)
                  .toList();

              if (events.isEmpty) {
                return const Center(child: Text('No events yet.'));
              }

              return ListView.builder(
                itemCount: events.length,
                padding: const EdgeInsets.only(bottom: 24),
                itemBuilder: (context, i) {
                  final event = events[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.event, color: Colors.blue),
                      title: Text(
                        event.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today,
                                size: 16,
                                color: Colors.blueGrey,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                event.date,
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                          if (event.details.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Text(
                                event.details,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.people,
                                size: 16,
                                color: Colors.blue,
                              ),
                              const SizedBox(width: 6),
                              Text('${event.registrations} registered'),
                            ],
                          ),
                        ],
                      ),
                      trailing: isAdmin
                          ? IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                try {
                                  await provider.deleteEvent(event.id!);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Event deleted successfully',
                                      ),
                                    ),
                                  );
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Failed to delete: $e'),
                                    ),
                                  );
                                }
                              },
                            )
                          : ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => EventRegistrationScreen(
                                      eventId: event.id!,
                                      eventTitle: event.title,
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Register'),
                            ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: isAdmin
          ? FloatingActionButton(
              onPressed: () {
                _showAddEventDialog(context);
              },
              child: const Icon(Icons.add),
              tooltip: 'Add Event',
            )
          : null,
    );
  }

  void _showAddEventDialog(BuildContext context) {
    final titleController = TextEditingController();
    final dateController = TextEditingController();
    final detailsController = TextEditingController();
    bool isLoading = false;

    showDialog(
      context: context,
      barrierDismissible: !isLoading,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: const Text('Add Event'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(labelText: 'Title'),
                  ),
                  TextField(
                    controller: dateController,
                    decoration: const InputDecoration(
                      labelText: 'Date (YYYY-MM-DD)',
                    ),
                  ),
                  TextField(
                    controller: detailsController,
                    decoration: const InputDecoration(labelText: 'Details'),
                    maxLines: 2,
                  ),
                  if (isLoading)
                    const Padding(
                      padding: EdgeInsets.only(top: 16.0),
                      child: CircularProgressIndicator(),
                    ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: isLoading
                    ? null
                    : () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        if (titleController.text.isEmpty ||
                            dateController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please fill all fields'),
                            ),
                          );
                          return;
                        }

                        setState(() => isLoading = true);

                        try {
                          await dialogContext.read<EventProvider>().addEvent(
                            Event(
                              title: titleController.text.trim(),
                              date: dateController.text.trim(),
                              details: detailsController.text.trim(),
                            ),
                          );

                          if (dialogContext.mounted) {
                            Navigator.pop(dialogContext);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Event added successfully'),
                              ),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Failed to add: $e')),
                          );
                        } finally {
                          setState(() => isLoading = false);
                        }
                      },
                child: const Text('Add'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class EventRegistrationsAdminScreen extends StatelessWidget {
  final String eventId;
  final String eventTitle;
  const EventRegistrationsAdminScreen({
    super.key,
    required this.eventId,
    required this.eventTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Registrations for $eventTitle')),
      body: FutureBuilder<List<EventRegistration>>(
        future: context
            .read<EventRegistrationProvider>()
            .getRegistrationsForEvent(eventId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No registrations yet.'));
          }
          final regs = snapshot.data!;
          return ListView.builder(
            itemCount: regs.length,
            itemBuilder: (context, i) {
              final reg = regs[i];
              return ListTile(
                title: Text(reg.userName),
                subtitle: Text(reg.userEmail),
              );
            },
          );
        },
      ),
    );
  }
}
