import 'package:appteste/aluno.dart';
import 'package:flutter/material.dart';

class ListaAlunos extends StatefulWidget {
  const ListaAlunos({super.key});

  @override
  State<ListaAlunos> createState() => _ListaAlunosState();
}

class _ListaAlunosState extends State<ListaAlunos> {
  List<Aluno> listaAlunos = <Aluno>[];

  @override
  void initState() {
    super.initState();
    listaAlunos.add(Aluno('nome', 'turma'));
    listaAlunos.add(Aluno('nome2', 'turma2'));
    listaAlunos.add(Aluno('nome3', 'turma3'));
    listaAlunos.add(Aluno('nome3', 'turma3'));
    listaAlunos.add(Aluno('nome3', 'turma3'));
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: listaAlunos.length,
      itemBuilder: (_, index) => Card(
        child: ListTile(
          leading: Icon(Icons.add),
          title: Text(listaAlunos[index].nome),
          subtitle: Text(listaAlunos[index].turma),
          trailing: Icon(Icons.delete),
        ),
      ),
    );
  }
}
