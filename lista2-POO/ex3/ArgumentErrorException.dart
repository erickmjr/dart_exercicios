class ArgumentErrorException implements Exception {
  String mensagem;

  ArgumentErrorException(this.mensagem);

  @override
  String toString() => 'ArgumentErrorException: $mensagem';
}
