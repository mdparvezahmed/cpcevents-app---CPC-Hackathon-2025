import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/admin_event.dart';

class AdminEventProvider extends ChangeNotifier {
  Stream<List<AdminEvent>> get eventStream => FirebaseFirestore.instance
      .collection('events')
      .snapshots()
      .map(
        (snap) => snap.docs
            .map(
              (d) => AdminEvent(
                id: d.id,
                title: d['title'],
                date: d['date'],
                registrations: d['registrations'] ?? 0,
              ),
            )
            .toList(),
      );

  Future<void> create(AdminEvent event) async {
    await FirebaseFirestore.instance.collection('events').add({
      'title': event.title,
      'date': event.date,
      'registrations': event.registrations,
    });
  }

  Future<void> cancel(String id) async {
    await FirebaseFirestore.instance.collection('events').doc(id).delete();
  }
}
