import '../models/invoice_model.dart';

abstract final class InvoiceLogic {
  static int hitungJumlahItem(List<InvoiceItemData> items) =>
      items.fold(0, (sum, item) => sum + item.jumlah);
}
