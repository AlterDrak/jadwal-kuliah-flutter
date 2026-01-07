class Ruangan {
  final String id;
  final String nama;
  final String gedung;

  Ruangan({
    required this.id,
    required this.nama,
    required this.gedung,
  });

  factory Ruangan.fromMap(String id, Map<String, dynamic> data) {
    return Ruangan(
      id: id,
      nama: data['nama'],
      gedung: data['gedung'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'gedung': gedung,
    };
  }
}
