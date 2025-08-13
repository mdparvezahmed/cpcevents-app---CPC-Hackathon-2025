import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  final String? id;
  final String title;
  final String date;
  final String details;
  final int registrations;

  Event({
    this.id,
    required this.title,
    required this.date,
    required this.details,
    this.registrations = 0,
  });

  factory Event.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return Event(
      id: doc.id,
      title: data['title']?.toString() ?? '',
      date: data['date']?.toString() ?? '',
      details: data['details']?.toString() ?? '',
      registrations: (data['registrations'] is int)
          ? data['registrations'] as int
          : int.tryParse(data['registrations']?.toString() ?? '') ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'title': title,
    'date': date,
    'details': details,
    'registrations': registrations,
  };
}

class EventProvider extends ChangeNotifier {
  Stream<List<Event>> get eventStream => FirebaseFirestore.instance
      .collection('events')
      .orderBy('date', descending: true)
      .snapshots()
      .map((snap) => snap.docs.map((d) => Event.fromDoc(d)).toList());

  Future<void> addEvent(Event event) async {
    try {
      await FirebaseFirestore.instance.collection('events').add(event.toMap());
    } catch (e) {
      debugPrint('Error adding event: $e');
      rethrow;
    }
  }

  Future<void> deleteEvent(String id) async {
    try {
      await FirebaseFirestore.instance.collection('events').doc(id).delete();
    } catch (e) {
      debugPrint('Error deleting event: $e');
      rethrow;
    }
  }
}
