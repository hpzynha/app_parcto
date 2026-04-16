import 'package:flutter/material.dart';
import '../data/models/projecao_model.dart';
import '../data/repositories/projecao_repository.dart';

class ProjecaoProvider extends ChangeNotifier {
  final _repo = ProjecaoRepository();

  List<ProjecaoMesModel>? projecao;
  bool loading = false;
  String? erro;

  Future<void> fetchProjecao() async {
    loading = true;
    erro = null;
    notifyListeners();
    try {
      projecao = await _repo.projetarMeses();
    } catch (e) {
      erro = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void invalidar() {
    projecao = null;
    notifyListeners();
  }
}
