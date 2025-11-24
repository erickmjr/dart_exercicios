// Crie um programa que calcule quantos quadrados pequenos cabem em um retângulo
// grande. Para isto o programa deverá receber o tamanho do lado dos quadrados
// pequenos e a altura e largura do retângulo grande. Em seguida, deverá informar
// quantos destes quadrados pequenos cabem no retângulo.

import 'dart:io';

void main() {
  String? ladoQstr, alturaRstr, larguraRstr;

  stdout.write('Digite o valor do lado dos quadrados pequenos: ');
  ladoQstr = stdin.readLineSync();

  double? ladoQ = double.tryParse(ladoQstr ?? '');

  stdout.write('Digite o valor de altura do retangulo: ');
  alturaRstr = stdin.readLineSync();

  double? alturaR = double.tryParse(alturaRstr ?? '');

  stdout.write('Digite o valor de largura do retangulo: ');
  larguraRstr = stdin.readLineSync();

  double? larguraR = double.tryParse(larguraRstr ?? '');

  int x = (alturaR! / ladoQ!).floor();

  int y = (larguraR! / ladoQ!).floor();

  int resultado = x * y;

  stdout.write(
    'Total de quadrados de lado $ladoQ que cabem em um retangulo de altura $alturaR e largura $larguraR: $resultado',
  );
}
