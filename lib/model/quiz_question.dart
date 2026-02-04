class QuizQuestion {
  const QuizQuestion(this.text, this.answers); // const constructor: initializes final fields

  final String text;
  final List<String> answers;

  // correct answer is always the first element in answers list ('answers[0]')
  String get correctAnswer => answers[0]; // same as return answers[0];

  List<String> getShuffledAnswers() {
  final shuffledAnswers = List.of(answers);
  shuffledAnswers.shuffle();
  return shuffledAnswers;
  }
}