abstract final class CurrencyFormatter {
  static String rupiah(int amount) {
    final digits = amount.toString();
    final burffer = StringBuffer('Rp ');
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        burffer.write('.');
      }
      burffer.write(digits[i]);
    }
    return burffer.toString();
  }
}
