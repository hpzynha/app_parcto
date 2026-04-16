import 'package:flutter/material.dart';
import '../data/models/transacao_model.dart';
import '../data/repositories/transacao_repository.dart';

class TransacaoProvider extends ChangeNotifier {
  final _repo = TransacaoRepository();

  List<TransacaoModel>? transacoes;
  bool loading = false;
  String? erro;

  Future<void> fetchTransacoes() async {
    loading = true;
    erro = null;
    notifyListeners();
    try {
      transacoes = await _repo.listarTransacoes();
    } catch (e) {
      erro = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> registrar(Map<String, dynamic> body) async {
    final result = await _repo.registrarTransacao(body);
    await fetchTransacoes();
    return result;
  }

  void invalidar() {
    transacoes = null;
    notifyListeners();
  }
}
