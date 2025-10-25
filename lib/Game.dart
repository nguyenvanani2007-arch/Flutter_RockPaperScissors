import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:math';

class Game extends StatefulWidget {
  const Game({super.key});

  @override
  State<Game> createState() => _Game();
}

class _Game extends State<Game> {
  final List selection = ["Rock","Paper","Scissors"];
  final random = Random();
  String player = "";
  String computer = "";
  int you = 0;
  int pc = 0;
  String ans = "";
  String getResult(String p, String c) {
    if (p == c) return ans = 'Draw!';
    if ((p == 'Rock' && c == 'Scissors') ||
        (p == 'Paper' && c == 'Rock') ||
        (p == 'Scissors' && c == 'Paper')) {
      you++;
      return ans = "win";
    }
    pc++;
    return ans = "lose";
  }
  void play(String choice) {
    setState(() {
      player = choice;
      computer = selection[random.nextInt(selection.length)];
      ans = getResult(player, computer);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            children: [
              SizedBox(height: 20),
              Text(
                "Rock Paper Scissors Game",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
              SizedBox(height: 15),
              Text(
                "Choose your move",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  SizedBox(width: 90,),
                  IconButton(
                    onPressed: ()=>play("Paper"),           
                    
                    icon: FaIcon(FontAwesomeIcons.hand,color: Colors.pink,size: 60,),
                  ),
                  SizedBox(width: 40,),
                  IconButton(
                    onPressed: () => play("Scissors"),
                    icon: FaIcon(FontAwesomeIcons.scissors,color: Colors.blueGrey,size: 60,),
                  ),
                  SizedBox(width: 40,),
                  IconButton(
                    onPressed: () => play("Rock"),
                    icon: FaIcon(FontAwesomeIcons.handFist,color: Colors.amber,size: 60,),
                  ),
                ],
              ),
              SizedBox(height: 30,),
              Text(
                "This is a $ans",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w300
                ),
              ),
              SizedBox(height: 20,),
              Text(
                "Your score $you, AI score $pc",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
