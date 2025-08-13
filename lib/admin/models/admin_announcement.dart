import 'package:flutter/material.dart';

class AdminAnnouncement {
  final String id;
  final String title;
  final String content;
  final DateTime scheduledAt;

  AdminAnnouncement({
    required this.id,
    required this.title,
    required this.content,
    required this.scheduledAt,
  });
}
