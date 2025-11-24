class DataInvalidaException implements Exception {
  final String mensagem;

  DataInvalidaException(this.mensagem);

  @override
  String toString() => 'DataInvalidaException: $mensagem';
}
