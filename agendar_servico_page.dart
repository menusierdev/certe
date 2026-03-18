import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AgendarServicoPage extends StatefulWidget {
  const AgendarServicoPage({super.key});

  @override
  State<AgendarServicoPage> createState() => _AgendarServicoPageState();
}

class _AgendarServicoPageState extends State<AgendarServicoPage> {
  String? desejaAgendar;
  String? possuiRobotica;
  String? quantidadeAlunos;
  String? alunosNee;
  String? tipoNee;
  String? turma;
  String? turno;

  // 🔥 AGORA SÃO INPUTS
  final professorController = TextEditingController();
  final escolaController = TextEditingController();

  DateTime? dataSelecionada;
  TimeOfDay? horaSelecionada;

  Widget card(Widget child) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  Widget radioCard(
    String titulo,
    List<String> opcoes,
    String? valor,
    Function(String?) onChanged,
  ) {
    return card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),

          for (var op in opcoes)
            RadioListTile(
              title: Text(op),
              value: op,
              groupValue: valor,
              onChanged: onChanged,
            ),
        ],
      ),
    );
  }

  Future selecionarData() async {
    DateTime? data = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (data != null) setState(() => dataSelecionada = data);
  }

  Future selecionarHora() async {
    TimeOfDay? hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (hora != null) setState(() => horaSelecionada = hora);
  }

  Future salvar() async {
    if (desejaAgendar != "Sim") return;

    if (professorController.text.isEmpty ||
        escolaController.text.isEmpty ||
        turma == null ||
        turno == null ||
        dataSelecionada == null ||
        horaSelecionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Preencha todos os campos!")),
      );
      return;
    }

    await FirebaseFirestore.instance.collection("agendamentos").add({
      "desejaAgendar": desejaAgendar,
      "professor": professorController.text,
      "escola": escolaController.text,
      "possuiRobotica": possuiRobotica,
      "quantidadeAlunos": quantidadeAlunos,
      "alunosNee": alunosNee,
      "tipoNee": tipoNee,
      "turma": turma,
      "turno": turno,
      "data": dataSelecionada!.toString(),
      "hora": horaSelecionada!.format(context),
      "status": "pendente",
      "criadoEm": FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Agendamento enviado!")));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1F44), // 🔥 AZUL ESCURO

      appBar: AppBar(
        title: const Text("Agendamento"),
        backgroundColor: Colors.blueAccent,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            // INICIO
            radioCard(
              "Deseja realizar seu agendamento?",
              ["Sim", "Não"],
              desejaAgendar,
              (v) => setState(() => desejaAgendar = v),
            ),

            if (desejaAgendar == "Sim") ...[
              radioCard(
                "Sua escola possui kit de robótica?",
                ["Sim", "Não"],
                possuiRobotica,
                (v) => setState(() => possuiRobotica = v),
              ),

              radioCard(
                "Quantidade de alunos",
                ["10", "20", "30", "40+"],
                quantidadeAlunos,
                (v) => setState(() => quantidadeAlunos = v),
              ),

              radioCard(
                "Alunos com NEE?",
                ["Sim", "Não"],
                alunosNee,
                (v) => setState(() => alunosNee = v),
              ),

              radioCard(
                "Tipo de NEE",
                ["Autismo", "Deficiência Física", "Outro"],
                tipoNee,
                (v) => setState(() => tipoNee = v),
              ),

              radioCard(
                "Turma",
                ["Única", "A", "B", "C", "D"],
                turma,
                (v) => setState(() => turma = v),
              ),

              radioCard(
                "Turno",
                ["Manhã", "Tarde"],
                turno,
                (v) => setState(() => turno = v),
              ),

              // 🔥 PROFESSOR (AGORA TEXTO)
              card(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Professor *"),
                    TextField(
                      controller: professorController,
                      decoration: const InputDecoration(
                        hintText: "Digite o nome",
                      ),
                    ),
                  ],
                ),
              ),

              // 🔥 ESCOLA (AGORA TEXTO)
              card(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Escola *"),
                    TextField(
                      controller: escolaController,
                      decoration: const InputDecoration(
                        hintText: "Digite o nome da escola",
                      ),
                    ),
                  ],
                ),
              ),

              // DATA
              card(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Data"),
                    ElevatedButton(
                      onPressed: selecionarData,
                      child: Text(
                        dataSelecionada == null
                            ? "Selecionar"
                            : dataSelecionada.toString().split(" ")[0],
                      ),
                    ),
                  ],
                ),
              ),

              // HORA
              card(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Horário"),
                    ElevatedButton(
                      onPressed: selecionarHora,
                      child: Text(
                        horaSelecionada == null
                            ? "Selecionar"
                            : horaSelecionada!.format(context),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(onPressed: salvar, child: const Text("Enviar")),
            ],
          ],
        ),
      ),
    );
  }
}
