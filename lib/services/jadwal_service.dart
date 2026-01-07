import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/jadwal.dart';

class JadwalService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Jadwal>> getAll() {
    return _db.collection('jadwal_kuliah').snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => Jadwal.fromMap(doc.id, doc.data()))
          .toList(),
    );
  }

  Future<void> tambah({
    required String mkId,
    required String mkNama,
    required String dosenId,
    required String dosenNama,
    required String ruanganId,
    required String ruanganNama,
    required String jamId,
    required String jam,
  }) async {
    await _db.collection('jadwal_kuliah').add({
      'mata_kuliah_id': mkId,
      'mata_kuliah_nama': mkNama,
      'dosen_id': dosenId,
      'dosen_nama': dosenNama,
      'ruangan_id': ruanganId,
      'ruangan_nama': ruanganNama,
      'jam_id': jamId,
      'jam': jam,
    });
  }

  Future<void> hapus(String id) async {
    await _db.collection('jadwal_kuliah').doc(id).delete();
  }
}
