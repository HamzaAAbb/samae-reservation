import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:untitled/screens/admin_users/user_management/create_new_user_screen.dart';
import 'package:untitled/screens/admin_users/user_management/processing_screen.dart';
import 'package:untitled/utilities/administration/user_management/user_information.dart';
import 'package:intl/intl.dart' as intl;
import 'package:cloud_functions/cloud_functions.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/networking/admin-side/user-management.dart';

class UpdateExistingUserScreen extends StatefulWidget {
  const UpdateExistingUserScreen({
    super.key,
    required this.user,
    required this.docID,
});
  final UserInformation user;
  final String docID;

  @override
  State<UpdateExistingUserScreen> createState() => _UpdateExistingUserScreenState();
}


class _UpdateExistingUserScreenState extends State<UpdateExistingUserScreen> {


  void userClickedOnNext() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => ProcessingScreenUserUpdate(userStatus: (widget.user.isAdmin)? UserStatus.Admin : UserStatus.Regular, userGender: (widget.user.gender)? Gender.Woman : Gender.Man, accountActivated: widget.user.accountActivated, phoneNumber: widget.user.phoneNumber, email: widget.user.email.trim(), fullName: widget.user.fullName, password: password, docId: widget.docID, needToChangePassword: widget.user.needToChangePassword,)));
  }


  bool textFieldIsArabic(String text) {
    if (text == '') {
      return true;
    }
    return intl.Bidi.detectRtlDirectionality(text);
  }

  String password = '';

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
                              (widget.user.gender)? "assets/images/27.png" : "assets/images/26.png",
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
                    child: TextFormField(
                      textDirection: (textFieldIsArabic(widget.user.fullName)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(widget.user.fullName))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.edit),
                        suffixIcon: const Icon(Icons.person_2_outlined),
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                        border: InputBorder.none,
                        hintText: widget.user.fullName,
                        hintStyle: const TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          widget.user.fullName = value;
                        });
                      },
                    ),
                  ),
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
                    child: TextFormField(
                      keyboardType: TextInputType.phone,
                      textDirection: (textFieldIsArabic(widget.user.phoneNumber)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: TextAlign.right,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.edit),
                        suffixIcon: const Icon(Icons.phone),
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                        border: InputBorder.none,
                        hintText: widget.user.phoneNumber,
                        hintStyle: const TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          widget.user.phoneNumber = value;
                        });
                      },
                    ),
                  ),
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
                          widget.user.email,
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
                    child: TextFormField(
                      textDirection: (textFieldIsArabic(password)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(password))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.edit),
                        suffixIcon: Icon(Icons.lock_outline),
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                        border: InputBorder.none,
                        hintText: "كلمة المرور",
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          password = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: widget.user.accountActivated,
                          activeColor: checkBoxColor,
                          splashRadius: 0,
                          onChanged: (value){
                            setState(() {
                              widget.user.accountActivated = !widget.user.accountActivated;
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
                          switchBorder: Border.all(color: const Color(0xFF699BF7),width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !widget.user.accountActivated,
                          onToggle: (value) {
                            setState(() {
                              widget.user.accountActivated = !value;
                            });
                          },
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
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  widget.user.isAdmin = true;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: (widget.user.isAdmin)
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
                            const Text('مسؤول',
                            style: TextStyle(
                              fontFamily: "Amiri",
                              fontWeight: FontWeight.bold
                            ),
                            )
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  widget.user.isAdmin = false;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: (!widget.user.isAdmin)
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
                            const Text(
                              "مستخدم",
                              style: TextStyle(
                                  fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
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
                          onTap: userClickedOnNext,
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 25),
                            padding: const EdgeInsets.symmetric(vertical: 12.5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: const Color(0xFF001645),
                            ),
                            child: const Text(
                              'تأكيد',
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
                    'تسيير الحساب',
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

