# 💰 Meu Gerenciador Financeiro

## Sobre o projeto

O **Meu Gerenciador Financeiro** é uma aplicação desenvolvida em Dart, executada diretamente pelo terminal do computador, com o objetivo de auxiliar no controle e na organização das finanças pessoais.

O projeto foi desenvolvido individualmente como parte do Desafio 3 da Trilha de Desenvolvimento Mobile.

## Objetivo

Criar uma aplicação simples para ajudar no controle financeiro pessoal, permitindo registrar receitas e despesas, consultar movimentações e acompanhar o saldo disponível.

## Funcionalidades

- Cadastrar receitas e despesas.
- Listar todas as movimentações cadastradas.
- Gerar identificadores únicos para cada movimentação.
- Filtrar movimentações por tipo ou categoria.
- Remover movimentações pelo ID.
- Consultar o resumo financeiro.
- Calcular o total de receitas e despesas.
- Exibir o saldo disponível, inclusive quando negativo.
- Mostrar os gastos separados por categoria.
- Exibir valores em reais (R$), com duas casas decimais.
- Validar informações inseridas pelo usuário.
- Simular o carregamento do resumo financeiro.

## Tecnologias e conceitos utilizados

- **Dart:** linguagem de programação utilizada no desenvolvimento.
- **Programação Orientada a Objetos (POO):** organização do código em classes.
- **List e Map:** armazenamento e organização das movimentações.
- **Funções e métodos:** separação das responsabilidades do sistema.
- **Async e Await:** execução de operações assíncronas.
- **Future e Future.delayed:** simulação de carregamento do resumo financeiro.
- **Estruturas condicionais e de repetição:** controle do funcionamento do sistema.
- **Try/Catch:** tratamento de erros e entradas inválidas.

## Estrutura do projeto

```text
Meu_Gerenciador_Financeiro/
│
├── bin/
│   └── meu_gerenciador_financeiro.dart
│
├── lib/
│   ├── gerenciador_financeiro.dart
│   └── movimentacao.dart
│
├── test/
│   └── meu_gerenciador_financeiro_test.dart
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Como executar o projeto

**1. Clone o repositório:**

```bash
git clone https://github.com/Manuzinhahhh/Meu-Gerenciador-Financeiro.git
```

**2. Entre na pasta do projeto:**

```bash
cd Meu-Gerenciador-Financeiro
```

**3. Instale as dependências:**

```bash
dart pub get
```

**4. Execute o programa:**

```bash
dart run
```

## Testes

Para analisar o código:

```bash
dart analyze
```

Para executar os testes automatizados:

```bash
dart test
```

Os testes verificam operações como cadastro de receitas e despesas, validação de dados, remoção de movimentações e execução do resumo financeiro.

## Armazenamento

As movimentações são armazenadas temporariamente em memória durante a execução do programa. Ao encerrar o sistema, os dados não ficam salvos.

## Utilização de Inteligência Artificial

A Inteligência Artificial foi utilizada como ferramenta de apoio durante o desenvolvimento, auxiliando na compreensão dos conceitos de Dart, organização do código, identificação de possíveis erros e melhoria das funcionalidades.

As sugestões foram analisadas, adaptadas e testadas durante a construção do projeto, permitindo compreender melhor o funcionamento do sistema.

## Desenvolvedora

**Emanuelly Montelo dos Santos**

- Projeto individual.
- Trilha: Desenvolvimento Mobile.
- Linguagem: Dart.

---

Desenvolvido como parte do **Desafio 3 — Meu Gerenciador Financeiro**.