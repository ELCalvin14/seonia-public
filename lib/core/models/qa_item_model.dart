class QAItem {
  final String question;
  final String answer; // Respuesta correcta
  final List<String> options; // Todas las opciones (shuffled)
  int? correctIndex; // Índice de la respuesta correcta
  String? userAnswer;

  QAItem({
    required this.question,
    required this.answer,
    required this.options,
    this.correctIndex,
    this.userAnswer,
  }) {
    // ✅ Calcular el índice de la respuesta correcta
    correctIndex = options.indexOf(answer);

    if (correctIndex == -1) {
      print('⚠️ Advertencia: Respuesta correcta no está en las opciones');
      correctIndex = 0;
    }
  }

  @override
  String toString() {
    return 'Q: $question | Answer: $answer (idx: $correctIndex) | Options: $options';
  }
}
