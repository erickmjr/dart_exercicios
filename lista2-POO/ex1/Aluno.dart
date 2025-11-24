class Aluno {
  final String matricula, nome;
  double? notaProva1, notaProva2, notaTrabalho;

  Aluno.nomeMatricula({
    required this.matricula,
    required this.nome,
    this.notaProva1,
    this.notaProva2,
    this.notaTrabalho,
  });

  Aluno.fromJson(Map<String, dynamic> json)
    : matricula = json['matricula'],
      nome = json['nome'];

  double getMedia() {
    return ((notaProva1! * 2.5 + notaProva2! * 2.5 + notaTrabalho! * 2) / 3);
  }
}
