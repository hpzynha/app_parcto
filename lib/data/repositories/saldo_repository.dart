import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/services/supabase_service.dart';
import '../models/saldo_model.dart';

class SaldoRepository {
  Future<SaldoModel> calcularSaldo() async {
    final headers = await SupabaseService.authHeaders;
    final res = await http.get(
      Uri.parse('${SupabaseService.edgeFunctionBase}/calcular-saldo'),
      headers: headers,
    );
    if (res.statusCode != 200) throw Exception('Erro ao calcular saldo');
    return SaldoModel.fromJson(jsonDecode(res.body));
  }
}
