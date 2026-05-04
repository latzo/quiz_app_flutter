import 'package:flutter/material.dart';
import 'package:quiz_app/models/quiz_question.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  QuizQuestion? currentQuestion = QuizQuestion(
    id: '1',
    question: 'What is the capital of Senegal?',
    answers: ['Dakar', 'Madrid', 'Teheran', 'Gaza'],
    correctAnswer: 'Dakar',
  );

  QuizQuestion getQuestion() {
    return QuizQuestion(
      id: '2',
      question: 'What is the capital of Spain?',
      answers: ['Belfast', 'La Paz', 'Pekin', 'Moscow'],
      correctAnswer: 'Madrid',
    );
  }

  void nextQuestion() {
    setState(() {
      currentQuestion = getQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            currentQuestion!.question,
            style: const TextStyle(fontSize: 24, color: Colors.white),
          ), //question
          SizedBox(height: 30),
          for (var answer in currentQuestion!.answers)
            ElevatedButton(
              onPressed: nextQuestion,
              child: Text(answer),
            ), //answers
        ],
      ),
    );
  }
}
