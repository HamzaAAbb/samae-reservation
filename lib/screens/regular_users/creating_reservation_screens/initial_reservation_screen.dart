import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:untitled/utilities/constants.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:untitled/screens/regular_users/creating_reservation_screens/second_screen_long_reservations.dart';
import 'package:untitled/screens/regular_users/creating_reservation_screens/second_screen_short_reservations.dart';
import 'package:untitled/utilities/networking/reservation_management/reservation_creation.dart';

class InitialReservationScreen extends StatefulWidget {
  const InitialReservationScreen({super.key, required this.userDocID, required this.userName, required this.userEmail});
  final String userDocID;
  final String userName;
  final String userEmail;

  @override
  State<InitialReservationScreen> createState() =>
      _InitialReservationScreenState();
}

class _InitialReservationScreenState extends State<InitialReservationScreen> {
  String eventTitle = '';
  String comment = '';
  String companionEmail = '';
  int guestNumber = 0;
  TextAlign numTextFieldDirection = TextAlign.right;
  Guests guests = Guests.NotSelectedYet;
  bool longReservation = false;
  bool needKitchen = false;
  bool needTelevision = false;
  String inputWarningMessage = '';
  bool companionEmailIsValid = false;

  String companionName = '';
  String companionDocID = '';

  Future<bool> checkInput() async{
    if (eventTitle == '') {
      setState(() {
        inputWarningMessage = 'المرجو ملء خانة نوعية اللقاء';
      });
      return false;
    }

    if (guestNumber == 0) {
      setState(() {
        inputWarningMessage = 'المرجو ملء خانة عدد الأشخاص';
      });
      return false;
    }

    if (guests == Guests.NotSelectedYet) {
      setState(() {
        inputWarningMessage = 'المرجو ملء خانة الحضور';
      });
      return false;
    }

    if (companionEmail.trim() == widget.userEmail){
      setState(() {
        inputWarningMessage = 'المرجو اختيار البريد الإلكتروني للمرافق(ة) مختلفا عن البريد الإلكتروني خاصتكم';
      });
      return false;
    }

    await testEmailExist();
    if (!companionEmailIsValid) {
      setState(() {
        inputWarningMessage =
            ' البريد الإلكتروني لا يوافق أحد مستخدمي التطبيق، المرجو التحقق من صحته';
      });
      return false;
    }
    return true;
  }



  Future testEmailExist() async {
    if (companionEmail == ''){
      setState(() {
        companionEmailIsValid = true;
      });
      return;
    }
    final data  = await ReservationCreation.userWithEmailExists(companionEmail);
    bool result = data['userExists'] as bool;
    setState(() {
      companionEmailIsValid = result;
      companionDocID = data['docID'];
      companionName = data['name'];
    });
  }



  Future userClickedOnNext() async{
    setState(() {
      inputWarningMessage = '';
      companionEmailIsValid = false;
    });
    if(await checkInput()){
      if (longReservation) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
    SecondScreenLongReservations(eventTitle: eventTitle, guestNumber: guestNumber, comment: comment, guests: guests, needKitchen: needKitchen, needTelevision: needTelevision, userDocID: widget.userDocID, userName: widget.userName, companionDocID: companionDocID, companionName: companionName, companionEmail: companionEmail,)
    ));
      } else {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                SecondScreenShortReservations(eventTitle: eventTitle, guestNumber: guestNumber, comment: comment, guests: guests, needKitchen: needKitchen, needTelevision: needTelevision, userDocID: widget.userDocID, userName: widget.userName, companionDocID: companionDocID, companionName: companionName, companionEmail: companionEmail,)));
      }
    }
  }





  bool textFieldIsArabic(String text) {
    if (text == '') {
      return true;
    }
    return intl.Bidi.detectRtlDirectionality(text);
  }



  @override
  Widget build(BuildContext context) {
    BoxDecoration unselectedGuestsBoxDecoration = BoxDecoration(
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

    BoxDecoration selectedGuestsBoxDecoration = BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFF699BF7), width: 3),
      shape: BoxShape.circle,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 75),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "نوعية اللقاء",
                        style: TextStyle(
                            fontFamily: "Amiri",
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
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
                    child: TextFormField(
                      textDirection: (textFieldIsArabic(eventTitle)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(eventTitle))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "مثال: مجلس تدارس",
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          eventTitle = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "عدد الأشخاص",
                        style: TextStyle(
                            fontFamily: "Amiri",
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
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
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      textDirection: TextDirection.ltr,
                      textAlign: numTextFieldDirection,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "...العدد",
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          if (value == '') {
                            numTextFieldDirection = TextAlign.right;
                            guestNumber = 0;
                          } else {
                            guestNumber = int.parse(value);
                            numTextFieldDirection = TextAlign.left;
                          }
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "الحضور",
                        style: TextStyle(
                            fontFamily: "Amiri",
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  SizedBox(
                    height: (guests == Guests.NotSelectedYet) ? 15 : 12.25,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              guests = Guests.Women;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: (guests == Guests.Women)
                                ? selectedGuestsBoxDecoration
                                : unselectedGuestsBoxDecoration,
                            child: Center(
                              child: Image.asset(
                                "assets/images/13.png",
                                height: 40,
                                width: 70,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              guests = Guests.Men;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: (guests == Guests.Men)
                                ? selectedGuestsBoxDecoration
                                : unselectedGuestsBoxDecoration,
                            child: Center(
                              child: Image.asset(
                                "assets/images/14.png",
                                height: 40,
                                width: 70,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              guests = Guests.Children;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: (guests == Guests.Children)
                                ? selectedGuestsBoxDecoration
                                : unselectedGuestsBoxDecoration,
                            child: Center(
                              child: Image.asset(
                                "assets/images/15.png",
                                height: 40,
                                width: 70,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: (guests == Guests.NotSelectedYet) ? 15 : 12.25,
                  ),

                  /// the direction of the toggles in all of these switches is inverted because we are in arabic
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: longReservation,
                          activeColor: checkBoxColor,
                          onChanged: (value){
                            setState(() {
                              longReservation = value!;
                            });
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
                          switchBorder: Border.all(
                              color: const Color(0xFF699BF7), width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !longReservation,
                          onToggle: (value) {
                            setState(() {
                              longReservation = !value;
                            });
                          },
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "لقاء مطول",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: needKitchen,
                          activeColor: checkBoxColor,
                          onChanged: (value){
                            setState(() {
                              needKitchen = value!;
                            });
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
                          switchBorder: Border.all(
                              color: const Color(0xFF699BF7), width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !needKitchen,
                          onToggle: (value) {
                            setState(() {
                              needKitchen = !value;
                            });
                          },
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "الحاجة إلى المطبخ",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: needTelevision,
                          activeColor: checkBoxColor,
                          onChanged: (value){
                            setState(() {
                              needTelevision = value!;
                            });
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
                          switchBorder: Border.all(
                              color: const Color(0xFF699BF7), width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !needTelevision,
                          onToggle: (value) {
                            setState(() {
                              needTelevision = !value;
                            });
                          },
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "الحاجة إلى شاشة العرض",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),

                  ///end of section of the switches
                  const SizedBox(height: 15),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "تعليق",
                        style: TextStyle(
                            fontFamily: "Amiri",
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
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
                    child: TextFormField(
                      minLines: 4,
                      maxLines: 4,
                      textDirection: (textFieldIsArabic(comment)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(comment))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "...معلومات إضافية حول الموعد",
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          comment = value;
                        });
                      },
                    ),
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "المرافق",
                        style: TextStyle(
                            fontFamily: "Amiri",
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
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
                    child: TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      textDirection: (textFieldIsArabic(companionEmail)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(companionEmail))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Example : prénom.nom@samae.ma",
                        hintStyle: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.w300),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          companionEmail = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const SizedBox(height: 40),
                      Expanded(
                          child: Text(
                        inputWarningMessage,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontFamily: "Amiri",
                            color: Colors.red,
                            fontSize: 15),
                      ))
                    ],
                  ),
                  GestureDetector(
                    onTap: userClickedOnNext,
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
                            'التالي',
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
                  const SizedBox(height: 35),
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
                    "حجز موعد",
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
