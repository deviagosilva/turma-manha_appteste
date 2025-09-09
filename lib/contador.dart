import 'package:flutter/material.dart';

class ContadorTela extends StatefulWidget {
  const ContadorTela({super.key});

  @override
  State<ContadorTela> createState() => _ContadorTelaState();
}

class _ContadorTelaState extends State<ContadorTela> {
  var contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$contador', style: TextStyle(fontSize: 70)),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  contador = contador + 1;
                });
              },
              child: Text('add'),
            ),
          ],
        ),
      ),
    );
  }
}
