import 'dart:io';

// Escreva um programa que pergunte dois números inteiros ao usuário. Em seguida, o
// programa deverá calcular a soma de todos os números entre os dois digitados pelo
// usuário (incluindo os números digitados). O programa também deve ser capaz de ir de
// trás pra frente (exemplo: somar de 9 até 3).
void main() {
  String? valor1, valor2;
  int soma = 0;

  stdout.write('Digite o primeiro numero: ');
  valor1 = stdin.readLineSync();

  int? valor1Num = int.tryParse(valor1 ?? '');

  stdout.write('Digite o segundo numero: ');
  valor2 = stdin.readLineSync();

  int? valor2Num = int.tryParse(valor2 ?? '');

  if (valor1Num! > valor2Num!) {
    for (int? i = valor2Num; i! <= valor1Num; i++) {
      soma += i;
    }
  } else {
    for (int? i = valor1Num; i! <= valor2Num; i++) {
      soma += i;
    }
  }

  print('Soma total: $soma');
}
