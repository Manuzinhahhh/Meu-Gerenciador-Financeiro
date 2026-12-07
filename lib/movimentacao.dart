
class Movimentacao {
  // Identificador único da movimentação.
  final int id;

  // Descrição da movimentação.
  final String descricao;

  // Valor financeiro da movimentação.
  final double valor;

  // Tipo da movimentação: Receita ou Despesa.
  final String tipo;

  // Categoria da movimentação.
  final String categoria;

  // Construtor da classe.
  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
  });
}

