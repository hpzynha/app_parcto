class RecorrenteModel {
  final String id;
  final String descricao;
  final double valor;
  final String tipo; // fixo | entrada
  final int diaVencimento;
  final String? contaId;
  final DateTime? dataFim;
  final bool ativo;

  const RecorrenteModel({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.diaVencimento,
    this.contaId,
    this.dataFim,
    required this.ativo,
  });

  factory RecorrenteModel.fromJson(Map<String, dynamic> json) => RecorrenteModel(
    id: json['id'],
    descricao: json['descricao'],
    valor: (json['valor'] as num).toDouble(),
    tipo: json['tipo'],
    diaVencimento: json['dia_vencimento'],
    contaId: json['conta_id'],
    dataFim: json['data_fim'] != null ? DateTime.parse(json['data_fim']) : null,
    ativo: json['ativo'] ?? true,
  );
}
