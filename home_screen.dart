import 'package:flutter/material.dart';
import 'dart:math';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var leftemoji=1;
  var rightemoji=1;
  Color bgColor = Colors.white;
  void changeEmojis() {
    setState(() {
      // Toggle between 1, 2, and 3 for left emoji
      leftemoji = leftemoji == 3 ? 1 : leftemoji + 1;

      // Toggle between 1 and 2 for right emoji
      rightemoji = rightemoji == 2 ? 1 : rightemoji + 1;
      bgColor = Colors.primaries[Random().nextInt(Colors.primaries.length)];

    });
  }
  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      appBar: AppBar(
        title: Center(
            child: Text("Emoji Converter",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
            backgroundColor: Colors.red,
      ),
      body: GestureDetector(
        onTap: (){
          changeEmojis();
        },
        child: Container(
          color: bgColor.withOpacity(0.2),
          child: Center(

            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                    child: Image(
                      height: 80,
                      width: 80,
                        image: AssetImage('images/laugh$leftemoji.png')
                    )
                ),
                SizedBox(width: 20),
                Expanded(
                    child: Image(
                        height: 80,
                        width: 80,
                        image: AssetImage('images/sad$rightemoji.png')
                    )
                )
              ],
            ),
          ),
        ),
      ),


    );
  }
}
