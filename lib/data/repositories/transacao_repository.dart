import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/services/supabase_service.dart';
import '../models/transacao_model.dart';

class TransacaoRepository {
  final _db = SupabaseService.client;

  Future<Map<String, dynamic>> registrarTransacao(Map<String, dynamic> body) async {
    final headers = await SupabaseService.authHeaders;
    final res = await http.post(
      Uri.parse('${SupabaseService.edgeFunctionBase}/registrar-transacao'),
      headers: headers,
      body: jsonEncode(body),
    );
    if (res.statusCode != 200) throw Exception('Erro ao registrar transação');
    return jsonDecode(res.body);
  }

  Future<List<TransacaoModel>> listarTransacoes({int limite = 20}) async {
    final data = await _db
        .from('transacoes')
        .select('*, categorias(nome), cartoes(nome)')
        .order('data_transacao', ascending: false)
        .limit(limite);
    return (data as List).map((e) => TransacaoModel.fromJson(e)).toList();
  }

  Future<List<Map<String, dynamic>>> listarCartoes() async {
    final data = await _db
        .from('cartoes')
        .select('id, nome, bandeira')
        .order('created_at');
    return List<Map<String, dynamic>>.from(data);
  }

  Future<List<Map<String, dynamic>>> listarCategorias() async {
    final data = await _db
        .from('categorias')
        .select('id, nome, icone, cor')
        .order('nome');
    return List<Map<String, dynamic>>.from(data);
  }
}
