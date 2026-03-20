import 'package:controle_de_acoes/models/acao.dart';
import 'package:flutter/material.dart';

class App {
  static double saldoTotal = 0;
  static double saldoTransferido = 0;
  static double saldoNaCarteira = 0;

  static String ano = 'Todos';
  static String mes = 'Todos';
  static String tipo = 'Todos';

  static TextEditingController nomeAcao = TextEditingController();
  static TextEditingController cotas = TextEditingController();
  static TextEditingController valorPorCota = TextEditingController();
  static TextEditingController valorTransferido = TextEditingController();

  static List<String> meses = [
    'Todos',
    'Janeiro',
    'Fevereiro',
    'Março',
    'Abril',
    'Maio',
    'Junho',
    'Julho',
    'Agosto',
    'Setembro',
    'Outubro',
    'Novembro',
    'Dezembro',
  ];

  static List<String> anos = ['Todos', '2024', '2025'];

  static List<Acao> investimentos = [];

  static List<String> tipos = [
    'Todos',
    'Ações',
    'Fundos imobiliários',
    'Ativos internacionais',
    'Renda fixa',
  ];
}
