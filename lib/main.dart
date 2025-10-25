import 'dart:math';

import 'package:app_cara_ou_coroa/resultado.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Jogo(),
  ));
}

class Jogo extends StatefulWidget {
  const Jogo({super.key});
  @override
  State<Jogo> createState() => _JogoState();
}

class _JogoState extends State<Jogo> {
 void _exibirResultado(){
  var itens = ["cara", "coroa"];
  var numero = Random().nextInt(2);
  var resultado = itens[numero];
  Navigator.push(context, MaterialPageRoute(builder: (context) => Resultado(valor: resultado)));
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xff61bd86),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset('assets/logo.png'),
            GestureDetector(
              onTap: _exibirResultado,
              child: Image.asset('assets/botao_jogar.png'),
            )
          ],
        ),
      ),
    );
  }
}
