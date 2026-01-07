class Dosen {
  final String id;
  final String nama;
  final String nidn;

  Dosen({
    required this.id,
    required this.nama,
    required this.nidn,
  });

  factory Dosen.fromMap(String id, Map<String, dynamic> data) {
    return Dosen(
      id: id,
      nama: data['nama'],
      nidn: data['nidn'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'nidn': nidn,
    };
  }
}
