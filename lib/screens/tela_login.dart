import 'package:flutter/material.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        leading: Image.asset(
          'assets/images/logo_cliente1.png',
          width: 50,
          height: 50,
        ),
        backgroundColor: const Color.fromARGB(255, 81, 121, 173),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo_cliente1.png',
              width: 100,
              height: 100,
            ),
            TextField(decoration: InputDecoration(labelText: 'Usuário')),
            TextField(
              decoration: InputDecoration(labelText: 'Senha'),
              obscureText: true,
            ),
            ElevatedButton(
              onPressed: () {
                // Lógica de autenticação
              },
              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
