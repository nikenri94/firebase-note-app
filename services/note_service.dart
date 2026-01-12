import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class NoteService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> addNote(String title) async {
    final user = FirebaseAuth.instance.currentUser;

    await _db.collection('notes').add({
      'title': title,
      'userId': user!.uid,
      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getNotes() {
    final user = FirebaseAuth.instance.currentUser;

    return _db
        .collection('notes')
        .where('userId', isEqualTo: user!.uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}
