import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/jadwal_service.dart';
import '../models/jadwal.dart';

class JadwalPage extends StatefulWidget {
  const JadwalPage({super.key});

  @override
  State<JadwalPage> createState() => _JadwalPageState();
}

class _JadwalPageState extends State<JadwalPage> {
  final service = JadwalService();

  String? mkId, mkNama;
  String? dosenId, dosenNama;
  String? ruanganId, ruanganNama;
  String? jamId, jamText;
  bool _showForm = false;

  // Warna untuk hari-hari
  final Map<String, Color> dayColors = {
    'Senin': Colors.blue,
    'Selasa': Colors.green,
    'Rabu': Colors.orange,
    'Kamis': Colors.purple,
    'Jumat': Colors.red,
    'Sabtu': Colors.teal,
    'Minggu': Colors.pink,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Jadwal Kuliah',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 2,
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                shape: BoxShape.circle,
              ),
              child: Icon(
                _showForm ? Icons.close : Icons.add,
                color: Colors.blue,
                size: 22,
              ),
            ),
            onPressed: () {
              setState(() {
                _showForm = !_showForm;
              });
            },
            tooltip: _showForm ? 'Tutup Form' : 'Tambah Jadwal',
          ),
        ],
      ),
      body: Column(
        children: [
          // Form Input (Expandable)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: _showForm ? 460 : 0,
            curve: Curves.easeInOut,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.schedule,
                                color: Colors.blue[700],
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Buat Jadwal Baru',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        
                        // Dropdown Mata Kuliah
                        _dropdown(
                          label: 'Mata Kuliah',
                          collection: 'mata_kuliah',
                          icon: Icons.book,
                          onChanged: (id, nama) {
                            mkId = id;
                            mkNama = nama;
                          },
                        ),
                        const SizedBox(height: 16),
                        
                        // Dropdown Dosen
                        _dropdown(
                          label: 'Dosen Pengajar',
                          collection: 'dosen',
                          icon: Icons.person,
                          onChanged: (id, nama) {
                            dosenId = id;
                            dosenNama = nama;
                          },
                        ),
                        const SizedBox(height: 16),
                        
                        // Dropdown Ruangan
                        _dropdown(
                          label: 'Ruangan',
                          collection: 'ruangan',
                          icon: Icons.meeting_room,
                          onChanged: (id, nama) {
                            ruanganId = id;
                            ruanganNama = nama;
                          },
                        ),
                        const SizedBox(height: 16),
                        
                        // Dropdown Jam
                        _dropdown(
                          label: 'Jam Kuliah',
                          collection: 'jam_kuliah',
                          icon: Icons.access_time,
                          customLabel: (d) =>
                              '${d['jam_mulai']} - ${d['jam_selesai']}',
                          onChanged: (id, jam) {
                            jamId = id;
                            jamText = jam;
                          },
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Simpan Button
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              if (mkId == null ||
                                  dosenId == null ||
                                  ruanganId == null ||
                                  jamId == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Semua field harus diisi'),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }

                              service.tambah(
                                mkId: mkId!,
                                mkNama: mkNama!,
                                dosenId: dosenId!,
                                dosenNama: dosenNama!,
                                ruanganId: ruanganId!,
                                ruanganNama: ruanganNama!,
                                jamId: jamId!,
                                jam: jamText!,
                              );
                              
                              setState(() {
                                _showForm = false;
                                mkId = null;
                                dosenId = null;
                                ruanganId = null;
                                jamId = null;
                              });
                              
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Jadwal $mkNama ditambahkan'),
                                  backgroundColor: Colors.green,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue[700],
                              foregroundColor: Colors.white,
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.save, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Simpan Jadwal',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Info Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            color: Colors.blue[50],
            child: StreamBuilder<List<Jadwal>>(
              stream: service.getAll(),
              builder: (context, snapshot) {
                final count = snapshot.hasData ? snapshot.data!.length : 0;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.blue[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.calendar_today,
                            color: Colors.blue[800],
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Jadwal',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                            Text(
                              '$count Jadwal',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[800],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.blue[300]!),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.today, size: 16, color: Colors.blue),
                          SizedBox(width: 4),
                          Text(
                            'Semua',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          
          // List Jadwal
          Expanded(
            child: StreamBuilder<List<Jadwal>>(
              stream: service.getAll(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          color: Colors.blue[700],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Memuat jadwal...',
                          style: TextStyle(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final data = snapshot.data!;
                if (data.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.schedule,
                            size: 60,
                            color: Colors.blue[300],
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Belum ada jadwal',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap tombol + untuk membuat jadwal',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: data.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final j = data[index];
                    final day = _extractDay(j.mataKuliah);
                    final color = dayColors[day] ?? Colors.blue;
                    
                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [color.withOpacity(0.1), Colors.white],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: color.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Time Badge
                              Container(
                                width: 60,
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                decoration: BoxDecoration(
                                  color: color.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.access_time,
                                      size: 18,
                                      color: color,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _formatTime(j.jam),
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: color,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              
                              const SizedBox(width: 16),
                              
                              // Content
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            j.mataKuliah,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black87,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        PopupMenuButton<String>(
                                          itemBuilder: (context) => [
                                            PopupMenuItem(
                                              value: 'edit',
                                              child: Row(
                                                children: [
                                                  Icon(Icons.edit, color: Colors.blue, size: 18),
                                                  const SizedBox(width: 8),
                                                  const Text('Edit'),
                                                ],
                                              ),
                                            ),
                                            PopupMenuItem(
                                              value: 'delete',
                                              child: Row(
                                                children: [
                                                  Icon(Icons.delete, color: Colors.red, size: 18),
                                                  const SizedBox(width: 8),
                                                  const Text('Hapus'),
                                                ],
                                              ),
                                            ),
                                          ],
                                          onSelected: (value) {
                                            if (value == 'delete') {
                                              showDialog(
                                                context: context,
                                                builder: (context) => AlertDialog(
                                                  title: const Text('Hapus Jadwal'),
                                                  content: Text(
                                                      'Yakin ingin menghapus ${j.mataKuliah}?'),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () => Navigator.pop(context),
                                                      child: const Text('Batal'),
                                                    ),
                                                    ElevatedButton(
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: Colors.red,
                                                      ),
                                                      onPressed: () {
                                                        service.hapus(j.id);
                                                        Navigator.pop(context);
                                                        ScaffoldMessenger.of(context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                                'Jadwal ${j.mataKuliah} dihapus'),
                                                            backgroundColor: Colors.green,
                                                            behavior: SnackBarBehavior.floating,
                                                          ),
                                                        );
                                                      },
                                                      child: const Text('Hapus',
                                                          style: TextStyle(color: Colors.white)),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.grey[100],
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.more_vert,
                                              color: Colors.grey[600],
                                              size: 18,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    
                                    const SizedBox(height: 8),
                                    
                                    // Dosen
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.person,
                                          size: 14,
                                          color: Colors.grey[600],
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            j.dosen,
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.grey[700],
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                    
                                    const SizedBox(height: 4),
                                    
                                    // Ruangan
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.location_on,
                                          size: 14,
                                          color: Colors.grey[600],
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            j.ruangan,
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.grey[700],
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                    
                                    const SizedBox(height: 8),
                                    
                                    // Hari
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: color.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.calendar_today,
                                            size: 12,
                                            color: color,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            day,
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: color,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required String collection,
    required IconData icon,
    String Function(Map<String, dynamic>)? customLabel,
    required Function(String id, String label) onChanged,
  }) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection(collection).snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.grey[400]),
                const SizedBox(width: 8),
                const Text('Memuat...', style: TextStyle(color: Colors.grey)),
              ],
            ),
          );
        }

        final items = snapshot.data!.docs;
        if (items.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.grey[400]),
                const SizedBox(width: 8),
                const Text('Data tidak tersedia', style: TextStyle(color: Colors.grey)),
              ],
            ),
          );
        }

        return InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(color: Colors.blue[700]),
            prefixIcon: Icon(icon, color: Colors.blue[700]),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.blue,
                width: 2,
              ),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              hint: Text('Pilih $label'),
              items: items.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                final labelText = customLabel != null
                    ? customLabel(data)
                    : data['nama'];
                return DropdownMenuItem<String>(
                  value: doc.id,
                  child: Text(
                    labelText,
                    style: const TextStyle(fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  final doc = items.firstWhere((doc) => doc.id == value);
                  final data = doc.data() as Map<String, dynamic>;
                  final labelText = customLabel != null
                      ? customLabel(data)
                      : data['nama'];
                  onChanged(value, labelText);
                }
              },
              value: _getSelectedValue(label, items),
            ),
          ),
        );
      },
    );
  }

  String? _getSelectedValue(String label, List<QueryDocumentSnapshot> items) {
    switch (label) {
      case 'Mata Kuliah':
        return mkId;
      case 'Dosen Pengajar':
        return dosenId;
      case 'Ruangan':
        return ruanganId;
      case 'Jam Kuliah':
        return jamId;
      default:
        return null;
    }
  }

  String _extractDay(String mataKuliah) {
    // Simple logic to extract day from course name
    // You might want to store day separately in your data model
    final days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
    for (var day in days) {
      if (mataKuliah.toLowerCase().contains(day.toLowerCase())) {
        return day;
      }
    }
    return 'Senin'; // Default
  }

  String _formatTime(String jam) {
    // Format time display
    if (jam.contains('-')) {
      final times = jam.split('-');
      if (times.length == 2) {
        return '${times[0].trim()}\n${times[1].trim()}';
      }
    }
    return jam;
  }
}