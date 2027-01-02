import 'package:flutter/material.dart';
import '../theme/galeria_colors.dart';

class PageHeader extends StatelessWidget {
  final String breadcrumb;
  final String title;
  final String subtitle;
  final String? buttonLabel;
  final VoidCallback? onButtonPressed;

  const PageHeader({
    super.key,
    required this.breadcrumb,
    required this.title,
    required this.subtitle,
    this.buttonLabel,
    this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          breadcrumb,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
            color: GaleriaColors.accentBrown,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: TextStyle(
            fontSize: isMobile ? 26 : 34,
            fontWeight: FontWeight.w800,
            color: GaleriaColors.textPrimary,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 13.5,
            color: GaleriaColors.textMuted,
          ),
        ),
      ],
    );

    final actionButton = buttonLabel == null
        ? null
        : ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: GaleriaColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
            onPressed: onButtonPressed,
            child: Text(
              buttonLabel!,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleBlock,
          if (actionButton != null) ...[
            const SizedBox(height: 14),
            actionButton,
          ],
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: titleBlock),
        if (actionButton != null) ...[
          const SizedBox(width: 16),
          actionButton,
        ],
      ],
    );
  }
}

class SmallPill extends StatelessWidget {
  final String label;

  const SmallPill({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: GaleriaColors.pillBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: GaleriaColors.textPrimary,
        ),
      ),
    );
  }
}

class SurfaceCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const SurfaceCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: GaleriaColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: GaleriaColors.border),
      ),
      child: child,
    );
  }
}

class KpiCard extends StatelessWidget {
  final String label;
  final String value;
  final String caption;

  const KpiCard({
    super.key,
    required this.label,
    required this.value,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
              color: GaleriaColors.accentBrown,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: GaleriaColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            caption,
            style: const TextStyle(
              fontSize: 12,
              color: GaleriaColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String label;

  const StatusBadge({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    final isAktif = label == 'Aktif';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: isAktif ? GaleriaColors.statusBg : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: isAktif ? GaleriaColors.statusText : Colors.grey.shade700,
        ),
      ),
    );
  }
}

class ActionLinks extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ActionLinks({super.key, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: onEdit,
          child: const Text(
            'Edit',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: GaleriaColors.accentBrown,
            ),
          ),
        ),
        const SizedBox(width: 16),
        InkWell(
          onTap: onDelete,
          child: const Text(
            'Hapus',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: GaleriaColors.accentBrown,
            ),
          ),
        ),
      ],
    );
  }
}

class TableRowData {
  final List<Widget> cells;

  const TableRowData({required this.cells});
}

class DataTableCard extends StatelessWidget {
  final List<String> columns;
  final List<int> flexes;
  final List<TableRowData> rows;
  final String footerText;

  const DataTableCard({
    super.key,
    required this.columns,
    required this.flexes,
    required this.rows,
    required this.footerText,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: GaleriaColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: GaleriaColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final tableWidth =
                    constraints.maxWidth < 620 ? 620.0 : constraints.maxWidth;
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: tableWidth,
                    child: Column(
                      children: [
                        Container(
                          color: GaleriaColors.tableHeader,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                          child: Row(
                            children: List.generate(columns.length, (i) {
                              return Expanded(
                                flex: flexes[i],
                                child: Text(
                                  columns[i],
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: GaleriaColors.textMuted,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                        ...List.generate(rows.length, (rowIndex) {
                          final row = rows[rowIndex];
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 16,
                            ),
                            decoration: const BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: GaleriaColors.border,
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Row(
                              children:
                                  List.generate(row.cells.length, (colIndex) {
                                return Expanded(
                                  flex: flexes[colIndex],
                                  child: row.cells[colIndex],
                                );
                              }),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                );
              },
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              decoration: const BoxDecoration(
                color: Color(0xFFFCF9F5),
                border: Border(
                  top: BorderSide(color: GaleriaColors.border, width: 1),
                ),
              ),
              child: Text(
                footerText,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: GaleriaColors.textMuted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}