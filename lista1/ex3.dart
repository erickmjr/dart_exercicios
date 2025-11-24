import 'dart:io';

// Escreva um programa para ajudar a responder a equação x * y = z. O programa
// funcionará da seguinte forma: pergunte ao usuário os valores de x, y e z. O valor em
// que o usuário digitar 0 será o valor que o programa deverá calcular. Ex.: x = 4, y = 0,
// z = 8. Neste exemplo, o usuário digitou 0 para o valor de y, portanto, programa deverá
// calcular o valor de y de forma que a equação fique correta (no caso, y = 2). Se o
// usuário digitar mais de um 0, o programa deverá informar um erro (exemplo de
// mensagem de erro: “Você só pode digitar um zero”). O programa deverá perguntar os
// números até o usuário digitar 0 para as três variáveis.

void main() {
  String? xS, yS, zS;
  double? x, y, z;
  int zeroCount = 0;
  double soma = 0;

  while ((x != 0 && y != 0 && z != 0) || zeroCount != 1) {
    zeroCount = 0;
    stdout.write('Digite o valor de x: ');
    xS = stdin.readLineSync();
    x = double.tryParse(xS ?? '');
    if (x == 0) zeroCount++;

    stdout.write('Digite o valor de y: ');
    yS = stdin.readLineSync();
    y = double.tryParse(yS ?? '');
    if (y == 0) zeroCount++;

    stdout.write('Digite o valor de z: ');
    zS = stdin.readLineSync();
    z = double.tryParse(zS ?? '');
    if (z == 0) zeroCount++;

    if (zeroCount != 1) {
      stdout.write('Você deve digitar UM zero.\n');
    }
  }

  if (x == 0) {
    soma = y! + z!;
    stdout.write('x = $y + $z = $soma');
  }

  if (y == 0) {
    soma = x! + z!;
    stdout.write('y = $x + $z = $soma');
  }

  if (z == 0) {
    soma = y! + x!;
    stdout.write('z = $x + $z = $soma');
  }
}
