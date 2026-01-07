class JamKuliah {
  final String id;
  final String jamMulai;
  final String jamSelesai;

  JamKuliah({
    required this.id,
    required this.jamMulai,
    required this.jamSelesai,
  });

  factory JamKuliah.fromMap(String id, Map<String, dynamic> data) {
    return JamKuliah(
      id: id,
      jamMulai: data['jam_mulai'],
      jamSelesai: data['jam_selesai'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'jam_mulai': jamMulai,
      'jam_selesai': jamSelesai,
    };
  }
}
