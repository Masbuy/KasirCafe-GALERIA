import '../../../core/utils/currency_formatter.dart';
import '../models/invoice_model.dart';

abstract final class ReceiptFormatter {
  static String formatInvoicePelanggan(InvoiceData data) {
    final b = StringBuffer();
    b.writeln('GALERIA COFFEE SHOP');
    b.writeln('INVOICE PENJUALAN');
    b.writeln('--------------------------------');
    b.writeln('No. invoice : ${data.nomorTransaksi}');
    b.writeln('Layanan     : ${data.jenisLayanan}');
    b.writeln('Kasir       : ${data.namaKasir}');
    b.writeln('--------------------------------');
    for (final it in data.items) {
      b.writeln('${it.jumlah}x ${it.namaProduk}');
      b.writeln('    ${CurrencyFormatter.rupiah(it.subtotal)}');
    }
    b.writeln('--------------------------------');
    b.writeln('Metode      : ${data.metodePembayaran}');
    b.writeln('Total bayar : ${CurrencyFormatter.rupiah(data.totalDibayar)}');
    b.writeln('Terima kasih sudah mampir!');
    return b.toString();
  }

  static String formatTiketBarista(InvoiceData data, int jumlahItem) {
    final b = StringBuffer();
    b.writeln('GALERIA - TIKET BARISTA');
    b.writeln('--------------------------------');
    b.writeln('No. pesanan : ${data.nomorTransaksi}');
    b.writeln('Layanan     : ${data.jenisLayanan}');
    b.writeln('--------------------------------');
    for (final it in data.items) {
      b.writeln('${it.jumlah}x ${it.namaProduk}');
    }
    b.writeln('--------------------------------');
    b.writeln('Jumlah item : $jumlahItem');
    b.writeln('Siapkan sesuai jumlah tiap baris.');
    return b.toString();
  }
}
