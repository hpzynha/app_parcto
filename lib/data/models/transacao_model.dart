class TransacaoModel {
  final String id;
  final String descricao;
  final double valor;
  final String tipo; // debito | credito_avista | credito_parcelado | entrada
  final int totalParcelas;
  final int parcelaAtual;
  final DateTime dataTransacao;
  final String? categoriaNome;
  final String? cartaoNome;

  const TransacaoModel({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.totalParcelas,
    required this.parcelaAtual,
    required this.dataTransacao,
    this.categoriaNome,
    this.cartaoNome,
  });

  factory TransacaoModel.fromJson(Map<String, dynamic> json) => TransacaoModel(
    id: json['id'],
    descricao: json['descricao'],
    valor: (json['valor'] as num).toDouble(),
    tipo: json['tipo'],
    totalParcelas: json['total_parcelas'] ?? 1,
    parcelaAtual: json['parcela_atual'] ?? 1,
    dataTransacao: DateTime.parse(json['data_transacao']),
    categoriaNome: json['categorias']?['nome'],
    cartaoNome: json['cartoes']?['nome'],
  );

  bool get isParcelado => totalParcelas > 1;
  bool get isEntrada   => tipo == 'entrada';
  bool get isCC        => tipo == 'credito_avista' || tipo == 'credito_parcelado';
}
