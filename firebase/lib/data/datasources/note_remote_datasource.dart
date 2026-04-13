import 'package:cloud_firestore/cloud_firestore.dart';

class NoteRemoteDataSource {
  final FirebaseFirestore firestore;

  NoteRemoteDataSource(this.firestore);

  Future<void> addNote(String text) async {
    await firestore.collection('notes').add({
      'text': text,
      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getNotes() {
    return firestore.collection('notes').snapshots();
  }
}