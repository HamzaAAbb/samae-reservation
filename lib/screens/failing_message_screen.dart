import 'package:flutter/material.dart';
import 'package:untitled/screens/welcome_screen.dart';



class FailingMessageScreen extends StatelessWidget {
  const FailingMessageScreen({super.key, required this.errorMessage, required this.canNavigateToPreviousPage});
  final String errorMessage;
  final bool canNavigateToPreviousPage;

  @override
  Widget build(BuildContext context) {
    double textSize = 18;
    double width = MediaQuery.of(context).size.width;
    return PopScope(
        canPop: false,
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 90,
                  padding: const EdgeInsets.only(bottom: 5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: const Color(0xFFCE214A),
                        width: 1.5
                    ),
                    color: Colors.white,
                  ),
                  child: Image.asset("assets/images/22.png", width: 80,),
                ),
                const SizedBox(height: 25),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "تنبيه",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              fontWeight: FontWeight.bold,
                              fontSize: textSize
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 7.5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          errorMessage,
                          style: TextStyle(
                              fontFamily: "Amiri",
                              fontWeight: FontWeight.bold,
                              fontSize: textSize
                          ),
                        )
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.all(25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: (){
                          if (canNavigateToPreviousPage) {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          } else {
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => WelcomeScreen()));
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          width: width * 0.6,
                          decoration: BoxDecoration(
                            color: const Color(0xFFCE214A),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            "رجوع",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                                fontSize: textSize
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}