import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/event_registration.dart';

class EventRegistrationProvider extends ChangeNotifier {
  Future<void> registerForEvent(EventRegistration reg) async {
    final firestore = FirebaseFirestore.instance;
    // Check if this user already registered for this event
    final existing = await firestore
        .collection('event_registrations')
        .where('eventId', isEqualTo: reg.eventId)
        .where('userId', isEqualTo: reg.userId)
        .limit(1)
        .get();
    if (existing.docs.isNotEmpty) {
      throw Exception('You have already registered for this event.');
    }
    await firestore.collection('event_registrations').add(reg.toMap());
    // Increment the registrations count atomically in the event document
    final eventDoc = firestore.collection('events').doc(reg.eventId);
    await eventDoc.update({'registrations': FieldValue.increment(1)});
    notifyListeners();
  }

  Future<List<EventRegistration>> getRegistrationsForEvent(
    String eventId,
  ) async {
    final query = await FirebaseFirestore.instance
        .collection('event_registrations')
        .where('eventId', isEqualTo: eventId)
        .get();
    return query.docs
        .map((doc) => EventRegistration.fromMap(doc.data()))
        .toList();
  }
}
