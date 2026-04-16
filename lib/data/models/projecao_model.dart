class ProjecaoMesModel {
  final String mes;
  final String mesLabel;
  final double saldoInicial;
  final double entradas;
  final double faturaCC;
  final double fixos;
  final double estimativaVariavel;
  final double saldoFim;
  final String status; // ok | atencao | critico
  final List<ParcelaDetalheModel> parcelasDetalhes;

  const ProjecaoMesModel({
    required this.mes,
    required this.mesLabel,
    required this.saldoInicial,
    required this.entradas,
    required this.faturaCC,
    required this.fixos,
    required this.estimativaVariavel,
    required this.saldoFim,
    required this.status,
    required this.parcelasDetalhes,
  });

  factory ProjecaoMesModel.fromJson(Map<String, dynamic> json) => ProjecaoMesModel(
    mes: json['mes'],
    mesLabel: json['mes_label'],
    saldoInicial: (json['saldo_inicial'] as num).toDouble(),
    entradas: (json['entradas'] as num).toDouble(),
    faturaCC: (json['fatura_cc'] as num).toDouble(),
    fixos: (json['fixos'] as num).toDouble(),
    estimativaVariavel: (json['estimativa_variavel'] as num).toDouble(),
    saldoFim: (json['saldo_fim'] as num).toDouble(),
    status: json['status'],
    parcelasDetalhes: (json['parcelas_detalhes'] as List? ?? [])
        .map((p) => ParcelaDetalheModel.fromJson(p))
        .toList(),
  );
}

class ParcelaDetalheModel {
  final String descricao;
  final double valor;
  final String cartao;
  final String categoria;

  const ParcelaDetalheModel({
    required this.descricao,
    required this.valor,
    required this.cartao,
    required this.categoria,
  });

  factory ParcelaDetalheModel.fromJson(Map<String, dynamic> json) => ParcelaDetalheModel(
    descricao: json['descricao'],
    valor: (json['valor'] as num).toDouble(),
    cartao: json['cartao'] ?? '',
    categoria: json['categoria'] ?? '',
  );
}
