import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/mata_kuliah.dart';

class MataKuliahService {
  final _db = FirebaseFirestore.instance;

  Stream<List<MataKuliah>> getAll() {
    return _db.collection('mata_kuliah').snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => MataKuliah.fromMap(doc.id, doc.data()))
          .toList(),
    );
  }

  Future<void> tambah(String nama, int sks) async {
    await _db.collection('mata_kuliah').add({
      'nama': nama,
      'sks': sks,
    });
  }

  Future<void> hapus(String id) async {
    await _db.collection('mata_kuliah').doc(id).delete();
  }
}
