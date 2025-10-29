import 'package:intl/intl.dart';

class CurrencyHelper {
  static String formatRupiah(num amount) {
    final NumberFormat formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp. ',
      decimalDigits: 0,
    );
    
    return formatter.format(amount);
  }
}