import 'package:flutter/material.dart';
import '../theme/galeria_colors.dart';
import 'kategori/kategori_page.dart';
import 'pengguna/pengguna_page.dart';
import 'laporan_penjualan/laporan_penjualan_page.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _selectedIndex = 2;

  final List<_NavItem> _navItems = const [
    _NavItem(icon: Icons.grid_view_rounded, label: 'Ringkasan'),
    _NavItem(icon: Icons.inventory_2_outlined, label: 'Produk'),
    _NavItem(icon: Icons.local_offer_outlined, label: 'Kategori'),
    _NavItem(icon: Icons.people_outline_rounded, label: 'Pengguna'),
    _NavItem(icon: Icons.receipt_long_outlined, label: 'Transaksi'),
    _NavItem(icon: Icons.bar_chart_rounded, label: 'Laporan Penjualan'),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    if (isMobile) {
      return Scaffold(
        backgroundColor: GaleriaColors.background,
        appBar: AppBar(
          backgroundColor: GaleriaColors.surface,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Divider(height: 1, color: GaleriaColors.border),
          ),
          iconTheme: const IconThemeData(color: GaleriaColors.textPrimary),
          titleSpacing: 0,
          title: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: GaleriaColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.local_cafe_rounded,
                  color: Colors.white,
                  size: 17,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'GALERIA',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  letterSpacing: 1.0,
                  color: GaleriaColors.textPrimary,
                ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: GaleriaColors.pillBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Admin',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: GaleriaColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        drawer: Drawer(
          width: 260,
          backgroundColor: GaleriaColors.sidebar,
          child: SafeArea(child: _buildSidebarContent(closeDrawer: true)),
        ),
        body: _buildPageContent(),
      );
    }

    // Tampilan Web / Tablet / Desktop
    return Scaffold(
      body: Column(
        children: [
          _buildDesktopTopBar(),
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 224,
                  color: GaleriaColors.sidebar,
                  child: _buildSidebarContent(closeDrawer: false),
                ),
                Expanded(
                  child: Container(
                    color: GaleriaColors.background,
                    child: _buildPageContent(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopTopBar() {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: GaleriaColors.surface,
        border: Border(
          bottom: BorderSide(color: GaleriaColors.border, width: 1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: GaleriaColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.local_cafe_rounded,
              color: Colors.white,
              size: 19,
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'GALERIA',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 16,
              letterSpacing: 1.1,
              color: GaleriaColors.textPrimary,
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            '/  GALERIA Coffee Shop',
            style: TextStyle(
              fontSize: 13,
              color: GaleriaColors.textMuted,
            ),
          ),
          const Spacer(),
          const Text(
            'Sabtu, 20 Des 2025',
            style: TextStyle(
              fontSize: 12.5,
              color: GaleriaColors.textMuted,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: GaleriaColors.pillBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'Admin',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: GaleriaColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarContent({required bool closeDrawer}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 22, 14, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'RUANG KERJA',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0,
                color: Color(0xFFB5A499),
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...List.generate(_navItems.length, (index) {
            final item = _navItems[index];
            final isActive = _selectedIndex == index;
            final isFarhanFeature = index == 2 || index == 3 || index == 5;

            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () {
                  setState(() => _selectedIndex = index);
                  if (closeDrawer) Navigator.pop(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? GaleriaColors.sidebarActive
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        item.icon,
                        size: 18,
                        color: isActive
                            ? Colors.white
                            : isFarhanFeature
                                ? const Color(0xFFE6DDD6)
                                : const Color(0xFF9C897C),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight:
                                isActive ? FontWeight.w600 : FontWeight.w400,
                            color: isActive
                                ? Colors.white
                                : isFarhanFeature
                                    ? const Color(0xFFE6DDD6)
                                    : const Color(0xFF9C897C),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: GaleriaColors.sidebarCard,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.lock_outline_rounded,
                  size: 18,
                  color: Color(0xFFD6C8BE),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nadia Putri',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Administrator',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFFC0AEA2),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () {
              if (closeDrawer) Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Aksi Keluar diklik')),
              );
            },
            borderRadius: BorderRadius.circular(8),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.logout_rounded,
                    size: 17,
                    color: Color(0xFFD6C8BE),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Keluar',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFFE6DDD6),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageContent() {
    switch (_selectedIndex) {
      case 2:
        return const KategoriPage();
      case 3:
        return const PenggunaPage();
      case 5:
        return const LaporanPenjualanPage();
      default:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Halaman "${_navItems[_selectedIndex].label}" dikerjakan oleh anggota tim lain.\nPilih Kategori, Pengguna, atau Laporan Penjualan.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: GaleriaColors.textMuted,
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ),
        );
    }
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}