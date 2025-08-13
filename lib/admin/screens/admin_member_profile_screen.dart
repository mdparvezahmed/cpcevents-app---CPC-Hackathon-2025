import 'package:flutter/material.dart';
import '../providers/admin_member_provider.dart';
import 'package:provider/provider.dart';

class AdminMemberProfileScreen extends StatelessWidget {
  final String memberId;
  const AdminMemberProfileScreen({super.key, required this.memberId});

  @override
  Widget build(BuildContext context) {
    final member = Provider.of<AdminMemberProvider>(
      context,
      listen: false,
    ).members.firstWhere((m) => m.id == memberId);
    return Scaffold(
      appBar: AppBar(title: Text(member.name)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Name: ${member.name}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text('Email: ${member.email}'),
                const SizedBox(height: 8),
                Text('Phone: ${member.phone}'),
                const SizedBox(height: 8),
                Text('Department: ${member.department}'),
                const SizedBox(height: 8),
                Text('Year: ${member.year}'),
                const SizedBox(height: 8),
                Text('Status: ${member.status}'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
