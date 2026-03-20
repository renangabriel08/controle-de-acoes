import 'package:controle_de_acoes/styles/styles.dart';
import 'package:flutter/material.dart';

class Botao extends StatelessWidget {
  final void Function() onPressed;
  final String label;
  const Botao({super.key, required this.onPressed, required this.label});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: Cores.amarelo,
        fixedSize: Size(width, 50),
      ),
      onPressed: onPressed,
      child: Text(label, style: TextStyle(color: Cores.preto, fontSize: 16)),
    );
  }
}
