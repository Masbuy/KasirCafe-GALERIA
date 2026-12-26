import 'package:flutter/foundation.dart';

import '../models/invoice_model.dart';
import '../services/invoice_logic.dart';

class InvoiceController extends ChangeNotifier {
  final InvoiceData data;

  InvoiceController(this.data);

  int get totalJumlahItem => InvoiceLogic.hitungJumlahItem(data.items);
}
