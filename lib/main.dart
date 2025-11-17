import 'package:flutter/material.dart';
import 'screens/cad_cliente.dart';
import 'screens/cad_func.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Anu Viagens',
      initialRoute: '/home_screen',
      routes: {
        '/home_screen': (context) => HomeScreen(),
        '/cadastro_cliente': (context) => CadCliente(),
        '/cadastro_funcionario': (context) => CadFunc(),
      },
    ),
  );
}
