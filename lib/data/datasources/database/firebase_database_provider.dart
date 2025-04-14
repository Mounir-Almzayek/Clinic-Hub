/*

import 'package:firebase_database/firebase_database.dart';

class FirebaseDatabaseProvider {
  final DatabaseReference _databaseReference = FirebaseDatabase.instance.ref();

  Future<void> addData(String path, Map<String, dynamic> data) async {
    try {
      await _databaseReference.child(path).push().set(data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateData(String path, Map<String, dynamic> data) async {
    try {
      await _databaseReference.child(path).update(data);
    } catch (e) {
      rethrow;
    }
  }

  Future<DataSnapshot> getData(String path) async {
    try {
      return await _databaseReference.child(path).get();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteData(String path) async {
    try {
      await _databaseReference.child(path).remove();
    } catch (e) {
      rethrow;
    }
  }
}

 */