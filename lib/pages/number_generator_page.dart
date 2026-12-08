import 'dart:math';

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:num_generator/widgets/button_widget.dart';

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
  int attempts = 10;
  final random = Random();

  void generateRandom(){
    if(clicks >= 10) return;
     setState(() {
            firstRandomNum = random.nextInt(100) + 1;
            secondRandomNum = random.nextInt(100) + 1;

            while(firstRandomNum == secondRandomNum){
              secondRandomNum = random.nextInt(100)+1;
            }

            if (secondRandomNum > firstRandomNum) {
              correct++;
            } else {
              incorrect++;
            }
            clicks++;
            --attempts;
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
                      borderRadius: BorderRadius.circular(30),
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
                        ButtonWidget(onPressed: generateRandom)
                      ]
                    ) ,
                  ),
                  SizedBox(width: 15,),
                  Container(
                    width: 190,
                    height: 140,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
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
                          ButtonWidget(onPressed: generateRandom)
                        ]
                    ) ,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: .all(12),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: .circular(30),
                      gradient: LinearGradient(
                        begin: .topCenter,
                        end: .bottomCenter,
                        colors:[
                          Color(0xFFfe4c01),
                          Color(0xFFfe6a01),
                          Color(0xFFff9901),
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.fromLTRB(5, 8, 4, 20),
                            child: Text(
                              "Result (Scoreboard)",
                              style: GoogleFonts.googleSansFlex(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 18,
                              ),
                            ),
                          ),

                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                                boxShadow: [BoxShadow(
                                    color: Color(0xFFed591e),
                                    offset: Offset(0,5),
                                    blurRadius: 0,
                                    spreadRadius: 0
                                )]
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Text("Correct",style: GoogleFonts.googleSansFlex(
                                      fontSize: 17,
                                      fontWeight: .bold,
                                      color: Color(0xFF000000)
                                    ),),
                                    Spacer(),
                                    Text(
                                      "$correct",style: GoogleFonts.googleSansFlex(
                                        fontSize: 17,
                                        fontWeight: .bold,
                                        color: Color(0xFF000000)
                                    ),

                                    ),
                                  ],
                                ),

                                Divider(height: 28),

                                Row(
                                  children: [
                                    Text("Incorrect",style: GoogleFonts.googleSansFlex(
                                        fontSize: 17,
                                        fontWeight: .bold,
                                        color: Color(0xFF000000)
                                    ),),
                                    Spacer(),
                                    Text(
                                      "$incorrect",style: GoogleFonts.googleSansFlex(
                                        fontSize: 17,
                                        fontWeight: .bold,
                                        color: Color(0xFF000000)
                                    ),

                                    ),
                                  ],
                                ),

                                Divider(height: 28),

                                Row(
                                  children: [

                                    Text("Final Result",style: GoogleFonts.googleSansFlex(
                                        fontSize: 17,
                                        fontWeight: .bold,
                                        color: Color(0xFF000000)
                                    ),),
                                    Spacer(),
                                    Text(
                                      displayResult(),style: GoogleFonts.googleSansFlex(
                                        fontSize: 17,
                                        fontWeight: .bold,
                                        color: Color(0xFF000000)
                                    ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 18,),
                          Text("Attempts Left: $attempts",style: GoogleFonts.googleSansFlex(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                          ))
                        ],
                      ),
                    )
                  ),
                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}


