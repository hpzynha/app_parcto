import 'package:flutter/material.dart';
import '../data/models/saldo_model.dart';
import '../data/repositories/saldo_repository.dart';

class SaldoProvider extends ChangeNotifier {
  final _repo = SaldoRepository();

  SaldoModel? saldo;
  bool loading = false;
  String? erro;

  Future<void> fetchSaldo() async {
    loading = true;
    erro = null;
    notifyListeners();
    try {
      saldo = await _repo.calcularSaldo();
    } catch (e) {
      erro = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void invalidar() {
    saldo = null;
    notifyListeners();
  }
}
