import 'package:controle_de_acoes/models/acao.dart';
import 'package:controle_de_acoes/styles/styles.dart';
import 'package:flutter/material.dart';

class CardAcao extends StatelessWidget {
  final Acao acao;
  const CardAcao({super.key, required this.acao});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text(acao.nome, style: TextStyle(color: Cores.branco)),
          subtitle: Text(
            'R\$ ${(acao.valorTotal).toStringAsFixed(2).replaceAll('.', ',')}',
            style: TextStyle(color: Cores.cinzaClaro),
          ),
          trailing: Text(
            'Cotas: ${acao.cotas}',
            style: TextStyle(color: Cores.cinzaClaro),
          ),
        ),
        const Divider(),
      ],
    );
  }
}
