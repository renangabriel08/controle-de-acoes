import 'package:controle_de_acoes/styles/styles.dart';
import 'package:flutter/material.dart';

class Saldo extends StatelessWidget {
  final String titulo;
  final String valor;
  const Saldo({super.key, required this.titulo, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titulo, style: TextStyle(color: Cores.cinzaClaro, fontSize: 16)),
        Text(valor, style: TextStyle(color: Cores.branco, fontSize: 24)),
      ],
    );
  }
}
