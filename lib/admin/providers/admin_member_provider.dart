import 'package:flutter/material.dart';
import '../models/admin_member.dart';

class AdminMemberProvider extends ChangeNotifier {
  List<AdminMember> _members = [
    AdminMember(
      id: '1',
      name: 'Alice',
      email: 'alice@email.com',
      status: 'approved',
      phone: '1234567890',
      department: 'CSE',
      year: '3',
    ),
    AdminMember(
      id: '2',
      name: 'Bob',
      email: 'bob@email.com',
      status: 'pending',
      phone: '0987654321',
      department: 'ECE',
      year: '2',
    ),
  ];

  List<AdminMember> get members => _members;

  void approve(String id) {
    _updateStatus(id, 'approved');
  }

  void reject(String id) {
    _updateStatus(id, 'rejected');
  }

  void suspend(String id) {
    _updateStatus(id, 'suspended');
  }

  void _updateStatus(String id, String status) {
    final idx = _members.indexWhere((m) => m.id == id);
    if (idx != -1) {
      _members[idx] = AdminMember(
        id: _members[idx].id,
        name: _members[idx].name,
        email: _members[idx].email,
        status: status,
        phone: _members[idx].phone,
        department: _members[idx].department,
        year: _members[idx].year,
      );
      notifyListeners();
    }
  }

  AdminMember? getById(String id) {
    try {
      return _members.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }
}
