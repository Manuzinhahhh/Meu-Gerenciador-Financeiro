
import 'dart:io';
import 'dart:convert';

import 'package:meu_gerenciador_financeiro/gerenciador_financeiro.dart';

// Função principal do programa.
// O async permite utilizar operações assíncronas com await.
void main() async {
  // Configura a saída do terminal para aceitar caracteres especiais em UTF-8.
  stdout.encoding = utf8;

  // Cria uma instância do gerenciador financeiro.
  final gerenciador = GerenciadorFinanceiro();

  // Variável responsável por armazenar a opção escolhida pelo usuário.
  int opcao = 0;

  // Apresenta a mensagem inicial do sistema.
  print('''
=============================================
        MEU GERENCIAMENTO FINANCEIRO

    Bem-vindo ao seu controle financeiro!
=============================================
''');

  // Mantém o menu em execução até o usuário escolher a opção 7.
  while (opcao != 7) {
    // Exibe as opções disponíveis no menu principal.
    print('''
============== MENU PRINCIPAL ==============

1 - Cadastrar movimentação
2 - Listar movimentações
3 - Filtrar movimentações
4 - Remover movimentação
5 - Consultar resumo financeiro
6 - Sobre o sistema
7 - Sair

============================================
''');

    // Solicita ao usuário uma opção do menu.
    stdout.write('Escolha uma opção: ');

    // O try permite tratar possíveis erros durante a execução.
    try {
      // Lê a opção digitada e converte o texto para número inteiro.
      opcao = int.parse(stdin.readLineSync() ?? '');

      // Verifica qual opção foi escolhida pelo usuário.
      switch (opcao) {

        // OPÇÃO 1: CADASTRAR MOVIMENTAÇÃO.
        case 1:
          print('\n========== NOVA MOVIMENTAÇÃO ==========');

          // Solicita a descrição da movimentação.
          stdout.write('Digite a descrição: ');
          String descricao =
              stdin.readLineSync(encoding: utf8) ?? '';

          // Solicita o valor e permite utilizar vírgula ou ponto decimal.
          stdout.write('Digite o valor: ');
          double valor = double.parse(
            (stdin.readLineSync(encoding: utf8) ?? '')
                .replaceAll(',', '.'),
          );

          // Apresenta as opções de tipo de movimentação.
          print('\n1 - Receita');
          print('2 - Despesa');

          stdout.write('Escolha o tipo: ');
          int tipoOpcao = int.parse(
            stdin.readLineSync() ?? '',
          );

          // Variável que armazenará o tipo escolhido.
          String tipo;

          // Verifica se o usuário escolheu receita ou despesa.
          if (tipoOpcao == 1) {
            tipo = 'Receita';
          } else if (tipoOpcao == 2) {
            tipo = 'Despesa';
          } else {
            // Encerra esta operação caso o tipo seja inválido.
            print('Tipo inválido!');
            break;
          }

          // Solicita a categoria da movimentação.
          stdout.write('Digite a categoria: ');
          String categoria =
              stdin.readLineSync(encoding: utf8) ?? '';

          // Envia os dados para o método responsável pelo cadastro.
          gerenciador.cadastrarMovimentacao(
            descricao: descricao,
            valor: valor,
            tipo: tipo,
            categoria: categoria,
          );

          break;

        // OPÇÃO 2: LISTAR MOVIMENTAÇÕES.
        case 2:
          // Chama o método que apresenta todas as movimentações cadastradas.
          gerenciador.listarMovimentacoes();
          break;

        // OPÇÃO 3: FILTRAR MOVIMENTAÇÕES.
        case 3:
          print('\n========== FILTRAR MOVIMENTAÇÕES ==========');

          // Apresenta as opções de filtro.
          print('1 - Filtrar por tipo');
          print('2 - Filtrar por categoria');

          stdout.write('\nEscolha uma opção: ');
          int filtroOpcao = int.parse(
            stdin.readLineSync() ?? '',
          );

          // Verifica se o usuário deseja filtrar por tipo.
          if (filtroOpcao == 1) {
            print('\n1 - Receita');
            print('2 - Despesa');

            stdout.write('Escolha o tipo: ');
            int tipoFiltro = int.parse(
              stdin.readLineSync() ?? '',
            );

            // Executa o filtro de acordo com o tipo escolhido.
            if (tipoFiltro == 1) {
              gerenciador.filtrarPorTipo('Receita');
            } else if (tipoFiltro == 2) {
              gerenciador.filtrarPorTipo('Despesa');
            } else {
              print('Tipo inválido!');
            }

          // Verifica se o usuário deseja filtrar por categoria.
          } else if (filtroOpcao == 2) {
            stdout.write('Digite a categoria: ');

            // Lê o nome da categoria utilizando UTF-8.
            String categoriaFiltro =
                stdin.readLineSync(encoding: utf8) ?? '';

            // Verifica se a categoria foi preenchida.
            if (categoriaFiltro.trim().isEmpty) {
              print('A categoria não pode ficar vazia!');
            } else {
              // Chama o método responsável pelo filtro por categoria.
              gerenciador.filtrarPorCategoria(categoriaFiltro);
            }
          } else {
            // Informa quando a opção de filtro não é válida.
            print('Opção de filtro inválida!');
          }

          break;

        // OPÇÃO 4: REMOVER MOVIMENTAÇÃO.
        case 4:
          // Solicita o identificador da movimentação.
          stdout.write('Digite o ID que deseja remover: ');

          // Lê o ID e converte para número inteiro.
          int id = int.parse(stdin.readLineSync() ?? '');

          // Chama o método que remove a movimentação pelo ID.
          gerenciador.removerMovimentacao(id);
          break;

        // OPÇÃO 5: CONSULTAR RESUMO FINANCEIRO.
        case 5:
          // Aguarda a execução do resumo financeiro.
          await gerenciador.resumoFinanceiro();
          break;

        // OPÇÃO 6: SOBRE O SISTEMA.
        case 6:
          // Apresenta informações sobre o projeto e suas funcionalidades.
          print('''
          ================================================
                SOBRE O MEU GERENCIAMENTO FINANCEIRO
          ================================================

         DESCRIÇÃO:
         Este sistema foi desenvolvido para ajudar
         no controle e na organização das finanças
         pessoais, permitindo acompanhar receitas,
         despesas e saldo disponível.

         OBJETIVO:
         Facilitar o gerenciamento financeiro,
         proporcionando uma visão mais clara sobre
         os ganhos e os gastos do usuário.

         FUNCIONALIDADES:
         [1] Cadastro de receitas e despesas.
         [2] Consulta de movimentações.
         [3] Filtros por tipo e categoria.
         [4] Remoção de movimentações.
         [5] Resumo financeiro.
         [6] Cálculo automático do saldo.
         [7] Gastos organizados por categoria.

         TECNOLOGIAS E CONCEITOS:
         - Linguagem Dart.
         - Orientação a objetos.
         - List e Map.
         - Funções e estruturas de repetição.
         - Programação assíncrona (Future, async e await).
         - Tratamento de erros e validação de dados.

         INFORMAÇÕES DO PROJETO:
         Nome: Meu Gerenciamento Financeiro
         Desenvolvido individualmente.
         Trilha: Desenvolvimento Mobile.
         Plataforma: Terminal do computador.

         OBSERVAÇÃO:
         As movimentações ficam armazenadas em memória
         durante a execução do programa.

         ================================================
               Obrigada por utilizar nosso sistema!
         ================================================
          ''');
          break;

        // OPÇÃO 7: ENCERRAR O PROGRAMA.
        case 7:
          print('\nObrigada por utilizar nosso sistema!');
          break;

        // Executado quando o usuário digita uma opção inexistente.
        default:
          print('\nOpção inválida! Tente novamente.');
      }

    // Captura erros, como entradas que não podem ser convertidas em números.
    } catch (e) {
      print('\nNão foi possível realizar a operação: $e');
    }
  }
}
