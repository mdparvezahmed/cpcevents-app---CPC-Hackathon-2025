import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminAuthProvider extends ChangeNotifier {
  bool _isAdmin = false;
  bool get isAdmin => _isAdmin;

  Future<void> login(String email, String password) async {
    try {
      print('Attempting admin login for: $email');
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      print('Firebase Auth success, UID: \'${cred.user?.uid}\'');
      // Check Firestore for isAdmin field
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(cred.user!.uid)
          .get();
      print('Firestore doc data: \'${doc.data()}\'');
      final isAdmin = doc.data()?['isAdmin'] == true;
      print('isAdmin field: $isAdmin');
      _isAdmin = isAdmin;
      notifyListeners();
      if (!isAdmin) {
        throw Exception('Not an admin account');
      }
    } on FirebaseAuthException catch (e) {
      print('FirebaseAuthException: ${e.message}');
      _isAdmin = false;
      notifyListeners();
      throw Exception(e.message ?? 'Login failed');
    } catch (e) {
      print('Admin login error: $e');
      _isAdmin = false;
      notifyListeners();
      rethrow;
    }
  }

  void logout() {
    _isAdmin = false;
    notifyListeners();
  }
}
