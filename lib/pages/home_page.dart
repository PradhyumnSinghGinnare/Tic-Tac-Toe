import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool ohTurn = true;
  bool gameOver = false;
  int ohScore = 0;
  int exScore = 0;
  int filledBoxes = 0;
  List<String> displayExOh = ["","","","","","","","",""];
  var myTextStyle = TextStyle(color: Colors.white, fontSize: 30);

  static var myNewFont = GoogleFonts.pressStart2p(textStyle: TextStyle(color: Colors.black, letterSpacing: 3, fontSize: 15));
  static var myNewFontWhite = GoogleFonts.pressStart2p(textStyle: TextStyle(color: Colors.white, letterSpacing: 3, fontSize: 15));

  void _tapped(int index){
    setState(() {
      if(ohTurn && displayExOh[index] == ""){
        displayExOh[index] = "o";
        filledBoxes += 1;
      } else if(!ohTurn && displayExOh[index] == ""){
        displayExOh[index] = "x";
        filledBoxes += 1;
      }

      ohTurn = !ohTurn;
      _checkWinner();
    });
  }

  void _checkWinner() {
    if (gameOver) return;

    List<List<int>> winPatterns = [
      [0,1,2], [3,4,5], [6,7,8], // rows
      [0,3,6], [1,4,7], [2,5,8], // columns
      [0,4,8], [2,4,6],          // diagonals
    ];

    for (var pattern in winPatterns) {
      String a = displayExOh[pattern[0]];
      String b = displayExOh[pattern[1]];
      String c = displayExOh[pattern[2]];

      if (a != "" && a == b && a == c) {
        gameOver = true;
        _showWinDialog(a);
        return; //STOP further checks
      }
    }

    if (filledBoxes == 9) {
      gameOver = true;
      _showDrawDialog();
    }
  }

  void _showWinDialog(String winner){
    showDialog(barrierDismissible: false, context: context, builder: (context) {
      return AlertDialog(
        title: Center(child: Text('Winner is: $winner', style: myNewFont,)),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.grey.shade900,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: (){
              _clearBoard();
              Navigator.pop(context);
            },
            child: Text("Play Again!", style: myNewFont.copyWith(color: Colors.white),)
          )
        ],
      );
    });

    if(winner == "o"){
      ohScore += 1;
    }else if(winner == "x"){
      exScore += 1;
    }
  }

  void _showDrawDialog(){
    showDialog(barrierDismissible: false, context: context, builder: (context) {
      return AlertDialog(
        title: Center(child: Text('Draw!', style: myNewFont,)),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.grey.shade900,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: (){
              _clearBoard();
              Navigator.pop(context);
            },
            child: Text("Play Again!", style: myNewFont.copyWith(color: Colors.white),)
          )
        ],
      );
    });
  }

  void _clearBoard() {
    setState(() {
      for (int i = 0; i < 9; i++) {
        displayExOh[i] = "";
      }
      filledBoxes = 0;
      gameOver = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      body: Column(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Player O", style: myNewFontWhite,),
                      Text(ohScore.toString(), style: myNewFontWhite,),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Player X", style: myNewFontWhite,),
                      Text(exScore.toString(), style: myNewFontWhite,),
                    ],
                  ),
                ),
              ],
            )
          ),
          Expanded(
            flex: 4,
            child: GridView.builder(
              itemCount: 9,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: (){
                      _tapped(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade700)
                      ),
                      child: Center(
                        child: Text(displayExOh[index], style: TextStyle(color: Colors.white, fontSize: 40),),
                      ),
                    ),
                  );
                }
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text("TIC TAC TOE", style: myNewFontWhite,),
                  Text("@CREATEDBYPRADHYUMN", style: myNewFontWhite,),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}