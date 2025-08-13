import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Announcement {
  final String? id;
  final String title;
  final String content;
  final String date;

  Announcement({
    this.id,
    required this.title,
    required this.content,
    required this.date,
  });

  factory Announcement.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return Announcement(
      id: doc.id,
      title: data['title']?.toString() ?? '',
      content: data['content']?.toString() ?? '',
      date: data['date']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
    'title': title,
    'content': content,
    'date': date,
  };
}

class AnnouncementProvider extends ChangeNotifier {
  Stream<List<Announcement>> get announcementStream => FirebaseFirestore
      .instance
      .collection('announcements')
      .orderBy('date', descending: true)
      .snapshots()
      .map((snap) => snap.docs.map((d) => Announcement.fromDoc(d)).toList());

  Future<void> addAnnouncement(Announcement ann) async {
    try {
      await FirebaseFirestore.instance
          .collection('announcements')
          .add(ann.toMap());
    } catch (e) {
      debugPrint('Error adding announcement: $e');
      rethrow;
    }
  }

  Future<void> deleteAnnouncement(String id) async {
    try {
      await FirebaseFirestore.instance
          .collection('announcements')
          .doc(id)
          .delete();
    } catch (e) {
      debugPrint('Error deleting announcement: $e');
      rethrow;
    }
  }
}
