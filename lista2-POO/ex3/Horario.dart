// Questão 3) Escreva uma classe Horario cuja instância (objeto) represente um horário. Você deve
// garantir que os atributos de hora, minuto e segundo nunca tenham valores inválidos. O objeto deve
// permitir alterar o horário depois de criado. Esta classe deverá dispor dos seguintes construtores e
// métodos:
// • Construtor padrão que defina o horário que o objeto representa. Deverá verificar se o horário
// é válida. Caso não seja, deve lançar uma exceção do tipo ArgumentError.
// • Métodos:
// ◦ compara: recebe como parâmetro um outro objeto da classe Hora, compara com o
// horário do objeto chamador e retorna a diferença de segundos entre os dois horários..
// ◦ displayHora: retorna o horário completo como uma String no formato HH:MM:SS.

import 'ArgumentErrorException.dart';

class Horario {
  int hora, minuto, segundo;

  Horario(this.hora, this.minuto, this.segundo) {
    try {
      if (hora < 0 || hora > 23) {
        throw ArgumentErrorException('Valor invalido para horas.');
      } else if (minuto < 0 || minuto > 59) {
        throw ArgumentErrorException('Valor invalido para minutos.');
      } else if (segundo < 0 || segundo > 59) {
        throw ArgumentErrorException('Valor invalido para segundos.');
      } else {
        hora = this.hora;
        minuto = this.minuto;
        segundo = this.segundo;
      }
    } catch (error) {
      print('Erro ao adicionar horario.\n$error');
    }
  }

  int comparaHorarios(Horario horarioParam) {
    int horaParam = horarioParam.hora;
    int minParam = horarioParam.minuto;
    int segParam = horarioParam.segundo;

    int segundosTotaisParam = (horaParam * 3600 + minParam * 60 + segParam);

    int segundosTotaisLocal = (hora * 3600 + minuto * 60 + segundo);

    int diferenca = segundosTotaisParam - segundosTotaisLocal;

    return diferenca.abs();
  }

  String displayHora() {
    String horaStr = hora.toString();
    String minStr = hora.toString();
    String segStr = segundo.toString();

    if (horaStr.length <= 1) {
      horaStr = '0' + horaStr;
    }
    if (minStr.length <= 1) {
      minStr = '0' + minStr;
    }
    if (segStr.length <= 1) {
      segStr = '0' + segStr;
    }

    return '$horaStr:$minStr:$segStr';
  }
}
