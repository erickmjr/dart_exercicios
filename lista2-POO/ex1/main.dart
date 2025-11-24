// Questão 1

// Escreva uma classe cujos objetos representam alunos matriculados em uma disciplina.
// Cada objeto dessa classe deve guardar os seguintes dados do aluno: matrícula, nome, duas notas de
// prova e uma nota de trabalho. Escreva os seguintes construtores e métodos para esta classe:
// • Construtor padrão com matrícula e nome obrigatórios.
// • Construtor fromJson que recebe a matrícula e nome conforme o exemplo a seguir:
// {
// "matricula": "123BSI456",
// "nome": "Fulano de Tal"
// }
// • Métodos:
// ◦ media: retorna a média final do aluno (cada prova tem peso 2,5 e o trabalho tem peso 2).
import 'Aluno.dart';

void main() {
  Map<String, dynamic> json = {'matricula': '123erick', 'nome': 'erick'};

  Aluno aluno1 = new Aluno.fromJson(json);

  Aluno aluno = new Aluno.nomeMatricula(
    matricula: '25erick',
    nome: 'erick',
    notaProva1: 10,
    notaProva2: 10,
    notaTrabalho: 10,
  );

  print(aluno1.matricula);
  print(aluno1.nome);
  print(aluno.getMedia());
}
