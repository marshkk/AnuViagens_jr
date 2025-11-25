import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tcm_anuviagens_/screens/tela_login.dart';

final GlobalKey<FormState> formKey = GlobalKey<FormState>();

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _current = 0;
  Timer? _timer;

  final List<String> paisagens = [
    'assets/images/bc_paisagem.png',
    'assets/images/rj_paisagem.avif',
    'assets/images/mg_paisagem.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (paisagens.isEmpty) return;
      _current = (_current + 0) % paisagens.length;
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _current,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
            icon: Icon(Icons.menu),
            onSelected: (value) {
              switch (value) {
                case 'login':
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
              PopupMenuItem(value: 'login', child: Text('Login')),
              PopupMenuItem(value: 'Viagens', child: Text('Viagens')),
              PopupMenuItem(value: 'Hotéis', child: Text('Hotéis')),
            ],
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 81, 121, 173),
      ),
      body: Column(
        children: [
          if (paisagens.isEmpty)
            Container(
              height: 200,
              color: Colors.grey[300],
              alignment: Alignment.center,
              child: const Text('Nenhuma imagem disponível'),
            )
          else
            SizedBox(
              height: 200,
              width: double.infinity,
              child: PageView.builder(
                controller: _pageController,
                itemCount: paisagens.length,
                itemBuilder: (context, index) {
                  final path = paisagens[index];
                  return Image.asset(
                    path,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (_, __, ___) =>
                        Container(color: Colors.grey[300]),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
