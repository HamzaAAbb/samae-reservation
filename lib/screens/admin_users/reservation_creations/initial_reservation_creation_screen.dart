import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:untitled/screens/admin_users/reservation_creations/second_screen_long_reservation_screation.dart';
import 'package:untitled/screens/admin_users/reservation_creations/second_screen_short_reservation_creation.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/networking/reservation_management/reservation_creation.dart';
import 'package:intl/intl.dart' as intl;

class InitialReservationCreationScreen extends StatefulWidget {
  const InitialReservationCreationScreen(
      {super.key, required this.listOfReservationInformation});
  final List<ReservationInformation> listOfReservationInformation;

  @override
  State<InitialReservationCreationScreen> createState() =>
      _InitialReservationCreationScreenState();
}

class _InitialReservationCreationScreenState
    extends State<InitialReservationCreationScreen> {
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
  bool userEmailIsValid = false;
  String userDocID = '';
  String userName = '';
  String userEmail = '';

  String companionName = '';
  String companionDocID = '';

  Future<bool> checkInput() async {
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

    await testUserEmailExist();
    if (!userEmailIsValid) {
      setState(() {
        inputWarningMessage = (userEmail != '')
            ? ' البريد الإلكتروني لصاحب(ة) الطلب لا يوافق أحد مستخدمي التطبيق، المرجو التحقق من صحته'
            : 'المرجو ملء خانة البريد الإلكتروني لصاحب(ة) الطلب ';
      });
      return false;
    }

    await testCompanionEmailExist();
    if (!companionEmailIsValid) {
      setState(() {
        inputWarningMessage =
            ' البريد الإلكتروني للمرافق(ة) لا يوافق أحد مستخدمي التطبيق، المرجو التحقق من صحته';
      });
      return false;
    }
    return true;
  }

  Future testCompanionEmailExist() async {
    if (companionEmail == '') {
      setState(() {
        companionEmailIsValid = true;
      });
      return;
    }
    final data = await ReservationCreation.userWithEmailExists(companionEmail);
    bool result = data['userExists'] as bool;
    setState(() {
      companionEmailIsValid = result;
      companionDocID = data['docID'];
      companionName = data['name'];
    });
  }

  Future testUserEmailExist() async {
    if (userEmail == '') {
      setState(() {
        userEmailIsValid = false;
      });
      return;
    }
    final data = await ReservationCreation.userWithEmailExists(userEmail);
    bool result = data['userExists'] as bool;
    setState(() {
      userEmailIsValid = result;
      userDocID = data['docID'];
      userName = data['name'];
    });
  }

  Future userClickedOnNext() async {
    setState(() {
      inputWarningMessage = '';
      companionEmailIsValid = false;
    });
    if (await checkInput()) {
      if (longReservation) {
        if (mounted) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => SecondScreenLongReservationCreation(
                        eventTitle: eventTitle,
                        guestNumber: guestNumber,
                        comment: comment,
                        guests: guests,
                        needKitchen: needKitchen,
                        needTelevision: needTelevision,
                        userDocID: userDocID,
                        userName: userName,
                        companionDocID: companionDocID,
                        companionName: companionName,
                        listOfReservationInformation:
                            widget.listOfReservationInformation,
                    companionEmail: companionEmail,
                    userEmail: userEmail,
                      )));
        }
      } else {
        if (mounted) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => SecondScreenShortReservationCreation(
                        eventTitle: eventTitle,
                        guestNumber: guestNumber,
                        comment: comment,
                        guests: guests,
                        needKitchen: needKitchen,
                        needTelevision: needTelevision,
                        userDocID: userDocID,
                        userName: userName,
                        companionDocID: companionDocID,
                        companionName: companionName,
                        listOfReservationInformation: widget.listOfReservationInformation,
                    companionEmail: companionEmail,
                    userEmail: userEmail,
                      )));
        }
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
                        "صاحب(ة) الطلب",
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
                      textDirection: (textFieldIsArabic(userEmail)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(userEmail))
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
                          userEmail = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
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
