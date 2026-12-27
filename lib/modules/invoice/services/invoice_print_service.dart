import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../models/invoice_model.dart';
import 'receipt_formatter.dart';

class InvoicePrintService {
  Future<Uint8List> buildInvoicePdf(InvoiceData data) =>
      _buildMonospacePdf(ReceiptFormatter.formatInvoicePelanggan(data));

  Future<Uint8List> buildTiketBaristaPdf(InvoiceData data, int jumlahItem) =>
      _buildMonospacePdf(ReceiptFormatter.formatTiketBarista(data, jumlahItem));

  Future<void> printInvoicePelanggan(InvoiceData data) async {
    final bytes = await buildInvoicePdf(data);
    await Printing.layoutPdf(
      name: 'Invoice ${data.nomorTransaksi}',
      onLayout: (_) async => bytes,
    );
  }

  Future<void> printTiketBarista(InvoiceData data, int jumlahItem) async {
    final bytes = await buildTiketBaristaPdf(data, jumlahItem);
    await Printing.layoutPdf(
      name: 'Tiket Barista ${data.nomorTransaksi}',
      onLayout: (_) async => bytes,
    );
  }

  Future<void> shareInvoicePdf(InvoiceData data) async {
    final bytes = await buildInvoicePdf(data);
    final safeCode = _sanitizeFilename(data.nomorTransaksi);
    await Printing.sharePdf(bytes: bytes, filename: 'invoice-$safeCode.pdf');
  }

  Future<void> shareTiketBaristaPdf(InvoiceData data, int jumlahItem) async {
    final bytes = await buildTiketBaristaPdf(data, jumlahItem);
    final safeCode = _sanitizeFilename(data.nomorTransaksi);
    await Printing.sharePdf(
      bytes: bytes,
      filename: 'tiket-barista-$safeCode.pdf',
    );
  }

  String _sanitizeFilename(String input) =>
      input.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '-');

  Future<pw.Font> _resolveMonospaceFont() async {
    try {
      return await PdfGoogleFonts.robotoMonoRegular();
    } catch (_) {
      return pw.Font.courier();
    }
  }

  Future<Uint8List> _buildMonospacePdf(String content) async {
    final font = await _resolveMonospaceFont();
    final doc = pw.Document();

    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll80,
        build: (_) => pw.Padding(
          padding: const pw.EdgeInsets.all(12),
          child: pw.Text(
            content,
            style: pw.TextStyle(font: font, fontSize: 10, lineSpacing: 1.4),
          ),
        ),
      ),
    );

    return doc.save();
  }
}
