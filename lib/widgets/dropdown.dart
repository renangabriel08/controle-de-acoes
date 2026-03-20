import 'package:controle_de_acoes/controllers/app.dart';
import 'package:controle_de_acoes/styles/styles.dart';
import 'package:flutter/material.dart';

class Dropdown extends StatefulWidget {
  final String labelText;
  final IconData prefixIcon;
  const Dropdown({
    super.key,
    required this.labelText,
    required this.prefixIcon,
  });

  @override
  State<Dropdown> createState() => _DropdownState();
}

class _DropdownState extends State<Dropdown> {
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      value: widget.labelText == 'Ano'
          ? App.ano
          : widget.labelText == 'Tipo'
          ? App.tipo
          : App.mes,
      style: TextStyle(color: Cores.branco),
      dropdownColor: Cores.cinza,
      items: [
        if (widget.labelText == 'Ano')
          for (var ano in App.anos)
            DropdownMenuItem(value: ano, child: Text(ano))
        else if (widget.labelText == 'Tipo')
          for (var tipo in App.tipos)
            DropdownMenuItem(value: tipo, child: Text(tipo))
        else
          for (var mes in App.meses)
            DropdownMenuItem(value: mes, child: Text(mes)),
      ],
      onChanged: (value) {
        if (widget.labelText == 'Ano') {
          App.ano = value.toString();
        } else if (widget.labelText == 'Tipo') {
          App.tipo = value.toString();
        } else {
          App.mes = value.toString();

          if (App.ano == 'Todos') {
            App.ano = DateTime.now().year.toString();
          }
        }

        setState(() {});
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: Cores.cinza,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(10),
        ),
        labelText: widget.labelText,
        labelStyle: TextStyle(color: Cores.cinzaClaro),
        prefixIcon: Icon(widget.prefixIcon, color: Cores.cinzaClaro),
      ),
    );
  }
}
