import 'package:flutter/material.dart';
import './resultado.dart';
import './questionario.dart';

void main() => runApp(const PerguntaApp());

class _PerguntaAppState extends State<PerguntaApp> {
  var _perguntaSelecionada = 0;
  var _pontuacaoTotal = 0;

  // Estrutura fixa do questionário (perguntas + respostas + pontuação)
  final _perguntas = const [
    {
      'texto': 'Qual é a sua cor favorita?',
      'respostas': [
        { 'texto':'Preto', 'pontuacao': 10}, 
        { 'texto':'Vermelho', 'pontuacao': 5}, 
        { 'texto':'Verde', 'pontuacao':3}, 
        { 'texto': 'Branco', 'pontuacao': 1},
        ],
    },
    {
      'texto': 'Qual é o seu animal favorito?',
      'respostas': [
        {'texto' : 'Coelho', 'pontuacao': 10},
        {'texto' : 'Cobra', 'pontuacao': 4},
       {'texto' : 'Elefante', 'pontuacao':8 },
        {'texto' : 'Leão', 'pontuacao': 9},
        ],
    },
    {
      'texto': 'Qual é o seu instrutor favorito?',
      'respostas': [
        {'texto': 'Maria', 'pontuacao':5 },
        {'texto': 'João', 'pontuacao': 4},
        {'texto': 'Leandro', 'pontuacao':3 },
        {'texto': 'Pedro', 'pontuacao':8 },
      ],
    },
  ];

 // função chamada quando usuario seleciona a resposta
  void _responder(int pontuacao) {
    if (temPerguntaSelecionada) {
      setState(() {
        _perguntaSelecionada++;
        _pontuacaoTotal += pontuacao;
      });
    }
  }
 // reinica questionario 
  void _reiniciarQuestionario(){
    setState(() {
      _perguntaSelecionada = 0;
      _pontuacaoTotal = 0;
    });
  }

  bool get temPerguntaSelecionada {
    return _perguntaSelecionada < _perguntas.length;
  }

  @override
  Widget build(BuildContext context) {
    

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Perguntas', ),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
          centerTitle: true,
          backgroundColor: Colors.blue,
          
        ),
        // Alterna entre tela de perguntas e resultado final
        body: temPerguntaSelecionada
            ? Questionario(
                perguntas: _perguntas,
                perguntaSelecionada: _perguntaSelecionada,
                quandoResponder: _responder,
                )
            : Resultado(_pontuacaoTotal, _reiniciarQuestionario),
      ),
    );
  }
}

class PerguntaApp extends StatefulWidget {
  const PerguntaApp({super.key});

  @override
  _PerguntaAppState createState() {
    return _PerguntaAppState();
  }
}
