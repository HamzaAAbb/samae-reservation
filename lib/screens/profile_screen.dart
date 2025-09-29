import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:untitled/screens/welcome_screen.dart';
import 'package:untitled/utilities/constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.userInfo});
  final Map<String, dynamic> userInfo;



  Future logout(BuildContext context) async {
    FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const WelcomeScreen(),
      ),
    );

    CollectionReference collectionReference = FirebaseFirestore.instance.collection('notification_tokens');
    String email = userInfo['email'] as String;
    try {
      QuerySnapshot collection = await collectionReference
          .where('email', isEqualTo: email)
          .get();

      if (collection.docs.isNotEmpty){
        await collectionReference.doc(collection.docs.first.id).update({
          'email' : email,
          'token' : 'do not send'
        });
      }
    }
    catch(e) {

    }
  }

  @override
  Widget build(BuildContext context) {

    BoxDecoration unselectedGenderBoxDecoration = BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 0.5,
          blurRadius: 3,
          //offset: const Offset(3, 4),
        ),
      ],
      shape: BoxShape.circle,
    );

    BoxDecoration selectedGenderBoxDecoration = BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFF001645), width: 3),
      shape: BoxShape.circle,
    );

    double innerPadding = 10;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 90),
                  Row(
                    children: [
                      SizedBox(width: width * 0.15),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 0.5,
                                blurRadius: 3,
                                //offset: const Offset(3, 4),
                              ),
                            ],
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Image.asset(
                              (userInfo['userData']['gender'])? "assets/images/27.png" : "assets/images/26.png",
                              height: 50,
                              width: 70,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: width * 0.15),
                    ],
                  ),
                  const SizedBox(height: 15),





                  SizedBox(height: innerPadding),
                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1.75,
                            blurRadius: 3,
                            offset: const Offset(0, 1.5)),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 15, top: 12, bottom: 12, right: 12),
                          child: Icon(Icons.person_2_outlined, color: Color(0xFF49454F),),
                        ),
                        Text(
                          userInfo['userData']['full-name'],
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                              color: Color(0xFF49454F),
                              fontFamily: 'Amiri',
                              fontWeight: FontWeight.w100,
                              fontSize: 16
                          ),
                        ),


                      ],
                    ),
                  ),


                  /// the phone number box
                  SizedBox(height: innerPadding),
                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1.75,
                            blurRadius: 3,
                            offset: const Offset(0, 1.5)),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 15, top: 12, bottom: 12, right: 12),
                          child: Icon(Icons.phone, color: Color(0xFF49454F),),
                        ),
                        Text(
                          userInfo['userData']['phone-number'],
                          style: const TextStyle(
                              color: Color(0xFF49454F),
                              fontFamily: 'Amiri',
                              fontWeight: FontWeight.w100,
                              fontSize: 16
                          ),
                        )
                      ],
                    ),
                  ),





                  /// the email box
                  SizedBox(height: innerPadding),
                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1.75,
                            blurRadius: 3,
                            offset: const Offset(0, 1.5)),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 15, top: 12, bottom: 12, right: 12),
                          child: Icon(Icons.email_outlined, color: Color(0xFF49454F),),
                        ),
                        Text(
                          userInfo['userData']['email'],
                          style: const TextStyle(
                              color: Color(0xFF49454F),
                              fontFamily: 'Amiri',
                              fontWeight: FontWeight.w100,
                              fontSize: 16
                          ),
                        )
                      ],
                    ),
                  ),



                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: userInfo['userData']['accountIsActivated'],
                          activeColor: checkBoxColor,
                          splashRadius: 0,
                          onChanged: (value){
                            //
                          },
                        ),
                      ),
                      /*
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: FlutterSwitch(
                          padding: 1.5,
                          borderRadius: 16,
                          activeToggleColor: const Color(0xFF699BF7),
                          inactiveColor: const Color(0xFF699BF7),
                          activeColor: Colors.white,
                          switchBorder: Border.all(color: const Color(0xFF699BF7),width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !userInfo['userData']['accountIsActivated'],
                          onToggle: (value) {},
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "حالة الحساب",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      SizedBox(width: width * 0.15),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: (userInfo['userData']['userIsAdmin'])
                              ? selectedGenderBoxDecoration
                              : unselectedGenderBoxDecoration,
                          child: Center(
                            child: Image.asset(
                              "assets/images/28.png",
                              height: 50,
                              width: 70,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: (!userInfo['userData']['userIsAdmin'])
                              ? selectedGenderBoxDecoration
                              : unselectedGenderBoxDecoration,
                          child: Center(
                            child: Image.asset(
                              "assets/images/29.png",
                              height: 50,
                              width: 70,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: width * 0.15),
                    ],
                  ),
                  const SizedBox(height: 60),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: (){
                            logout(context);
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 25),
                            padding: const EdgeInsets.symmetric(vertical: 12.5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: const Color(0xFF001645),
                            ),
                            child: const Text(
                              'تأكيد الخروج',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Amiri",
                                fontSize: 22,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            Container(
              height: 65,
              color: const Color(0xFF001645),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'بيانات الحساب',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Amiri",
                        fontSize: 22.5),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
