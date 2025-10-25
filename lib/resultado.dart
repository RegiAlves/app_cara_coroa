import 'package:flutter/material.dart';

class Resultado extends StatefulWidget {
  final String valor;

  const Resultado({super.key, required this.valor});

  @override
  State<Resultado> createState() => _ResultadoState();
}

class _ResultadoState extends State<Resultado> {
  @override
  Widget build(BuildContext context) {

    // 1️⃣ Escolher imagem conforme o valor recebido (“cara” ou “coroa”)
    String caminhoImagem;
    if (widget.valor == "cara") {
      caminhoImagem = 'assets/moeda_cara.png';
    } else {
      caminhoImagem = 'assets/moeda_coroa.png';
    }

    return Scaffold(
      body: Container(
        color: const Color(0xff61bd86),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // 2️⃣ Exibe a imagem sorteada
            Image.asset(caminhoImagem),

            // 3️⃣ Botão para voltar
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Image.asset('assets/botao_voltar.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
