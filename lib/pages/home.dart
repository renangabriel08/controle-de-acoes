import 'package:controle_de_acoes/controllers/app.dart';
import 'package:controle_de_acoes/styles/styles.dart';
import 'package:controle_de_acoes/widgets/botao.dart';
import 'package:controle_de_acoes/widgets/input.dart';
import 'package:controle_de_acoes/widgets/saldo.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  modal() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Cores.preto,
        title: Text(
          'Atualizar valor transferido',
          style: TextStyle(color: Cores.branco),
        ),
        content: SingleChildScrollView(
          child: Input(
            controller: App.valorTransferido,
            labelText: 'Valor transferido',
            prefixIcon: Icons.attach_money_rounded,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar', style: TextStyle(color: Cores.amarelo)),
          ),
          TextButton(
            onPressed: () {
              App.saldoTransferido = double.parse(App.valorTransferido.text);
              Navigator.pop(context);
              setState(() {});
            },
            child: Text('Salvar', style: TextStyle(color: Cores.amarelo)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Cores.preto,
      appBar: AppBar(
        title: const Text('Controle de investimentos'),
        backgroundColor: Cores.preto,
        foregroundColor: Cores.branco,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {});
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SizedBox(
        width: width,
        height: height,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: width,
                decoration: BoxDecoration(
                  color: Cores.cinza,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Saldo(
                            titulo: 'Saldo investido',
                            valor:
                                'R\$ ${App.saldoTotal.toStringAsFixed(2).replaceAll('.', ',')}',
                          ),
                          Container(height: 16),
                          Saldo(
                            titulo: 'Saldo transferido',
                            valor:
                                'R\$ ${App.saldoTransferido.toStringAsFixed(2).replaceAll('.', ',')}',
                          ),
                          Container(height: 16),
                          Saldo(
                            titulo: 'Taxa',
                            valor:
                                'R\$ ${(App.saldoTransferido - App.saldoTotal).toStringAsFixed(2).replaceAll('.', ',')}',
                          ),
                          Container(height: 16),
                          Saldo(
                            titulo: 'Saldo na carteira',
                            valor:
                                'R\$ ${App.saldoNaCarteira.toStringAsFixed(2).replaceAll('.', ',')}',
                          ),
                          Container(height: 16),
                          Saldo(
                            titulo: 'Lucro',
                            valor:
                                'R\$ ${(App.saldoNaCarteira - App.saldoTransferido).toStringAsFixed(2).replaceAll('.', ',')}',
                          ),
                        ],
                      ),
                    ),
                    Divider(color: Cores.cinzaClaro),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/acoes'),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Minhas ações',
                              style: TextStyle(
                                color: Cores.cinzaClaro,
                                fontSize: 16,
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: Cores.cinzaClaro,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(height: 16),
              Botao(
                onPressed: () => Navigator.pushNamed(context, '/adicionar'),
                label: 'Adicionar nova ação',
              ),
              Container(height: 16),
              Botao(
                onPressed: () => modal(),
                label: 'Atualizar valor transferido',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
