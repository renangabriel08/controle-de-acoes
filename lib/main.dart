import 'package:controle_de_acoes/pages/acoes.dart';
import 'package:controle_de_acoes/pages/adicionar.dart';
import 'package:controle_de_acoes/pages/home.dart';
import 'package:controle_de_acoes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Cores.amarelo),
        useMaterial3: true,
      ),
      routes: {
        '/home': (context) => const Home(),
        '/adicionar': (context) => const Adicionar(),
        '/acoes': (context) => const Acoes(),
      },
      initialRoute: '/home',
    );
  }
}
