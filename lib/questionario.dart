import 'package:flutter/material.dart';

import 'questao.dart';
import 'resposta.dart';

class Questionario extends StatelessWidget{
  // Lista de perguntas com respostas e pontuação
  final List<Map<String, Object>> perguntas;
  final int perguntaSelecionada; // indice da pergunta atual
  final void Function(int) quandoResponder; // função chamada quando o usuário responde uma pergunta

  //Construtor nomeado que recebe os parametros e força que sejam passados  
  Questionario({
    required this.perguntas, 
    required this.perguntaSelecionada,
    required this.quandoResponder,
  });
  // verificase se ainda existem perguntas para exibir
  bool get temPerguntaSelecionada {
    return perguntaSelecionada < perguntas.length;
  }

  @override
  Widget build(BuildContext context){
    // Recupera respostas da pergunta atual ou lista vazia se acabou
    List<Map<String, Object>> respostas = temPerguntaSelecionada
        ? perguntas[perguntaSelecionada]['respostas'] as List<Map<String, Object>>
        : [];

    return Column(
      children: [
        Questao(perguntas[perguntaSelecionada]['texto'] as String),
        ...respostas.map((resp){ // Cria dinamicamente os botões de resposta
          return Resposta(
            resp['texto'] as String, 
            ()=> quandoResponder(int.parse(resp['pontuacao'].toString()), 
            ),
          );
        }),
      ],
    );    
  }
}