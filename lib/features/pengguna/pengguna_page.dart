import 'package:flutter/material.dart';
import '../../theme/galeria_colors.dart';
import '../../widgets/admin_components.dart';

class PenggunaModel {
  String nama;
  String email;
  String peran;
  String status;

  PenggunaModel({
    required this.nama,
    required this.email,
    required this.peran,
    this.status = 'Aktif',
  });
}

class PenggunaPage extends StatefulWidget {
  const PenggunaPage({super.key});

  @override
  State<PenggunaPage> createState() => _PenggunaPageState();
}

class _PenggunaPageState extends State<PenggunaPage> {
  final List<PenggunaModel> _users = [
    PenggunaModel(
      nama: 'Raka Pratama',
      email: 'raka@galeria.coffee',
      peran: 'Kasir',
    ),
    PenggunaModel(
      nama: 'Nadia Putri',
      email: 'nadia@galeria.coffee',
      peran: 'Admin',
    ),
    PenggunaModel(
      nama: 'Sinta Maharani',
      email: 'sinta@galeria.coffee',
      peran: 'Kasir',
    ),
  ];

  void _showUserDialog({PenggunaModel? existing, int? index}) {
    final namaCtrl = TextEditingController(text: existing?.nama ?? '');
    final emailCtrl = TextEditingController(text: existing?.email ?? '');
    String peran = existing?.peran ?? 'Kasir';
    String status = existing?.status ?? 'Aktif';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: GaleriaColors.surface,
          title: Text(existing == null ? 'Tambah Pengguna' : 'Edit Pengguna'),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nama lengkap',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: peran,
                  decoration: const InputDecoration(
                    labelText: 'Peran',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Kasir', child: Text('Kasir')),
                    DropdownMenuItem(value: 'Admin', child: Text('Admin')),
                  ],
                  onChanged: (val) {
                    if (val != null) setDialogState(() => peran = val);
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: status,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Aktif', child: Text('Aktif')),
                    DropdownMenuItem(
                      value: 'Nonaktif',
                      child: Text('Nonaktif'),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) setDialogState(() => status = val);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: GaleriaColors.primary,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (namaCtrl.text.trim().isEmpty ||
                    emailCtrl.text.trim().isEmpty) {
                  return;
                }
                setState(() {
                  final data = PenggunaModel(
                    nama: namaCtrl.text.trim(),
                    email: emailCtrl.text.trim(),
                    peran: peran,
                    status: status,
                  );
                  if (index != null) {
                    _users[index] = data;
                  } else {
                    _users.add(data);
                  }
                });
                Navigator.pop(ctx);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Pengguna'),
        content: Text(
          'Yakin ingin menghapus akun "${_users[index].nama}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              setState(() => _users.removeAt(index));
              Navigator.pop(ctx);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 36,
        vertical: isMobile ? 20 : 30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            breadcrumb: 'ADMIN  /  DATA MASTER',
            title: 'Pengguna',
            subtitle: 'Kelola akun dan hak akses tim GALERIA.',
            buttonLabel: '+ Tambah Pengguna',
            onButtonPressed: () => _showUserDialog(),
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              SmallPill(label: 'Daftar pengguna'),
              Spacer(),
              Text(
                '20 Des 2025',
                style: TextStyle(fontSize: 12, color: GaleriaColors.textMuted),
              ),
            ],
          ),
          const SizedBox(height: 14),
          DataTableCard(
            columns: const [
              'Nama lengkap',
              'Email',
              'Peran',
              'Status',
              'Aksi',
            ],
            flexes: const [3, 3, 2, 2, 2],
            rows: List.generate(_users.length, (i) {
              final user = _users[i];
              return TableRowData(
                cells: [
                  Text(
                    user.nama,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: GaleriaColors.textPrimary,
                    ),
                  ),
                  Text(
                    user.email,
                    style: const TextStyle(color: GaleriaColors.textPrimary),
                  ),
                  Text(
                    user.peran,
                    style: const TextStyle(color: GaleriaColors.textPrimary),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: StatusBadge(label: user.status),
                  ),
                  i == 0
                      ? ActionLinks(
                          onEdit: () => _showUserDialog(
                            existing: user,
                            index: i,
                          ),
                          onDelete: () => _confirmDelete(i),
                        )
                      : const Text(
                          '—',
                          style: TextStyle(color: GaleriaColors.textMuted),
                        ),
                ],
              );
            }),
            footerText: 'Data demo · Edit atau hapus melalui baris pertama.',
          ),
        ],
      ),
    );
  }
}