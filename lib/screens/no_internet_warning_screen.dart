import 'package:flutter/material.dart';
import 'package:untitled/screens/initial_loading_screen.dart';

class NoInternetWarningScreen extends StatelessWidget {
  const NoInternetWarningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'لا يوجد اتصال بالانترنيت',
                style: TextStyle(
                  fontFamily: "Amiri",
                  fontSize: 24,
                  fontWeight: FontWeight.bold
                ),
              )
            ],
          ),
        //Image.asset('assets/images/100.jpg', width: width * 0.4,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const InitialLoadingScreen()));
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 25),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0172B2),
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: const Text('إعادة المحاولة', style: TextStyle(color: Colors.white,
                  fontFamily: "Amiri",
                  fontSize: 18),),
                ),
              ),
            ),
          ],
        )],
      ),
    );
  }
}
