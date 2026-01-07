class MataKuliah {
  final String id;
  final String nama;
  final int sks;

  MataKuliah({
    required this.id,
    required this.nama,
    required this.sks,
  });

  factory MataKuliah.fromMap(String id, Map<String, dynamic> data) {
    return MataKuliah(
      id: id,
      nama: data['nama'],
      sks: data['sks'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'sks': sks,
    };
  }
}
