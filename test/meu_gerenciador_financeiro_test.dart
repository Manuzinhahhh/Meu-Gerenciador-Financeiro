
import 'package:test/test.dart';
import 'package:meu_gerenciador_financeiro/gerenciador_financeiro.dart';

void main() {
  late GerenciadorFinanceiro gerenciador;

  setUp(() {
    gerenciador = GerenciadorFinanceiro();
  });

  group('Testes do Gerenciador Financeiro', () {

    test('Deve cadastrar uma receita', () {
      gerenciador.cadastrarMovimentacao(
        descricao: 'Salário',
        valor: 2500,
        tipo: 'Receita',
        categoria: 'Trabalho',
      );

      expect(gerenciador.movimentacoes.length, 1);
      expect(gerenciador.movimentacoes.first.descricao, 'Salário');
    });

    test('Deve cadastrar uma despesa', () {
      gerenciador.cadastrarMovimentacao(
        descricao: 'Mercado',
        valor: 300,
        tipo: 'Despesa',
        categoria: 'Alimentação',
      );

      expect(gerenciador.movimentacoes.length, 1);
      expect(gerenciador.movimentacoes.first.valor, 300);
    });

    test('Não deve aceitar valores negativos', () {
      expect(
        () => gerenciador.cadastrarMovimentacao(
          descricao: 'Compra',
          valor: -100,
          tipo: 'Despesa',
          categoria: 'Compras',
        ),
        throwsException,
      );
    });

    test('Não deve aceitar descrição vazia', () {
      expect(
        () => gerenciador.cadastrarMovimentacao(
          descricao: '',
          valor: 100,
          tipo: 'Despesa',
          categoria: 'Compras',
        ),
        throwsException,
      );
    });

    test('Deve remover uma movimentação', () {
      gerenciador.cadastrarMovimentacao(
        descricao: 'Salário',
        valor: 2500,
        tipo: 'Receita',
        categoria: 'Trabalho',
      );

      gerenciador.removerMovimentacao(1);

      expect(gerenciador.movimentacoes.isEmpty, true);
    });

    test('Não deve aceitar tipo inválido', () {
      expect(
        () => gerenciador.cadastrarMovimentacao(
          descricao: 'Teste',
          valor: 100,
          tipo: 'Outro',
          categoria: 'Teste',
        ),
        throwsException,
      );
    });

    test('Deve executar o resumo financeiro', () async {
      gerenciador.cadastrarMovimentacao(
        descricao: 'Salário',
        valor: 2500,
        tipo: 'Receita',
        categoria: 'Trabalho',
      );

      await expectLater(
        gerenciador.resumoFinanceiro(),
        completes,
      );
    });

  });
}
