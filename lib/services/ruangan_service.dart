import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/ruangan.dart';

class RuanganService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Ruangan>> getAll() {
    return _db.collection('ruangan').snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => Ruangan.fromMap(doc.id, doc.data()))
          .toList(),
    );
  }

  Future<void> tambah(String nama, String gedung) async {
    await _db.collection('ruangan').add({
      'nama': nama,
      'gedung': gedung,
    });
  }

  Future<void> hapus(String id) async {
    await _db.collection('ruangan').doc(id).delete();
  }
}
