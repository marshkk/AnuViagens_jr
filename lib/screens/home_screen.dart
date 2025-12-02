import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tcm_anuviagens_/screens/tela_login.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;
  int _current = 0;
  final List<String> paisagens = [
    'assets/images/bc_paisagem.png',
    'assets/images/rj_paisagem.avif',
    'assets/images/mg_paisagem.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'assets/icons/logo_cliente1.png',
            fit: BoxFit.fitWidth,
            width: 48,
            height: 48,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.menu),
            onSelected: (value) {
              switch (value) {
                case 'Login':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TelaLogin()),
                  );
                  break;
                case 'Viagens':
                  break;
                case 'Hotéis':
                  break;
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(value: 'Login', child: Text('Login')),
              const PopupMenuItem(value: 'Viagens', child: Text('Viagens')),
              const PopupMenuItem(value: 'Hotéis', child: Text('Hotéis')),
            ],
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 81, 121, 173),
      ),
      body: Column(
        children: [
          if (paisagens.isEmpty)
            Container(
              height: screenHeight * 0.3,
              color: Colors.grey[300],
              alignment: Alignment.center,
              child: const Text('Nenhuma imagem disponível'),
            )
          else
            Column(
              children: [
                SizedBox(
                  height: screenHeight * 0.3, // ocupa 30% da tela
                  width: double.infinity,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: paisagens.length,
                    onPageChanged: (index) {
                      setState(() {
                        _current = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      final path = paisagens[index];
                      return Image.asset(
                        path,
                        fit: BoxFit.fill,
                        width: double.infinity,
                        errorBuilder: (_, __, ___) =>
                            Container(color: Colors.grey[300]),
                      );
                    },
                  ),
                ),
                // Indicadores de página
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(paisagens.length, (index) {
                    return Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _current == index ? Colors.blue : Colors.grey,
                      ),
                    );
                  }),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
