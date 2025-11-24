// Escreva um programa que desenhe um quadrado na tela com o tamanho que o usuário
// informar. Abaixo, exemplo de um quadrado de tamanho 4 (OBS.: Não existem
// quadrados de tamanho negativo ou nulo).
//    ****
//    *  *
//    *  *
//    ****

import 'dart:io';

void main() {
  String? ladoQstr;
  int? ladoQuad = 0;
  String quadrado = '';

  while (ladoQuad! <= 0) {
    stdout.write(
      'Digite o valor de lado que deseja que o quadrado seja desenhado: ',
    );
    ladoQstr = stdin.readLineSync();

    ladoQuad = int.tryParse(ladoQstr ?? '');
  }

  for (int i = 0; i < ladoQuad; i++) {
    quadrado += ('*');
  }
  quadrado += '\n';

  int contador = 0;
  while (contador < ladoQuad - 2) {
    if (contador != 0) {
      quadrado += '\n';
    }
    for (int i = 0; i < ladoQuad; i++) {
      if (i == 0 || i == ladoQuad - 1) {
        quadrado += ('*');
      } else {
        quadrado += (' ');
      }
    }
    contador++;
  }

  quadrado += ('\n');
  for (int i = 0; i < ladoQuad; i++) {
    quadrado += ('*');
  }

  print(quadrado);
}
