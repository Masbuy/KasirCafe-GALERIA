import 'package:flutter/material.dart';
import '../../theme/galeria_colors.dart';
import '../../widgets/admin_components.dart';

class KategoriModel {
  String nama;
  String kode;
  int jumlahMenu;
  String status;

  KategoriModel({
    required this.nama,
    required this.kode,
    required this.jumlahMenu,
    this.status = 'Aktif',
  });
}

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  final List<KategoriModel> _items = [
    KategoriModel(nama: 'Kopi', kode: 'KOP', jumlahMenu: 3),
    KategoriModel(nama: 'Non-kopi', kode: 'NON', jumlahMenu: 2),
    KategoriModel(nama: 'Pastri', kode: 'PAS', jumlahMenu: 1),
  ];

  void _showKategoriDialog({KategoriModel? existing, int? index}) {
    final namaCtrl = TextEditingController(text: existing?.nama ?? '');
    final kodeCtrl = TextEditingController(text: existing?.kode ?? '');
    final jumlahCtrl = TextEditingController(
      text: existing != null ? existing.jumlahMenu.toString() : '0',
    );
    String status = existing?.status ?? 'Aktif';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: GaleriaColors.surface,
          title: Text(existing == null ? 'Tambah Kategori' : 'Edit Kategori'),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nama kategori',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: kodeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Kode (contoh: KOP)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: jumlahCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Jumlah menu',
                    border: OutlineInputBorder(),
                  ),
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
                    kodeCtrl.text.trim().isEmpty) {
                  return;
                }
                setState(() {
                  final data = KategoriModel(
                    nama: namaCtrl.text.trim(),
                    kode: kodeCtrl.text.trim().toUpperCase(),
                    jumlahMenu: int.tryParse(jumlahCtrl.text.trim()) ?? 0,
                    status: status,
                  );
                  if (index != null) {
                    _items[index] = data;
                  } else {
                    _items.add(data);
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
        title: const Text('Hapus Kategori'),
        content: Text(
          'Yakin ingin menghapus kategori "${_items[index].nama}"?',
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
              setState(() => _items.removeAt(index));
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
            title: 'Kategori',
            subtitle: 'Kelompokkan menu agar lebih mudah ditemukan kasir.',
            buttonLabel: '+ Tambah Kategori',
            onButtonPressed: () => _showKategoriDialog(),
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              SmallPill(label: 'Daftar kategori'),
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
              'Nama kategori',
              'Kode',
              'Jumlah menu',
              'Status',
              'Aksi',
            ],
            flexes: const [3, 2, 2, 2, 2],
            rows: List.generate(_items.length, (i) {
              final item = _items[i];
              return TableRowData(
                cells: [
                  Text(
                    item.nama,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: GaleriaColors.textPrimary,
                    ),
                  ),
                  Text(
                    item.kode,
                    style: const TextStyle(color: GaleriaColors.textPrimary),
                  ),
                  Text(
                    '${item.jumlahMenu} menu',
                    style: const TextStyle(color: GaleriaColors.textPrimary),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: StatusBadge(label: item.status),
                  ),
                  i == 0
                      ? ActionLinks(
                          onEdit: () => _showKategoriDialog(
                            existing: item,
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