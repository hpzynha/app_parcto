import 'package:intl/intl.dart';

class Formatters {
  static final _brl        = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
  static final _brlCompact = NumberFormat.compactCurrency(locale: 'pt_BR', symbol: 'R\$', decimalDigits: 1);
  static final _dataBR     = DateFormat('EEEE, d MMM', 'pt_BR');
  static final _mesBR      = DateFormat('MMMM yyyy', 'pt_BR');
  static final _mesAbrev   = DateFormat('MMM', 'pt_BR');

  static String brl(double valor)         => _brl.format(valor);
  static String brlCompact(double valor)  => _brlCompact.format(valor);
  static String dataBR(DateTime data)     => _dataBR.format(data);
  static String mesBR(DateTime data)      => _mesBR.format(data);
  static String mesAbrev(DateTime data)   => _mesAbrev.format(data).replaceAll('.', '');
}
