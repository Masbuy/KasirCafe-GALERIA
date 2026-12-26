import 'package:flutter/material.dart';

import '../../core/theme/galeria_colors.dart';
import 'galeria_sidebar.dart';
import 'galeria_top_bar.dart';

class GaleriaAppShell extends StatelessWidget {
  final String kasirName;
  final int activeNavIndex;
  final VoidCallback onTapKasir;
  final VoidCallback? onTapRiwayat;
  final VoidCallback? onTapKeluar;
  final Widget child;

  const GaleriaAppShell({
    super.key,
    required this.kasirName,
    this.activeNavIndex = 0,
    required this.onTapKasir,
    this.onTapRiwayat,
    this.onTapKeluar,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GaleriaColors.canvas,
      body: Column(
        children: [
          const GaleriaTopBar(),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GaleriaSidebar(
                  kasirName: kasirName,
                  activeIndex: activeNavIndex,
                  onTapKasir: onTapKasir,
                  onTapRiwayat: onTapRiwayat,
                  onTapKeluar: onTapKeluar,
                ),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
