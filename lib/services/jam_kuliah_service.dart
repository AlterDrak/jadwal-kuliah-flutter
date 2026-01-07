import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/jam_kuliah.dart';

class JamKuliahService {
  final _db = FirebaseFirestore.instance;

  Stream<List<JamKuliah>> getAll() {
    return _db
        .collection('jam_kuliah')
        .orderBy('jam_mulai')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => JamKuliah.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> tambah(String mulai, String selesai) async {
    await _db.collection('jam_kuliah').add({
      'jam_mulai': mulai,
      'jam_selesai': selesai,
    });
  }

  Future<void> hapus(String id) async {
    await _db.collection('jam_kuliah').doc(id).delete();
  }
}
