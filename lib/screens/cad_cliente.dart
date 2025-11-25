import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home_screen.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CadCliente extends StatefulWidget {
  const CadCliente({super.key});

  @override
  _CadClienteState createState() => _CadClienteState();
}

// adicionando os campos de cadastro
class _CadClienteState extends State<CadCliente> {
  final formKey = GlobalKey<FormState>(); // chave para o cadastro
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController cpfController = TextEditingController();
  final cpfMask = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {"#": RegExp(r'[0-9]')},
  );
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController telefoneController = TextEditingController();
  final TextEditingController cidadeController = TextEditingController();
  final TextEditingController estadoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro do Cliente')),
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
                    return 'insira seu nome';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: cpfController,
                inputFormatters: [cpfMask],
                decoration: InputDecoration(labelText: 'CPF'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'insira seu CPF';
                  } else if (value.length != 11 ||
                      int.tryParse(value) == null) {
                    return 'CPF deve ter 11 dígitos';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'insira seu email';
                  } else if (!value.contains('@') || !value.contains('.')) {
                    return 'Email inválido';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: senhaController,
                decoration: InputDecoration(labelText: 'Senha'),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'insira sua senha';
                  } else if (value.length < 8 ||
                      !value.contains('@') &&
                          !value.contains('#') &&
                          !value.contains('\$') &&
                          !value.contains('%')) {
                    return 'Senha deve ter ao menos 8 caracteres; deve conter ao menos um caractere especial (@, #, \$, %)';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: telefoneController,
                decoration: InputDecoration(labelText: 'Telefone'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Insira seu telefone';
                  } else if (value.length < 10 || int.tryParse(value) == null) {
                    return 'Telefone deve conter ao menos 10 dígitos';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: cidadeController,
                decoration: InputDecoration(labelText: 'Cidade'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Insira sua cidade';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: estadoController,
                decoration: InputDecoration(labelText: 'Estado'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Insira seu estado';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    // mostrar mensagem de sucesso
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Cadastrado com sucesso!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } else {
                    // mostrar mensagem de falha
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Falha ao cadastrar'),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  }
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
