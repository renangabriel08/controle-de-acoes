import 'package:controle_de_acoes/controllers/app.dart';
import 'package:controle_de_acoes/models/acao.dart';
import 'package:controle_de_acoes/styles/styles.dart';
import 'package:controle_de_acoes/widgets/cardAcao.dart';
import 'package:flutter/material.dart';

class Acoes extends StatefulWidget {
  const Acoes({super.key});

  @override
  State<Acoes> createState() => _AcoesState();
}

class _AcoesState extends State<Acoes> {
  TextEditingController nomeAcao = TextEditingController();
  TextEditingController cotas = TextEditingController();
  TextEditingController valorPorCota = TextEditingController();
  TextEditingController controller = TextEditingController();

  List<Acao> listaDoTodos = [];

  filtrarTodos() {
    listaDoTodos.clear();

    for (Acao acao in App.investimentos) {
      bool adicionar = true;

      for (var a in listaDoTodos) {
        if (a.nome.toLowerCase() == acao.nome.toLowerCase()) {
          adicionar = false;
          a.cotas += acao.cotas;
          a.valorTotal += acao.valorTotal;
        }
      }

      if (adicionar) {
        listaDoTodos.add(
          Acao(
            valorTotal: acao.valorTotal,
            nome: acao.nome,
            dataDeCompra: acao.dataDeCompra,
            ano: acao.ano,
            mes: acao.mes,
            tipo: acao.tipo,
            cotas: acao.cotas,
            valorPorCota: acao.valorPorCota,
          ),
        );
      }
    }
  }

  @override
  void initState() {
    App.tipo = 'Todos';
    App.ano = 'Todos';
    App.mes = 'Todos';

    if (!App.tipos.contains('Todos')) {
      App.tipos.insert(0, 'Todos');
    }

    if (!App.anos.contains('Todos')) {
      App.anos.insert(0, 'Todos');
    }

    if (!App.meses.contains('Todos')) {
      App.meses.insert(0, 'Todos');
    }

    filtrarTodos();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Cores.preto,
      appBar: AppBar(
        title: const Text('Minhas ações'),
        backgroundColor: Cores.preto,
        foregroundColor: Cores.branco,
      ),
      body: SizedBox(
        width: width,
        height: height,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: width * .42,
                    child: DropdownButtonFormField(
                      value: App.ano,
                      style: TextStyle(color: Cores.branco),
                      dropdownColor: Cores.cinza,
                      items: [
                        for (var ano in App.anos)
                          DropdownMenuItem(value: ano, child: Text(ano)),
                      ],
                      onChanged: (value) {
                        App.ano = value.toString();

                        if (App.ano == "Todos") {
                          App.mes = "Todos";
                        }

                        filtrarTodos();
                        setState(() {});
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Cores.cinza,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        labelText: 'Ano',
                        labelStyle: TextStyle(color: Cores.cinzaClaro),
                        prefixIcon: Icon(
                          Icons.date_range,
                          color: Cores.cinzaClaro,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: width * .42,
                    child: DropdownButtonFormField(
                      value: App.mes,
                      style: TextStyle(color: Cores.branco),
                      dropdownColor: Cores.cinza,
                      items: [
                        for (var mes in App.meses)
                          DropdownMenuItem(value: mes, child: Text(mes)),
                      ],
                      onChanged: (value) {
                        App.mes = value.toString();

                        if (App.ano == 'Todos') {
                          App.ano = DateTime.now().year.toString();
                        }

                        filtrarTodos();
                        setState(() {});
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Cores.cinza,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        labelText: 'Mês',
                        labelStyle: TextStyle(color: Cores.cinzaClaro),
                        prefixIcon: Icon(
                          Icons.date_range,
                          color: Cores.cinzaClaro,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Container(height: 16),
              DropdownButtonFormField(
                value: App.tipo,
                style: TextStyle(color: Cores.branco),
                dropdownColor: Cores.cinza,
                items: [
                  for (var tipo in App.tipos)
                    DropdownMenuItem(value: tipo, child: Text(tipo)),
                ],
                onChanged: (value) {
                  App.tipo = value.toString();
                  filtrarTodos();
                  setState(() {});
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Cores.cinza,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'Tipo',
                  labelStyle: TextStyle(color: Cores.cinzaClaro),
                  prefixIcon: Icon(
                    Icons.candlestick_chart_outlined,
                    color: Cores.cinzaClaro,
                  ),
                ),
              ),
              Container(height: 16),
              SizedBox(
                height: height * .7,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Sem filtro
                      if (App.tipo == 'Todos' &&
                          App.ano == 'Todos' &&
                          App.mes == 'Todos')
                        for (Acao acao in listaDoTodos) CardAcao(acao: acao)
                      // Só Tipo
                      else if (App.tipo != 'Todos' &&
                          App.ano == 'Todos' &&
                          App.mes == 'Todos')
                        for (Acao acao in listaDoTodos)
                          if (App.tipo == acao.tipo)
                            CardAcao(acao: acao)
                          else
                            Container()
                      // Só Ano
                      else if (App.tipo == 'Todos' &&
                          App.ano != 'Todos' &&
                          App.mes == 'Todos')
                        for (Acao acao in listaDoTodos)
                          if (App.ano == acao.ano)
                            CardAcao(acao: acao)
                          else
                            Container()
                      // Ano e Tipo
                      else if (App.tipo != 'Todos' &&
                          App.ano != 'Todos' &&
                          App.mes == 'Todos')
                        for (Acao acao in listaDoTodos)
                          if (App.ano == acao.ano && App.tipo == acao.tipo)
                            CardAcao(acao: acao)
                          else
                            Container()
                      else if (App.tipo != 'Todos' &&
                          App.ano != 'Todos' &&
                          App.mes != 'Todos')
                        for (Acao acao in App.investimentos)
                          if (App.tipo == acao.tipo &&
                              App.ano == acao.ano &&
                              App.mes == acao.mes)
                            CardAcao(acao: acao)
                          else
                            Container()
                      else
                        for (Acao acao in App.investimentos)
                          if (App.ano == acao.ano && App.mes == acao.mes)
                            CardAcao(acao: acao)
                          else
                            Container(),

                      // else
                      //   for (Acao acao in App.investimentos)

                      //     // Só ação
                      //     if (App.ano == 'Todos' &&
                      //         App.mes == 'Todos' &&
                      //         acao.tipo == App.tipo)
                      //       CardAcao(acao: acao)

                      //     // Só ano
                      //     else if (App.ano == acao.ano &&
                      //         App.mes == 'Todos' &&
                      //         App.tipo == "Todos")
                      //       CardAcao(acao: acao)

                      //     // Ano e mês
                      //     else if (App.ano == acao.ano &&
                      //         App.mes == acao.mes &&
                      //         App.tipo == "Todos")
                      //       CardAcao(acao: acao)

                      //     // Ano e tipo
                      //     else if (App.ano == acao.ano &&
                      //         App.mes == 'Todos' &&
                      //         App.tipo == acao.tipo)
                      //       CardAcao(acao: acao)

                      //     // Ano, mês e tipo
                      //     else if (App.ano == acao.ano &&
                      //         App.mes == acao.mes &&
                      //         App.tipo == acao.tipo)
                      //       CardAcao(acao: acao)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
