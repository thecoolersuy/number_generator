import 'dart:math';

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGState();
}

class _NumberGState extends State<NumberGeneratorPage> {

  int firstRandomNum= 0 ;
  int secondRandomNum = 0 ;
  int clicks = 0;
  int correct =0 ;
  int incorrect = 0;
  final random = new Random();

  void generateRandom(){
    if(clicks >= 10) return;
     setState(() {
            firstRandomNum = random.nextInt(100) + 1;
            secondRandomNum = random.nextInt(100) + 1;

            if (secondRandomNum > firstRandomNum) {
              correct++;
            } else {
              incorrect++;
            }
            clicks++;
          });
  }

  String displayResult(){
    if(clicks <10){
      return "Keep playing!";
    }

       if(correct > incorrect){
         return "You Win!";
       }else if(incorrect> correct){
         return "You Lose!";
       }else{
         return "Its a draw!";
       }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFFfe4f01), title: Text("Number Generator",style: GoogleFonts.googleSansFlex(
         color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.w600
      ),),centerTitle: true,),
      body: Padding(
        padding: .fromLTRB(5, 70, 5, 10),
        child: Column(
          mainAxisAlignment: .start,
          children: [
            Container(
              child: Row(
                mainAxisAlignment: .center,
                children: [
                  Container(
                    width: 190,
                    height: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: .topCenter,
                          end: .bottomCenter,
                          colors: [
                            Color(0xFFfe4c01),
                            Color(0xFFfe6a01),
                            Color(0xFFff9901),
                          ],
                      )
                    ),
                    child: Column(
                      children:[
                        SizedBox(height: 5,),
                        Text("$firstRandomNum",style: GoogleFonts.googleSansFlex(
                            color: Colors.white,
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                        ),

                        ),
                        ElevatedButton(onPressed: generateRandom, child: Text("Generate!", style: GoogleFonts.googleSansFlex(
                          fontSize: 18,
                          fontWeight: .bold,
                          color: Color(0xFFfa4e03)
                        ),))
                      ]
                    ) ,
                  ),
                  SizedBox(width: 15,),
                  Container(
                    width: 190,
                    height: 140,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                          begin: .topCenter,
                          end: .bottomCenter,
                          colors: [
                            Color(0xFFfe4c01),
                            Color(0xFFfe6a01),
                            Color(0xFFff9901),
                          ],
                        )
                    ),
                    child: Column(
                        children:[
                          SizedBox(height: 5,),
                          Text("$secondRandomNum",style: GoogleFonts.googleSansFlex(
                              color: Colors.white,
                              fontSize: 50,
                              fontWeight: FontWeight.bold
                          ),),
                          ElevatedButton(onPressed: generateRandom, child: Text("Generate!", style: GoogleFonts.googleSansFlex(
                              fontSize: 18,
                              fontWeight: .bold,
                              color: Color(0xFFfa4e03)
                          ),))
                        ]
                    ) ,
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text("Result"),
                Text("Correct : $correct"),
                Text("Incorrect : $incorrect"),
                Text(displayResult()),
              ],
            )

          ],
        ),
      ),
    );
  }
}
