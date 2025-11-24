import 'Data.dart';

void main() {
  Data data = new Data('31', '5', '2024');

  Data data1 = new Data('29', '12', '2024');

  print(data1.comparaMes(data));
  print(data.getDataCompleta());
  print(data1.getMesExtenso());
}
