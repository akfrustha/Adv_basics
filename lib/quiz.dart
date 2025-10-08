import 'package:adv_basics/data/questions.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/start_screen.dart';
import 'package:adv_basics/question_screen.dart';
import 'package:adv_basics/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});  

  @override
  State<Quiz> createState(){
    return _QuizState();
  }
  }

class _QuizState extends State<Quiz> {

  List<String> selectedAnswers=[];

  var activeScreen = "start-screen";

  void initState() {
    activeScreen = 'start-screen';
    super.initState();
  }
  
  void switchScreen(){
    setState(() {
      activeScreen = "question-screen";
    });
  }

  void chooseAnswer(String answer){
  selectedAnswers.add(answer);

  if(selectedAnswers.length == questions.length){
    setState(() {
      activeScreen = "result-screen";
    });
  }}

 void restartQuiz()
 {
  setState(() {
    selectedAnswers = [];
    activeScreen = "question-screen";
  });
 }

  @override
  Widget build( context) {

    Widget screenWidget = StartScreen(switchScreen); //value used if condition is met

    if(activeScreen == "question-screen"){
           screenWidget = QuestionScreen(
            onSelectAnswer:chooseAnswer,
            );
          }

    if(activeScreen == "result-screen"){
      screenWidget =  ResultsScreen(
        chosenAnswers: selectedAnswers,
        onRestart: restartQuiz,
        );
    }

        
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration:const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 153, 149, 209),
                Color.fromARGB(255, 51, 22, 130),
                Color.fromARGB(255, 3, 16, 62),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              )
          ),

          child: screenWidget,
          ),
          ),
    );
  }
}