import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:intl/intl.dart' as intl;
import 'package:untitled/screens/admin_users/user_management/processing_screen.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/networking/admin-side/user-management.dart';
import 'package:email_validator/email_validator.dart';

//todo add input validation from client side
class CreateNewUserScreen extends StatefulWidget {
  const CreateNewUserScreen({super.key});

  @override
  State<CreateNewUserScreen> createState() => _CreateNewUserScreenState();
}

enum Gender { Man, Woman, NotSelectedYet }

enum UserStatus { Regular, Admin, NotSelectedYet }

class _CreateNewUserScreenState extends State<CreateNewUserScreen> {
  Gender userGender = Gender.NotSelectedYet;
  String fullName = '';
  String phoneNumber = '';
  String email = '';
  String password = '';
  bool accountActivated = true;
  UserStatus userStatus = UserStatus.NotSelectedYet;



  bool textFieldIsArabic(String text) {
    if (text == '') {
      return true;
    }
    return intl.Bidi.detectRtlDirectionality(text);
  }

  String _inputWarningMessage = '';

  bool _checkInput(){

    if (userGender == Gender.NotSelectedYet) {
      setState(() {
        _inputWarningMessage = 'المرجو اختيار جنس المستخدم(ة)';
      });
      return false;
    }

    if (fullName == '') {
      setState(() {
        _inputWarningMessage = 'المرجو ملء خانة الاسم';
      });
      return false;
    }

    if (phoneNumber == ''){
      setState(() {
        _inputWarningMessage = 'المرجو ملء خانة رقم الهاتف';
      });
      return false;
    }

    if (email == ''){
      setState(() {
        _inputWarningMessage = 'المرجو ملء خانة البريد الالكتروني';
      });
      return false;
    }

    if (!EmailValidator.validate(email)){
      setState(() {
        _inputWarningMessage = 'صيغة البريد الاكتروني غير صحيحة';
      });
      return false;
    }

    if (password.length < 8){
      setState(() {
        _inputWarningMessage = 'كلمة المرور يجب أن تتوفر على 8 عناصر على الأقل';
      });
      return false;
    }

    if (userStatus == UserStatus.NotSelectedYet){
      setState(() {
        _inputWarningMessage = 'المرجو اختيار طبيعة الحساب الجديد';
      });
      return false;
    }



    return true;
  }

/*
  Future userClickedOnConfirm1() async {
    if (inputIsValid()) {
      try {
        await UserBackendManagement.createUserWithCloudFunction(
            email.trim().toLowerCase(), password);
      } catch (e) {
        warningMessage = (UserBackendManagement
                    .warningMessageFromUserCreationErrorMessage[e] !=
                null)
            ? UserBackendManagement
                .warningMessageFromUserCreationErrorMessage[e]!
            : 'unknown error';
        showErrorMessage();
        return;
      }
      try {
        await UserBackendManagement.storeUserData(
          userGender != Gender.Man,
          fullName,
          phoneNumber,
          email.trim().toLowerCase(),
          password,
          accountActivated,
          userStatus == UserStatus.Admin,
          Timestamp.now(),
        );
      } catch (e) {
        print(e);
        return;
      }
      if (mounted) Navigator.pop(context);
    }
  }
*/
  void userClickedOnConfirm() {
    setState(() {
      _inputWarningMessage = '';
    });
    if (_checkInput()){
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProcessingScreenUserCreation(
            userStatus: userStatus,
            userGender: userGender,
            accountActivated: accountActivated,
            phoneNumber: phoneNumber,
            email: email,
            fullName: fullName,
            password: password,
          ),
        ),
      );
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
                  SizedBox(
                    height: (userGender == Gender.NotSelectedYet) ? 90 : 87.25,
                  ),
                  Row(
                    children: [
                      SizedBox(width: width * 0.15),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              userGender = Gender.Woman;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: (userGender == Gender.Woman)
                                ? selectedGenderBoxDecoration
                                : unselectedGenderBoxDecoration,
                            child: Center(
                              child: Image.asset(
                                "assets/images/27.png",
                                height: 50,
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
                              userGender = Gender.Man;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: (userGender == Gender.Man)
                                ? selectedGenderBoxDecoration
                                : unselectedGenderBoxDecoration,
                            child: Center(
                              child: Image.asset(
                                "assets/images/26.png",
                                height: 50,
                                width: 70,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: width * 0.15),
                    ],
                  ),
                  SizedBox(
                    height: (userGender == Gender.NotSelectedYet) ? 15 : 12.25,
                  ),
                  Container(
                    padding: const EdgeInsets.only(left: 15),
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
                      textDirection: (textFieldIsArabic(fullName)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(fullName))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.person_2_outlined),
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                        border: InputBorder.none,
                        hintText: "الاسم الكامل",
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          fullName = value;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: innerPadding),
                  Container(
                    padding: const EdgeInsets.only(left: 15),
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
                      textDirection: (textFieldIsArabic(phoneNumber)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: TextAlign.right,
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.phone),
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                        border: InputBorder.none,
                        hintText: "رقم الهاتف",
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          phoneNumber = value;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: innerPadding),
                  Container(
                    padding: const EdgeInsets.only(left: 15),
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
                      textDirection: (textFieldIsArabic(email)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(email))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.email_outlined),
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                        border: InputBorder.none,
                        hintText: "fname.lname@samae.ma",
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          email = value;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: innerPadding),
                  Container(
                    padding: const EdgeInsets.only(left: 15),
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
                          value: accountActivated,
                          activeColor: checkBoxColor,
                          onChanged: (value){
                            setState(() {
                              accountActivated = value!;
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
                          value: !accountActivated,
                          onToggle: (value) {
                            setState(() {
                              accountActivated = !value;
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
                  SizedBox(
                    height:
                        (userStatus == UserStatus.NotSelectedYet) ? 15 : 12.25,
                  ),
                  Row(
                    children: [
                      SizedBox(width: width * 0.15),
                      Expanded(
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  userStatus = UserStatus.Admin;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: (userStatus == UserStatus.Admin)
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
                            const Text(
                              'مسؤول',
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
                                  userStatus = UserStatus.Regular;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: (userStatus == UserStatus.Regular)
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
                  SizedBox(
                    height:
                        (userStatus == UserStatus.NotSelectedYet) ? 20 : 17.25,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      Text(
                        _inputWarningMessage,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 15,
                          fontFamily: "Amiri"
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: userClickedOnConfirm,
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
                    'إنشاء حساب جديد',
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
