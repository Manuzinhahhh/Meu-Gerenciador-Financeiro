
import 'package:test/test.dart';
import 'package:meu_gerenciador_financeiro/gerenciador_financeiro.dart';

void main() {
  // Declara o gerenciador que será utilizado nos testes.
  late GerenciadorFinanceiro gerenciador;

  // Cria um novo gerenciador antes de cada teste.
  setUp(() {
    gerenciador = GerenciadorFinanceiro();
  });

  // Agrupa todos os testes do sistema financeiro.
  group('Testes do Gerenciador Financeiro', () {

    // Verifica se uma receita pode ser cadastrada.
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

    // Verifica se uma despesa pode ser cadastrada.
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

    // Verifica se o sistema rejeita valores negativos.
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

    // Verifica se o sistema rejeita descrições vazias.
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

    // Verifica se uma movimentação pode ser removida.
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

    // Verifica se o sistema rejeita tipos inválidos.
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

    // Verifica se o resumo financeiro é executado corretamente.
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
