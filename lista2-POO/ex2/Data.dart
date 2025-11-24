// Questão 2

// Escreva uma classe Data cuja instância (objeto) represente uma data. Você deve
// garantir que os atributos de dia e mês nunca tenham valores inválidos. O objeto deve permitir
// alterar a data depois de criado. Esta classe deverá dispor dos seguintes construtores e métodos:
// • Construtor padrão que defina a data que o objeto representa. Deverá verificar se a data é
// válida. Caso não seja, deve lançar uma exceção do tipo ArgumentError.
// • Métodos:
// ◦ compara: recebe como parâmetro um outro objeto da classe Data, compara com a data
// do objeto chamador e retorna a diferença de dias entre as duas datas.
// ◦ dataCompleta: retorna a data como uma String no formato DD/MM/AAAA.
// ◦ mesExtenso: retorna o mês da data corrente por extenso.
// ◦ isBissexto: retorna verdadeiro se o ano da data corrente for bissexto e falso caso
// contrário.
import 'DataInvalidaException.dart';

bool ehBissexto(String ano) {
  String terminacaoAnoStr = ano[ano.length - 2] + ano[ano.length - 1];
  int? anoInt = int.tryParse(ano);
  int? terminacaoAno = int.tryParse(terminacaoAnoStr);

  if (terminacaoAnoStr == '00') {
    if (anoInt! % 400 == 0) {
      return true;
    }
  } else if (terminacaoAno! % 4 == 0) {
    return true;
  }

  return false;
}

class Data {
  String dia, mes, ano;

  Data(this.dia, this.mes, this.ano) {
    int? diaInt = int.tryParse(dia);
    int? mesInt = int.tryParse(mes);

    try {
      if (!(diaInt! < 0) ||
          !(diaInt > 31) ||
          !(mesInt! < 1) ||
          !(mesInt > 12)) {
        switch (mesInt) {
          case 2:
            if (diaInt > 29) {
              throw DataInvalidaException(
                'Dia invalido para o mes de fevereiro.',
              );
            } else if (!ehBissexto(ano) && diaInt > 28) {
              throw DataInvalidaException(
                'Dia invalido para o mes de fevereiro, pois $ano nao eh bissexto.',
              );
            } else {
              dia = this.dia;
              mes = this.mes;
              ano = this.ano;
            }
            break;
          case 4 || 6 || 9 || 11:
            if (diaInt == 31) {
              throw DataInvalidaException('Mes $mes possui apenas 30 dias.');
            } else {
              dia = this.dia;
              mes = this.mes;
              ano = this.ano;
            }
            break;
          default:
            dia = this.dia;
            mes = this.mes;
            ano = this.ano;
            break;
        }
      }
    } catch (error) {
      print('Erro ao adicionar data. \n$error');
    }
  }

  // ◦ compara: recebe como parâmetro um outro objeto da classe Data, compara com a data
  // do objeto chamador e retorna a diferença de dias entre as duas datas.
  // ◦ dataCompleta: retorna a data como uma String no formato DD/MM/AAAA.
  // ◦ mesExtenso: retorna o mês da data corrente por extenso.
  // ◦ isBissexto: retorna verdadeiro se o ano da data corrente for bissexto e falso caso contrário.

  String getDataCompleta() {
    String mesTemp;

    if (mes.length == 1) {
      mesTemp = '0' + mes;
    } else {
      mesTemp = mes;
    }

    return '$dia/$mesTemp/$ano';
  }

  String getMesExtenso() {
    switch (mes) {
      case '1':
        return 'Janeiro';
      case '2':
        return 'Fevereiro';
      case '3':
        return 'Março';
      case '4':
        return 'Abril';
      case '5':
        return 'Maio';
      case '6':
        return 'Junho';
      case '7':
        return 'Julho';
      case '8':
        return 'Agosto';
      case '9':
        return 'Setembro';
      case '10':
        return 'Outubro';
      case '11':
        return 'Novembro';
      case '12':
        return 'Dezembro';
      default:
        return 'Nao preenchido';
    }
  }

  String comparaMes(Data dataParam) {
    int? diaIntData = int.tryParse(dataParam.dia);
    int? mesIntData = int.tryParse(dataParam.mes);
    int? anoIntData = int.tryParse(dataParam.ano);

    int? diaIntDataObjct = int.tryParse(dia);
    int? mesIntDataObjct = int.tryParse(mes);
    int? anoIntDataObjct = int.tryParse(ano);

    int stampDataParam = diaIntData! + mesIntData! + anoIntData!;
    int stampDataObjct = diaIntDataObjct! + mesIntDataObjct! + anoIntDataObjct!;

    if (stampDataParam > stampDataObjct) {
      return 'A data ${dataParam.getDataCompleta()} eh maior que ${getDataCompleta()}';
    } else {
      return 'A data ${getDataCompleta()} eh maior que ${dataParam.getDataCompleta()}';
    }
  }
}
