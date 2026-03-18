import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'agendamento_page.dart';
import 'conheca_nos_page.dart';
import 'contato_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int paginaAtual = 0;

  final List<Widget> paginas = [
    const AgendamentoPage(),
    const ConhecaNosPage(),
    const ContatoPage(),
  ];

  void logout() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF0A1F44),

      appBar: AppBar(
        title: Text("Bem vindo ${user?.email}"),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(onPressed: logout, icon: const Icon(Icons.logout)),
        ],
      ),

      body: paginas[paginaAtual],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: paginaAtual,
        onTap: (index) {
          setState(() {
            paginaAtual = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: "Agendamento",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Conheça Nós"),

          BottomNavigationBarItem(icon: Icon(Icons.phone), label: "Contato"),
        ],
      ),
    );
  }
}
