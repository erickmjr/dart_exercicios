// Questão 4)
// Escreva uma classe em que cada objeto representa um voo que acontece em
// determinada data e em determinado horário. Cada voo possui no máximo 100 passageiros, e a
// classe permite controlar a ocupação das vagas. A classe deve ter os seguintes construtores e
// métodos:
// • Construtor padrão que configura os dados do voo (número do voo e data) recebidos por
// parâmetros nomeados. Para armazenar a data utilize um objeto da classe Data criada na
// questão anterior.
// • proximoLivre: retorna o número da próxima cadeira livre.
// • verifica: verifica se o número da cadeira recebido como parâmetro está ocupada.
// • ocupa: marca determinada cadeira do voo como ocupada. O número da cadeira é recebido
// como parâmetro. Retorna verdadeiro se a cadeira estava livre e pôde ser ocupada (operação
// foi bem sucedida) e falso caso contrário.
// • vagas: retorna o número de cadeiras disponíveis (não ocupadas) no voo.
// • isCheio: retorna verdadeiro se o avião já estiver cheio.

import 'dart:ffi';

import '../ex2/Data.dart';
import '../ex3/Horario.dart';
import 'MaximoDePassageirosException.dart';

class Voo {
  Horario horario = new Horario(0, 0, 0);
  Data data = new Data('0', '0', '0');
  int qtdPassageiros = 0;
  List<int> assentos = List.filled(100, 0);

  Voo(this.horario, this.data);

  int? proximoLivre() {
    try {
      if (qtdPassageiros >= 100) {
        throw MaximoDePassageirosException();
      }

      for (int i = 0; i < assentos.length; i++) {
        if (!assentoEstaOcupado(i)) {
          return i+1;
        }
      }
      return null;
    } catch (error) {
      print('Erro na verificacao de assento livre:\n$error');
    }
    return null;
  }

  bool ocuparAssento(int rawNumeroAssento) {
    int numeroAssento;
    if (rawNumeroAssento >= 1) {
      numeroAssento = rawNumeroAssento - 1;
    } else {
      numeroAssento = rawNumeroAssento;
    }
    if (numeroAssento >= 0 && numeroAssento < 100) {
      if (assentos[numeroAssento] == 0) {
        assentos[numeroAssento] = 1;
        qtdPassageiros++;
        return true;
      }
    }
    return false;
  }

  bool assentoEstaOcupado(int indexAssento) {
    return assentos[indexAssento] == 1;
  }

  int getAssentosDisponiveis() {
    return 100 - qtdPassageiros;
  }

  bool isCheio() {
    if (qtdPassageiros >= 100) {
      return true;
    } else {
      return false;
    }
  }

  int getQtdPassageiros() {
    return qtdPassageiros;
  }
}
