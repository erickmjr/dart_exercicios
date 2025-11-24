import 'dart:io';

void main() {
  //   Escreva um programa que pergunte vários números ao usuário. O usuário deve inserir
  // os números um após o outro. Quando o usuário não quiser inserir mais números, ele
  // digitará 0 (zero). Após isso, o programa deverá calcular a média dos números
  // digitados. Há a possibilidade do usuário não digitar nenhum número, ou seja, digitar
  // um zero logo de cara.

  double soma = 0;
  String? valor;

  while (valor != 0) {
    stdout.write('Digite um valor (ou 0 para sair): ');
    valor = stdin.readLineSync();

    double? valorNum = double.tryParse(valor ?? '');

    if (valorNum == null || valorNum == 0) break;

    soma += valorNum;
  }

  print('Soma total: $soma');
}
