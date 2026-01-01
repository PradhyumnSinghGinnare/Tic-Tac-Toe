import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tictactoe_game/pages/home_page.dart';
import 'package:tictactoe_game/web/web_layout.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {

  static var myNewFont = GoogleFonts.pressStart2p(textStyle: TextStyle(color: Colors.black, letterSpacing: 3));
  static var myNewFontWhite = GoogleFonts.pressStart2p(textStyle: TextStyle(color: Colors.white, letterSpacing: 3));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 60),
                child: Text("TIC TAC TOE", style: myNewFontWhite.copyWith(fontSize: 30),),
              )
            ),
            Expanded(
              flex: 2,
              child: AvatarGlow(
                glowColor: Colors.white,
                duration: const Duration(seconds: 2),
                repeat: true,
                startDelay: const Duration(seconds: 1),
                glowRadiusFactor: 0.7, // controls glow size
                child: CircleAvatar(
                  radius: 80,
                  backgroundColor: Colors.grey.shade900,
                  child: Image.asset(
                    "lib/images/tictactoe.png",
                    color: Colors.white,
                    fit: BoxFit.scaleDown,
                  ),
                ),
              )
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 80),
                child: Text(
                  "@CREATEDBYPRADHYUMN",
                  style: myNewFontWhite.copyWith(fontSize: 15),
                ),
              ),
            ),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => WebLayout(child: HomePage())));
              },
              child: Padding(
                padding: EdgeInsets.only(left: 40, right: 40, bottom: 60),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: EdgeInsets.all(30),
                    color: Colors.white,
                    child: Center(
                      child: Text("PLAY GAME", style: myNewFont,),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}