import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/admin_announcement.dart';

class AdminAnnouncementProvider extends ChangeNotifier {
  Stream<List<AdminAnnouncement>> get announcementStream => FirebaseFirestore
      .instance
      .collection('announcements')
      .snapshots()
      .map(
        (snap) => snap.docs
            .map(
              (d) => AdminAnnouncement(
                id: d.id,
                title: d['title'],
                content: d['content'],
                scheduledAt: (d['date'] as Timestamp).toDate(),
              ),
            )
            .toList(),
      );

  Future<void> create(AdminAnnouncement ann) async {
    await FirebaseFirestore.instance.collection('announcements').add({
      'title': ann.title,
      'content': ann.content,
      'date': ann.scheduledAt,
    });
  }

  Future<void> delete(String id) async {
    await FirebaseFirestore.instance
        .collection('announcements')
        .doc(id)
        .delete();
  }
}
