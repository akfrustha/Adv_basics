import 'package:flutter/material.dart';
import 'package:adv_basics/question_summary/question_identifier.dart';

class SummaryItem extends StatelessWidget {
  const SummaryItem(this.itemData, {super.key});

  final Map<String, Object> itemData;

  @override
  Widget build(BuildContext context) {
    final isCorrectAnswer =
        itemData['user_answer'] == itemData['correct_answer'];
    final questionIndex = itemData['question_index'] as int;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuestionIdentifier(
            isCorrectAnswer: isCorrectAnswer,
            questionIndex: questionIndex,
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  itemData['question'] as String,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 5),
                Text(
                  "Your answer: ${itemData['user_answer'] as String}",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 202, 171, 252),
                  ),
                ),
                Text(
                  "Correct answer: ${itemData['correct_answer'] as String}",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 181, 255, 118),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
