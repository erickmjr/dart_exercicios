import '../ex2/Data.dart';
import '../ex3/Horario.dart';
import 'voo.dart';

void main() {
  Horario horarioVoo1 = new Horario(3, 30, 0);
  Data dataVoo1 = new Data('25', '05', '2026');
  Voo voo1 = new Voo(horarioVoo1, dataVoo1);

  print(voo1.getAssentosDisponiveis());
  print(voo1.ocuparAssento(2));
  print(voo1.ocuparAssento(1));
  // print(voo1.getAssentosDisponiveis());
  print(voo1.assentoEstaOcupado(1));
  // print(voo1.isCheio());
  print(voo1.proximoLivre());
}
