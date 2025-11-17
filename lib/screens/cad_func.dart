import 'package:flutter/material.dart';

class CadFunc extends StatefulWidget {
  const CadFunc({super.key});

  // criando o estado da tela de cadastro
  @override
  _CadFuncState createState() => _CadFuncState();
}

// adicionando os campos de cadastro
class _CadFuncState extends State<CadFunc> {
  final formKey = GlobalKey<FormState>(); // chave para o cadastro

  final TextEditingController nomeController = TextEditingController();
  final TextEditingController cpfController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController cargoController = TextEditingController();
  final TextEditingController codigoAcessoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // criando a estrutura básica (Scaffold) da tela: app bar + body
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro de Funcionário')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nomeController,
                decoration: InputDecoration(labelText: 'Nome'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Insira seu nome';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: cpfController,
                decoration: InputDecoration(labelText: 'CPF'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Insira seu CPF';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'Email corporativo'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Insira seu email corporativo';
                  } else if (!value.contains('@') || !value.contains('.')) {
                    return 'Email inválido';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: senhaController,
                decoration: InputDecoration(labelText: 'Senha'),
                obscureText: true, // serve para esconder a senha
              ),
              TextFormField(
                controller: cargoController,
                decoration: InputDecoration(labelText: 'Cargo'),
              ),
              TextFormField(
                controller: codigoAcessoController,
                decoration: InputDecoration(labelText: 'Código de Acesso'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Aqui você pode salvar os dados ou enviar para o banco
                  print('Nome: ${nomeController.text}');
                  print('CPF: ${cpfController.text}');
                  print('Email: ${emailController.text}');
                  print('Senha: ${senhaController.text}');
                  print('Cargo: ${cargoController.text}');
                  print('Código de acesso: ${codigoAcessoController.text}');
                },
                child: Text('Cadastrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
