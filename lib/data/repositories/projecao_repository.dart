import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/services/supabase_service.dart';
import '../models/projecao_model.dart';

class ProjecaoRepository {
  Future<List<ProjecaoMesModel>> projetarMeses({int meses = 6}) async {
    final headers = await SupabaseService.authHeaders;
    final res = await http.get(
      Uri.parse('${SupabaseService.edgeFunctionBase}/projetar-meses?meses=$meses'),
      headers: headers,
    );
    if (res.statusCode != 200) throw Exception('Erro ao projetar meses');
    final json = jsonDecode(res.body);
    return (json['projecao'] as List)
        .map((e) => ProjecaoMesModel.fromJson(e))
        .toList();
  }

  Future<Map<String, dynamic>> simularCompra(Map<String, dynamic> body) async {
    final headers = await SupabaseService.authHeaders;
    final res = await http.post(
      Uri.parse('${SupabaseService.edgeFunctionBase}/simular-compra'),
      headers: headers,
      body: jsonEncode(body),
    );
    if (res.statusCode != 200) throw Exception('Erro na simulação');
    return jsonDecode(res.body);
  }
}
