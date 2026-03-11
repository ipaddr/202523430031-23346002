import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class NotesService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? '';

  Stream<QuerySnapshot<Map<String, dynamic>>> allNotesStream() {
    return _firestore
        .collection('users')
        .doc(_uid)
        .collection('notes')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> createNote(String text) async {
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('notes')
        .add({'text': text, 'createdAt': FieldValue.serverTimestamp()});
  }

  Future<void> updateNote(String docId, String newText) async {
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('notes')
        .doc(docId)
        .update({'text': newText});
  }

  Future<void> deleteNote(String docId) async {
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('notes')
        .doc(docId)
        .delete();
  }
}