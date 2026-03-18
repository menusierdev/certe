import 'package:flutter/material.dart';

class ConhecaNosPage extends StatelessWidget {
  const ConhecaNosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1F44),

      appBar: AppBar(
        title: const Text("Conheça Nós"),
        backgroundColor: Colors.blueAccent,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔥 HERO (TOPO GRANDE)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),

                  Text(
                    "CERTE",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Centro Extremoz de Referência em Tecnologia Educacional",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 24,
                      height: 1.4,
                    ),
                  ),

                  SizedBox(height: 25),

                  Text(
                    "Um espaço inovador voltado ao desenvolvimento educacional por meio da tecnologia, promovendo aprendizado moderno, criativo e interativo para os alunos.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      height: 1.7,
                    ),
                  ),

                  SizedBox(height: 20),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 🔥 TÍTULO
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Nossos Laboratórios",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 🔥 CARDS
            laboratorioCard(
              "Laboratório de Robótica",
              "assets/robotica.jpg",
              "Espaço dedicado ao desenvolvimento de projetos com robôs, lógica e inovação tecnológica.",
            ),

            laboratorioCard(
              "Laboratório de Ciências",
              "assets/ciencias.jpg",
              "Ambiente voltado à experimentação científica e ao aprendizado prático.",
            ),

            laboratorioCard(
              "Laboratório de Informática",
              "assets/informatica.jpg",
              "Local equipado para ensino digital, programação e inclusão tecnológica.",
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // 🔥 CARD ESTILO SITE
  Widget laboratorioCard(String titulo, String imagem, String descricao) {
    return Container(
      margin: const EdgeInsets.only(bottom: 35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGEM GRANDE
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagem,
              width: double.infinity,
              height: 260,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 15),

          // TÍTULO
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              titulo,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // DESCRIÇÃO (menor como você pediu)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              descricao,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
