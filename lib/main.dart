import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
              ElevatedButton(onPressed: () {}, child: Text("um botão")),
              Row(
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
