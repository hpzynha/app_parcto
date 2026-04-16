class SaldoModel {
  final double saldoBruto;
  final double parcelasCC;
  final double fixosMes;
  final double variaveisDebito;
  final double saldoLivre;
  final double percentualComprometido;
  final ProximaFaturaModel? proximaFatura;

  const SaldoModel({
    required this.saldoBruto,
    required this.parcelasCC,
    required this.fixosMes,
    required this.variaveisDebito,
    required this.saldoLivre,
    required this.percentualComprometido,
    this.proximaFatura,
  });

  factory SaldoModel.fromJson(Map<String, dynamic> json) => SaldoModel(
    saldoBruto: (json['saldo_bruto'] as num).toDouble(),
    parcelasCC: (json['comprometido']['parcelas_cc'] as num).toDouble(),
    fixosMes: (json['comprometido']['fixos_mes'] as num).toDouble(),
    variaveisDebito: (json['comprometido']['variaveis_debito'] as num).toDouble(),
    saldoLivre: (json['saldo_livre'] as num).toDouble(),
    percentualComprometido: (json['percentual_comprometido'] as num).toDouble(),
    proximaFatura: json['proxima_fatura'] != null
        ? ProximaFaturaModel.fromJson(json['proxima_fatura'])
        : null,
  );
}

class ProximaFaturaModel {
  final String cartaoId;
  final String cartaoNome;
  final double valorProjetado;
  final DateTime dataVencimento;
  final int diasParaVencer;

  const ProximaFaturaModel({
    required this.cartaoId,
    required this.cartaoNome,
    required this.valorProjetado,
    required this.dataVencimento,
    required this.diasParaVencer,
  });

  factory ProximaFaturaModel.fromJson(Map<String, dynamic> json) => ProximaFaturaModel(
    cartaoId: json['cartao_id'],
    cartaoNome: json['cartao_nome'],
    valorProjetado: (json['valor_projetado'] as num).toDouble(),
    dataVencimento: DateTime.parse(json['data_vencimento']),
    diasParaVencer: json['dias_para_vencer'],
  );
}
