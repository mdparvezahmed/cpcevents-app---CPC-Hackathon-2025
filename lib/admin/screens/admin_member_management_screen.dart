import 'package:flutter/material.dart';
import '../providers/admin_member_provider.dart';
// ...existing code...
import 'package:provider/provider.dart';
import 'admin_member_profile_screen.dart';

class AdminMemberManagementScreen extends StatelessWidget {
  const AdminMemberManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Member Management')),
      body: Consumer<AdminMemberProvider>(
        builder: (context, provider, _) {
          return ListView.builder(
            itemCount: provider.members.length,
            itemBuilder: (context, i) {
              final member = provider.members[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(member.name),
                  subtitle: Text('${member.email} • ${member.status}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: member.status == 'approved'
                            ? null
                            : () => provider.approve(member.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: member.status == 'rejected'
                            ? null
                            : () => provider.reject(member.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.block, color: Colors.orange),
                        onPressed: member.status == 'suspended'
                            ? null
                            : () => provider.suspend(member.id),
                      ),
                    ],
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          AdminMemberProfileScreen(memberId: member.id),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
