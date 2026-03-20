class Acao {
  final String nome;
  final DateTime dataDeCompra;
  final String ano;
  final String mes;
  final String tipo;
  int cotas;
  final double valorPorCota;
  double valorTotal;

  Acao({
    required this.valorTotal,
    required this.nome,
    required this.dataDeCompra,
    required this.ano,
    required this.mes,
    required this.tipo,
    required this.cotas,
    required this.valorPorCota,
  });
}
