import 'package:flutter/material.dart';


class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key, this.goBackManyTimes = 5});
  final int goBackManyTimes;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/23.png",
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                "تم إرسال طلبكم بنجاح",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "Amiri",
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              SizedBox(height: height * 0.15),
              GestureDetector(
                onTap: (){
                  /*
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => MainPage())
                  );
                  */

                  for (int i=0; i< goBackManyTimes; i++){
                    Navigator.pop(context);
                  }

                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  decoration: BoxDecoration(
                      image: const DecorationImage(
                          image: AssetImage("assets/images/12.png"),
                          fit: BoxFit.fill),
                      borderRadius: BorderRadius.circular(12)),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'الرجوع إلى القائمة',
                        style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Amiri",
                            fontWeight: FontWeight.bold,
                            fontSize: 20),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
