import 'package:flutter/material.dart';

import '../../core/constants/galeria_constants.dart';
import '../../core/theme/galeria_colors.dart';

class GaleriaSidebar extends StatelessWidget {
  final String kasirName;
  final int activeIndex; // 0 = Kasir, 1 = Riwayat Transaksi
  final VoidCallback onTapKasir;
  final VoidCallback? onTapRiwayat;
  final VoidCallback? onTapKeluar;

  const GaleriaSidebar({
    super.key,
    required this.kasirName,
    this.activeIndex = 0,
    required this.onTapKasir,
    this.onTapRiwayat,
    this.onTapKeluar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 224,
      color: GaleriaColors.espresso,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Text(
              'RUANG KERJA',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 8),
          _NavItem(
            icon: Icons.coffee_outlined,
            label: 'Kasir',
            active: activeIndex == 0,
            onTap: onTapKasir,
          ),
          const SizedBox(height: 6),
          _NavItem(
            icon: Icons.receipt_long_outlined,
            label: 'Riwayat Transaksi',
            active: activeIndex == 1,
            onTap: onTapRiwayat ?? () {},
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: GaleriaColors.espressoSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.coffee, color: Colors.white70, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kasirName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Text(
                        '${GaleriaConstants.roleKasir} · ${GaleriaConstants.shiftShort}',
                        style: TextStyle(color: Colors.white60, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          InkWell(
            onTap: onTapKeluar,
            borderRadius: BorderRadius.circular(8),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Icon(Icons.logout, color: Colors.white70, size: 18),
                  SizedBox(width: 10),
                  Text('Keluar', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: active ? GaleriaColors.espressoSoft : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: active ? Colors.white : Colors.white70, size: 19),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: active ? Colors.white : Colors.white70,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
