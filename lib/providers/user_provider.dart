import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;

  Future<void> updateUserInfo(UserModel updated) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .update(updated.toMap());
    _user = updated;
    notifyListeners();
  }

  Future<void> loadUser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();
    if (doc.exists) {
      _user = UserModel.fromMap(user.uid, doc.data()!);
      notifyListeners();
    }
  }

  Future<void> updatePhotoUrl(String url) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || _user == null) return;
    await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
      'photoUrl': url,
    });
    _user = UserModel(
      uid: _user!.uid,
      fullName: _user!.fullName,
      email: _user!.email,
      phone: _user!.phone,
      department: _user!.department,
      academicYear: _user!.academicYear,
      isApproved: _user!.isApproved,
      createdAt: _user!.createdAt,
      photoUrl: url,
    );
    notifyListeners();
  }

  void clearUser() {
    _user = null;
    notifyListeners();
  }
}
