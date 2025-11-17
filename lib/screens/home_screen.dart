import 'package:flutter/material.dart';
import 'package:tcm_anuviagens_/screens/cad_cliente.dart';
import 'package:carousel_slider/carousel_slider.dart';

final GlobalKey<FormState> formKey = GlobalKey<FormState>();

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> paisagens = ['assets\images\bc_paisagem.png'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            '../assets/icons/logo_cliente1.png',
            fit: BoxFit.fitWidth,
            width: 100,
            height: 100,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 81, 121, 173),
      ),
      body: Column(
        key: formKey,
        children: [
          CarouselSlider(
            options: CarouselOptions(height: 200, autoPlay: true),
            items: paisagens.map((path) {
              return Image.asset(path, fit: BoxFit.cover);
            }).toList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (formKey.currentState!.validate()) {
            // Cadastro feito com sucesso
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CadCliente()),
            );
          }
        },
        tooltip: 'Cadastrar',
        child: Icon(Icons.people_outline),
      ),
    );
  }
}

class TelaLogin extends StatelessWidget {
  const TelaLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro')),
      body: Center(child: Text('Cadastre-se aqui')),
    );
  }
}
