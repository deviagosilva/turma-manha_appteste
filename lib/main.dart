import 'package:appteste/contador.dart';
import 'package:appteste/lista_alunos.dart';
import 'package:appteste/nova_tela.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APP teste',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => MyHomePage(title: 'Flutter Demo Home Page'),
        '/novatela': (context) => NovaTela(),
        '/contador': (context) => ContadorTela(),
        '/listaalunos': (context) => ListaAlunos(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('titulo'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      drawer: Drawer(
        child: Column(
          children: [
            Text("menu"),
            ElevatedButton(onPressed: () {}, child: Text("botao")),
          ],
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("TEXTO AQUI"),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/listaalunos');
                },
                child: Text("um botão"),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    color: Colors.amber,
                    child: Center(child: Text("dentro")),
                  ),
                  Container(
                    height: 100,
                    width: 100,
                    color: Colors.red,
                    child: Center(child: Text("dentro")),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
