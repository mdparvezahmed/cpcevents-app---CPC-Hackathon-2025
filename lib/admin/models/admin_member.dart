import 'package:flutter/material.dart';

class AdminMember {
  final String id;
  final String name;
  final String email;
  final String status; // approved, pending, rejected, suspended
  final String phone;
  final String department;
  final String year;

  AdminMember({
    required this.id,
    required this.name,
    required this.email,
    required this.status,
    required this.phone,
    required this.department,
    required this.year,
  });
}
