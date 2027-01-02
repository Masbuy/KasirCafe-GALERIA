import 'package:flutter/material.dart';
import '../../theme/galeria_colors.dart';
import '../../widgets/admin_components.dart';

class LaporanPenjualanPage extends StatelessWidget {
  const LaporanPenjualanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    final salesTrend = const [
      _BarData('Min', '0,9', 0.9, Color(0xFFE4D0BA)),
      _BarData('Sen', '1,3', 1.3, Color(0xFFDFC7AE)),
      _BarData('Sel', '1,1', 1.1, Color(0xFFE3CEB7)),
      _BarData('Rab', '1,6', 1.6, Color(0xFFE5D2BC)),
      _BarData('Kam', '1,4', 1.4, Color(0xFFE2CDB5)),
      _BarData('Jum', '1,9', 1.9, Color(0xFF9F7152)),
      _BarData('Sab', '2,0', 2.0, Color(0xFF75422B)),
    ];

    final topMenus = const [
      _TopMenuData('01', 'Kopi Susu Galeria', '98 cup/porsi'),
      _TopMenuData('02', 'Cappuccino', '76 cup/porsi'),
      _TopMenuData('03', 'Butter Croissant', '54 cup/porsi'),
    ];

    final kpiTotalPenjualan = const KpiCard(
      label: 'TOTAL PENJUALAN',
      value: 'Rp 10.200.000',
      caption: '14–20 Des 2025',
    );
    final kpiTotalTransaksi = const KpiCard(
      label: 'TOTAL TRANSAKSI',
      value: '340',
      caption: 'Transaksi lunas',
    );
    final kpiRataRata = const KpiCard(
      label: 'RATA-RATA PESANAN',
      value: 'Rp 30.000',
      caption: 'Per transaksi',
    );

    final trendCard = SurfaceCard(
      padding: EdgeInsets.all(isMobile ? 18 : 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tren penjualan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: GaleriaColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Pendapatan per hari',
                      style: TextStyle(
                        fontSize: 12,
                        color: GaleriaColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const SmallPill(label: '14–20 Des 2025'),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 170,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: salesTrend.map((d) {
                final barHeight = (d.value / 2.0) * 116;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          d.labelValue,
                          style: const TextStyle(
                            fontSize: 11,
                            color: GaleriaColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: barHeight,
                          decoration: BoxDecoration(
                            color: d.color,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          d.day,
                          style: const TextStyle(
                            fontSize: 11,
                            color: GaleriaColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );

    final topMenusCard = SurfaceCard(
      padding: EdgeInsets.all(isMobile ? 18 : 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Menu terlaris',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: GaleriaColors.textPrimary,
            ),
          ),
          const SizedBox(height: 3),
          const Text(
            'Periode 14–20 Des 2025',
            style: TextStyle(
              fontSize: 12,
              color: GaleriaColors.textMuted,
            ),
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: GaleriaColors.border),
          ...List.generate(topMenus.length, (i) {
            final menu = topMenus[i];
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: GaleriaColors.pillBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          menu.rank,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: GaleriaColors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          menu.name,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: GaleriaColors.textPrimary,
                          ),
                        ),
                      ),
                      Text(
                        menu.qty,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: GaleriaColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                if (i != topMenus.length - 1)
                  const Divider(height: 1, color: GaleriaColors.border),
              ],
            );
          }),
        ],
      ),
    );

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 36,
        vertical: isMobile ? 20 : 30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(
            breadcrumb: 'ADMIN  /  ANALITIK',
            title: 'Laporan penjualan',
            subtitle:
                'Pantau pendapatan dan performa menu untuk periode 14–20 Des 2025.',
          ),
          const SizedBox(height: 20),

          // KPI Cards
          if (isMobile) ...[
            kpiTotalPenjualan,
            const SizedBox(height: 12),
            kpiTotalTransaksi,
            const SizedBox(height: 12),
            kpiRataRata,
          ] else
            Row(
              children: [
                Expanded(child: kpiTotalPenjualan),
                const SizedBox(width: 16),
                Expanded(child: kpiTotalTransaksi),
                const SizedBox(width: 16),
                Expanded(child: kpiRataRata),
              ],
            ),
          const SizedBox(height: 16),

          // Tren Penjualan & Menu Terlaris
          if (isMobile) ...[
            trendCard,
            const SizedBox(height: 16),
            topMenusCard,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 7, child: trendCard),
                const SizedBox(width: 16),
                Expanded(flex: 3, child: topMenusCard),
              ],
            ),
          const SizedBox(height: 16),

          // Metode Pembayaran
          SurfaceCard(
            padding: EdgeInsets.all(isMobile ? 18 : 22),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Metode pembayaran',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: GaleriaColors.textPrimary,
                  ),
                ),
                SizedBox(height: 14),
                _PaymentRow(label: 'QRIS · 60%', amount: 'Rp 6.120.000'),
                Divider(height: 24, color: GaleriaColors.border),
                _PaymentRow(label: 'Tunai · 40%', amount: 'Rp 4.080.000'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BarData {
  final String day;
  final String labelValue;
  final double value;
  final Color color;

  const _BarData(this.day, this.labelValue, this.value, this.color);
}

class _TopMenuData {
  final String rank;
  final String name;
  final String qty;

  const _TopMenuData(this.rank, this.name, this.qty);
}

class _PaymentRow extends StatelessWidget {
  final String label;
  final String amount;

  const _PaymentRow({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13.5,
            color: GaleriaColors.textPrimary,
          ),
        ),
        const Spacer(),
        Text(
          amount,
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: GaleriaColors.textPrimary,
          ),
        ),
      ],
    );
  }
}