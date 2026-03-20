import 'package:controle_de_acoes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Input extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final IconData prefixIcon;
  const Input({
    super.key,
    required this.controller,
    required this.labelText,
    required this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: labelText == 'Nome da ação'
          ? TextInputType.text
          : TextInputType.number,
      inputFormatters: labelText == 'Nome da ação'
          ? null
          : [FilteringTextInputFormatter.digitsOnly],
      style: TextStyle(color: Cores.branco),
      cursorColor: Cores.cinzaClaro,
      decoration: InputDecoration(
        filled: true,
        fillColor: Cores.cinza,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(10),
        ),
        labelText: labelText,
        labelStyle: TextStyle(color: Cores.cinzaClaro),
        prefixIcon: Icon(prefixIcon, color: Cores.cinzaClaro),
      ),
    );
  }
}
