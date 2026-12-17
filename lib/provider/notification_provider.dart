import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class NotificationProvider with ChangeNotifier {
  bool notif50 = false;
  bool notif70 = false;

  void addNotif50(bool val) {
    notif50 = val;
    notifyListeners();
  }

  void addNotif70(bool val) {
    notif70 = val;
    notifyListeners();
  }

  Future<void> loadNotification() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final uid = user.uid;

    final docs = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('settings')
        .doc('notifications')
        .get();

    notif50 = docs.data()?['notif50'] ?? false;
    notif70 = docs.data()?['notif70'] ?? false;

    notifyListeners();
  }
}
