
import 'movimentacao.dart';

// Formata os valores no padrão brasileiro.
String formatarMoeda(double valor) {
  String valorFormatado = valor.abs().toStringAsFixed(2);

  List<String> partes = valorFormatado.split('.');

  String inteiro = partes[0];
  String decimal = partes[1];

  String resultado = '';

  for (int i = 0; i < inteiro.length; i++) {
    resultado += inteiro[i];

    int caracteresRestantes = inteiro.length - i - 1;

    if (caracteresRestantes > 0 && caracteresRestantes % 3 == 0) {
      resultado += '.';
    }
  }

  String sinal = valor < 0 ? '-' : '';

  return '${sinal}R\$ $resultado,$decimal';
}

class GerenciadorFinanceiro {
  final List<Movimentacao> movimentacoes = [];

  int proximoId = 1;

  // Cadastra uma nova receita ou despesa.
  void cadastrarMovimentacao({
    required String descricao,
    required double valor,
    required String tipo,
    required String categoria,
  }) {
    if (descricao.trim().isEmpty || categoria.trim().isEmpty) {
      throw Exception('Descrição e categoria são obrigatórias.');
    }

    if (!valor.isFinite || valor <= 0) {
      throw Exception('O valor deve ser positivo e finito.');
    }

    if (tipo != 'Receita' && tipo != 'Despesa') {
      throw Exception('Tipo de movimentação inválido.');
    }

    final movimentacao = Movimentacao(
      id: proximoId,
      descricao: descricao.trim(),
      valor: valor,
      tipo: tipo,
      categoria: categoria.trim(),
    );

    movimentacoes.add(movimentacao);
    proximoId++;

    print('\nMovimentação cadastrada com sucesso!');
  }

  // Lista todas as movimentações cadastradas.
  void listarMovimentacoes() {
    if (movimentacoes.isEmpty) {
      print('\nNenhuma movimentação cadastrada.');
      return;
    }

    print('\n========== MOVIMENTAÇÕES ==========');

    for (var movimentacao in movimentacoes) {
      print('''
ID: ${movimentacao.id}
Descrição: ${movimentacao.descricao}
Valor: ${formatarMoeda(movimentacao.valor)}
Tipo: ${movimentacao.tipo}
Categoria: ${movimentacao.categoria}
------------------------------------
''');
    }
  }

  // Filtra as movimentações por tipo.
  void filtrarPorTipo(String tipo) {
    final resultado = movimentacoes
        .where(
          (movimentacao) =>
              movimentacao.tipo.toLowerCase() == tipo.toLowerCase(),
        )
        .toList();

    if (resultado.isEmpty) {
      print('\nNenhuma movimentação encontrada para esse tipo.');
      return;
    }

    print('\n========== FILTRO POR TIPO ==========');

    for (var movimentacao in resultado) {
      print(
        'ID: ${movimentacao.id} | '
        '${movimentacao.descricao} | '
        '${formatarMoeda(movimentacao.valor)}',
      );
    }
  }

  // Filtra as movimentações por categoria.
  void filtrarPorCategoria(String categoria) {
    final resultado = movimentacoes
        .where(
          (movimentacao) =>
              movimentacao.categoria.toLowerCase() == categoria.toLowerCase(),
        )
        .toList();

    if (resultado.isEmpty) {
      print('\nNenhuma movimentação encontrada nessa categoria.');
      return;
    }

    print('\n========== FILTRO POR CATEGORIA ==========');

    for (var movimentacao in resultado) {
      print(
        'ID: ${movimentacao.id} | '
        '${movimentacao.descricao} | '
        'Tipo: ${movimentacao.tipo} | '
        '${formatarMoeda(movimentacao.valor)}',
      );
    }
  }

  // Remove uma movimentação pelo ID.
  void removerMovimentacao(int id) {
    final indice = movimentacoes.indexWhere(
      (movimentacao) => movimentacao.id == id,
    );

    if (indice == -1) {
      print('\nMovimentação não encontrada!');
      return;
    }

    movimentacoes.removeAt(indice);

    print('\nMovimentação removida com sucesso!');
  }

  // Calcula e apresenta o resumo financeiro.
  Future<void> resumoFinanceiro() async {
    print('\nCarregando resumo financeiro...');

    await Future.delayed(Duration(seconds: 2));

    double totalReceitas = 0;
    double totalDespesas = 0;

    Map<String, double> gastosPorCategoria = {};

    for (var movimentacao in movimentacoes) {
      if (movimentacao.tipo == 'Receita') {
        totalReceitas += movimentacao.valor;
      } else if (movimentacao.tipo == 'Despesa') {
        totalDespesas += movimentacao.valor;

        gastosPorCategoria[movimentacao.categoria] =
            (gastosPorCategoria[movimentacao.categoria] ?? 0) +
            movimentacao.valor;
      }
    }

    double saldo = totalReceitas - totalDespesas;

    print('\n========== RESUMO FINANCEIRO ==========');

    print('Total de receitas: ${formatarMoeda(totalReceitas)}');
    print('Total de despesas: ${formatarMoeda(totalDespesas)}');
    print('Saldo disponível: ${formatarMoeda(saldo)}');

    print('\nGASTOS POR CATEGORIA:');

    if (gastosPorCategoria.isEmpty) {
      print('Nenhuma despesa cadastrada.');
    } else {
      gastosPorCategoria.forEach((categoria, valor) {
        print('$categoria: ${formatarMoeda(valor)}');
      });
    }

    print('=======================================');
  }
}
