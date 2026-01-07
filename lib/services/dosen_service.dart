import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/dosen.dart';

class DosenService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Dosen>> getAll() {
    return _db.collection('dosen').snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => Dosen.fromMap(doc.id, doc.data()))
          .toList(),
    );
  }

  Future<void> tambah(String nama, String nidn) async {
    await _db.collection('dosen').add({
      'nama': nama,
      'nidn': nidn,
    });
  }

  Future<void> hapus(String id) async {
    await _db.collection('dosen').doc(id).delete();
  }
}
