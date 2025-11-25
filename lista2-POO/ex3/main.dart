import 'Horario.dart';

void main() {
  Horario horario1 = new Horario(4, 56, 44);
  Horario horario2 = new Horario(6, 56, 31);

  print(horario1.comparaHorarios(horario2));
  print(horario1.displayHora());
}
