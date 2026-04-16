class CartaoModel {
  final String id;
  final String nome;
  final String? bandeira;
  final double limiteTotal;
  final int diaFechamento;
  final int diaVencimento;

  const CartaoModel({
    required this.id,
    required this.nome,
    this.bandeira,
    required this.limiteTotal,
    required this.diaFechamento,
    required this.diaVencimento,
  });

  factory CartaoModel.fromJson(Map<String, dynamic> json) => CartaoModel(
    id: json['id'],
    nome: json['nome'],
    bandeira: json['bandeira'],
    limiteTotal: (json['limite_total'] as num).toDouble(),
    diaFechamento: json['dia_fechamento'],
    diaVencimento: json['dia_vencimento'],
  );
}
