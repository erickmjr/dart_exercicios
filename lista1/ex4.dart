import 'dart:io';

// Escreva um programa que calcule a soma de todos os números primos entre um
// intervalo especificado pelo usuário, incluindo os números que o usuário digitou (caso
// eles também sejam primos).

void main() {
  String? valor1, valor2;
  int soma = 0, maior, menor;

  stdout.write('Digite o primeiro valor: ');
  valor1 = stdin.readLineSync();
  int? v1 = int.tryParse(valor1 ?? '');

  stdout.write('Digite o segundo valor: ');
  valor2 = stdin.readLineSync();
  int? v2 = int.tryParse(valor2 ?? '');

  if (v1! > v2!) {
    maior = v1;
    menor = v2;
  } else {
    maior = v2;
    menor = v1;
  }

  for (int i = menor; i <= maior; i++) {
    bool ehPrimo = true;
    if (i < 2) continue;

    for (int j = i - 1; j > 1; j--) {
      if (i % j == 0) {
        ehPrimo = false;
        break;
      }
    }
    if (ehPrimo) {
      soma += i;
    }
  }

  stdout.write(
    'Soma de valores primos no intervalo entre $menor e $maior: $soma',
  );
}
