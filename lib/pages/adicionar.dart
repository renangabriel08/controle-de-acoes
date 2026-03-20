import 'package:controle_de_acoes/controllers/app.dart';
import 'package:controle_de_acoes/models/acao.dart';
import 'package:controle_de_acoes/styles/styles.dart';
import 'package:controle_de_acoes/widgets/botao.dart';
import 'package:controle_de_acoes/widgets/dropdown.dart';
import 'package:controle_de_acoes/widgets/input.dart';
import 'package:flutter/material.dart';

class Adicionar extends StatefulWidget {
  const Adicionar({super.key});

  @override
  State<Adicionar> createState() => _AdicionarState();
}

class _AdicionarState extends State<Adicionar> {
  cadastrarAcao() {
    App.investimentos.add(
      Acao(
        nome: App.nomeAcao.text,
        dataDeCompra: DateTime.now(),
        ano: App.ano,
        mes: App.mes,
        tipo: App.tipo,
        cotas: int.parse(App.cotas.text),
        valorPorCota: double.parse(App.valorPorCota.text),
        valorTotal: App.cotas.text == '0'
            ? double.parse(App.valorPorCota.text)
            : double.parse(App.valorPorCota.text) * int.parse(App.cotas.text),
      ),
    );
    App.saldoTotal += int.parse(App.cotas.text) == 0
        ? double.parse(App.valorPorCota.text)
        : double.parse(App.valorPorCota.text) * int.parse(App.cotas.text);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Cores.amarelo,
        content: Text(
          'Ação cadastrada com sucesso!',
          style: TextStyle(color: Cores.preto),
        ),
      ),
    );

    // Navigator.pop(context);
    setState(() {});
  }

  @override
  void initState() {
    App.tipo = 'Ações';
    App.ano = DateTime.now().year.toString();
    App.mes = App.meses[DateTime.now().month - 1];

    App.nomeAcao.clear();
    App.cotas.clear();
    App.valorPorCota.clear();

    if (App.tipos.contains('Todos')) {
      App.tipos.remove('Todos');
    }

    if (App.anos.contains('Todos')) {
      App.anos.remove('Todos');
    }

    if (App.meses.contains('Todos')) {
      App.meses.remove('Todos');
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // double width = MediaQuery.of(context).size.width;
    // double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Cores.preto,
      appBar: AppBar(
        title: const Text('Adicionar ação'),
        backgroundColor: Cores.preto,
        foregroundColor: Cores.branco,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Dropdown(labelText: 'Ano', prefixIcon: Icons.date_range),
              Container(height: 16),
              const Dropdown(labelText: 'Mês', prefixIcon: Icons.date_range),
              Container(height: 16),
              const Dropdown(
                labelText: 'Tipo',
                prefixIcon: Icons.show_chart_outlined,
              ),
              Container(height: 16),
              Input(
                controller: App.nomeAcao,
                labelText: 'Nome da ação',
                prefixIcon: Icons.numbers,
              ),
              Container(height: 16),
              Input(
                controller: App.cotas,
                labelText: 'Cotas',
                prefixIcon: Icons.pin,
              ),
              Container(height: 16),
              Input(
                controller: App.valorPorCota,
                labelText: 'Valor por cota',
                prefixIcon: Icons.attach_money_rounded,
              ),
              Container(height: 16),
              Botao(onPressed: () => cadastrarAcao(), label: 'Adicionar'),
            ],
          ),
        ),
      ),
    );
  }
}
