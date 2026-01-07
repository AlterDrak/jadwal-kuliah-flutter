class Jadwal {
  final String id;
  final String mataKuliah;
  final String dosen;
  final String ruangan;
  final String jam;

  Jadwal({
    required this.id,
    required this.mataKuliah,
    required this.dosen,
    required this.ruangan,
    required this.jam,
  });

  factory Jadwal.fromMap(String id, Map<String, dynamic> data) {
    return Jadwal(
      id: id,
      mataKuliah: data['mata_kuliah_nama'],
      dosen: data['dosen_nama'],
      ruangan: data['ruangan_nama'],
      jam: data['jam'],
    );
  }
}
