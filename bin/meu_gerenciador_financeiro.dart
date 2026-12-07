import 'dart:io';
import 'dart:convert'; 

import 'package:meu_gerenciador_financeiro/gerenciador_financeiro.dart';

void configurarUtf8() {
  if (Platform.isWindows) {
    stdout.encoding = systemEncoding;
  }
}

void main() async {
  configurarUtf8();
  stdout.encoding = utf8;

  final gerenciador = GerenciadorFinanceiro();

  int opcao = 0;

  print('''
=============================================
        MEU GERENCIAMENTO FINANCEIRO

    Bem-vindo ao seu controle financeiro!
=============================================
''');

  while (opcao != 7) {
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

    stdout.write('Escolha uma opção: ');

    try {
      opcao = int.parse(stdin.readLineSync() ?? '');

      switch (opcao) {
        case 1:
          print('\n========== NOVA MOVIMENTAÇÃO ==========');

          stdout.write('Digite a descrição: ');
          String descricao = stdin.readLineSync() ?? '';

          stdout.write('Digite o valor: ');
          double valor = double.parse(
            (stdin.readLineSync() ?? '').replaceAll(',', '.'),
          );

          print('\n1 - Receita');
          print('2 - Despesa');

          stdout.write('Escolha o tipo: ');
          int tipoOpcao = int.parse(stdin.readLineSync() ?? '');

          String tipo;

          if (tipoOpcao == 1) {
            tipo = 'Receita';
          } else if (tipoOpcao == 2) {
            tipo = 'Despesa';
          } else {
            print('Tipo inválido!');
            break;
          }

          stdout.write('Digite a categoria: ');
          String categoria = stdin.readLineSync() ?? '';

          gerenciador.cadastrarMovimentacao(
            descricao: descricao,
            valor: valor,
            tipo: tipo,
            categoria: categoria,
          );

          break;

        case 2:
          gerenciador.listarMovimentacoes();
          break;

        case 3:
          print('\n========== FILTRAR MOVIMENTAÇÕES ==========');

          print('1 - Filtrar por tipo');
          print('2 - Filtrar por categoria');

          stdout.write('\nEscolha uma opção: ');
          int filtroOpcao = int.parse(stdin.readLineSync() ?? '');

          if (filtroOpcao == 1) {
            print('\n1 - Receita');
            print('2 - Despesa');

            stdout.write('Escolha o tipo: ');
            int tipoFiltro = int.parse(stdin.readLineSync() ?? '');

            if (tipoFiltro == 1) {
              gerenciador.filtrarPorTipo('Receita');
            } else if (tipoFiltro == 2) {
              gerenciador.filtrarPorTipo('Despesa');
            } else {
              print('Tipo inválido!');
            }
          } else if (filtroOpcao == 2) {
            stdout.write('Digite a categoria: ');
            String categoriaFiltro = stdin.readLineSync() ?? '';

            if (categoriaFiltro.trim().isEmpty) {
              print('A categoria não pode ficar vazia!');
            } else {
              gerenciador.filtrarPorCategoria(categoriaFiltro);
            }
          } else {
            print('Opção de filtro inválida!');
          }

          break;

        case 4:
          stdout.write('Digite o ID que deseja remover: ');
          int id = int.parse(stdin.readLineSync() ?? '');
          gerenciador.removerMovimentacao(id);
          break;

        case 5:
          await gerenciador.resumoFinanceiro();
          break;

        case 6:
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

        case 7:
          print('\nObrigada por utilizar nosso sistema!');
          break;

        default:
          print('\nOpção inválida! Tente novamente.');
      }
    } catch (e) {
      print('\nNão foi possível realizar a operação: $e');
    }
  }
}
