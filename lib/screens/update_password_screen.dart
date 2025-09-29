import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:untitled/screens/preprocessing_update_password_screen.dart';
import 'package:untitled/screens/welcome_screen.dart';
import 'package:untitled/utilities/networking/admin-side/user-management.dart';
import 'package:untitled/utilities/networking/login_management.dart';

class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key, required this.email});
  final String email;

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  String _password = '';
  String _confirmPassword = '';
  bool _passwordIsVisible = false;
  String _warningMessage = '';
  String warningMessageInCaseOfError = '';
  bool textFieldIsArabic(String text) {
    if (text == '') {
      return true;
    }
    return intl.Bidi.detectRtlDirectionality(text);
  }

  void showErrorMessage(String message) {
    showDialog(context: context, builder: (context){
      return Container(
        height: MediaQuery.of(context).size.height * 0.35,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Container(
                  color: Colors.deepPurpleAccent,
                  padding: const EdgeInsets.all(10),
                  child: const Text(
                    'رجوع',
                    style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Amiri",
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              )],
            ),
          ],
        ),
      );
    });
  }


  bool inputIsValid() {
    if (_password != _confirmPassword){
      setState(() {
        _warningMessage = 'كلمة المرور و تأكيدها لا ينطبقان';
      });
      return false;
    }
    if (_password.length < 8) {
      setState(() {
        _warningMessage = 'كلمة المرور يجب أن تحتوي على 8 عناصر على الأقل';
      });
      return false;
    }
    return true;
  }

  Future userClickedOnUpdate() async{
    setState(() {
      _warningMessage = '';
    });

    if (inputIsValid()) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => PreprocessingUpdatePasswordScreen(email: widget.email, password: _password)));
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      'تحديث كلمة المرور',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Amiri',
                          fontSize: 24,
                          fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
              SizedBox(height: height * 0.07),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/31.png',
                    width: width * 0.7,
                  ),
                ],
              ),
              SizedBox(height: height * 0.05),
              const Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                          child: Text(
                        'لتفعيل حسابكم يرجى تحديث كلمة المرور',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Amiri', fontSize: 16),
                      )),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                          child: Text(
                        'الأولية',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Amiri', fontSize: 16),
                      )),
                    ],
                  ),
                ],
              ),
              SizedBox(height: height * 0.05),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border:
                        Border.all(color: const Color(0xFF0172B2), width: 2)),
                child: TextFormField(
                  obscureText: !_passwordIsVisible,
                  textDirection: (textFieldIsArabic(_password)
                      ? TextDirection.rtl
                      : TextDirection.ltr),
                  textAlign: (textFieldIsArabic(_password))
                      ? TextAlign.right
                      : TextAlign.left,
                  decoration: InputDecoration(
                    prefixIcon: GestureDetector(
                      onTap: (){
                        setState(() {
                          _passwordIsVisible = !_passwordIsVisible;
                        });
                      },
                      child: (_passwordIsVisible)
                          ? const Icon(
                              Icons.visibility,
                              color: Color(0xFF699BF7),
                            )
                          : const Icon(
                              Icons.visibility_off,
                              color: Color(0xFF699BF7),
                            ),
                    ),
                    suffixIcon: const Icon(Icons.lock_outline, color: Color(0xFF699BF7),),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    border: InputBorder.none,
                    hintText: "كلمة المرور",
                    hintStyle: const TextStyle(
                      color: Color(0xFF699BF7),
                      fontFamily: 'Amiri',
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                  onChanged: (String value) {
                    setState(() {
                      _password = value;
                    });
                  },
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border:
                    Border.all(color: const Color(0xFF0172B2), width: 2)),
                child: TextFormField(
                  obscureText: !_passwordIsVisible,
                  textDirection: (textFieldIsArabic(_confirmPassword)
                      ? TextDirection.rtl
                      : TextDirection.ltr),
                  textAlign: (textFieldIsArabic(_confirmPassword))
                      ? TextAlign.right
                      : TextAlign.left,
                  decoration: InputDecoration(
                    prefixIcon: GestureDetector(
                      onTap: (){
                        setState(() {
                          _passwordIsVisible = !_passwordIsVisible;
                        });
                      },
                      child: (_passwordIsVisible)
                          ? const Icon(
                        Icons.visibility,
                        color: Color(0xFF699BF7),
                      )
                          : const Icon(
                        Icons.visibility_off,
                        color: Color(0xFF699BF7),
                      ),
                    ),
                    suffixIcon: const Icon(Icons.lock_outline, color: Color(0xFF699BF7),),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    border: InputBorder.none,
                    hintText: "تأكيد كلمة المرور",
                    hintStyle: const TextStyle(
                      color: Color(0xFF699BF7),
                      fontFamily: 'Amiri',
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                  onChanged: (String value) {
                    setState(() {
                      _confirmPassword = value;
                    });
                  },
                ),
              ),
              SizedBox(height: height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 40),
                  Expanded(child: Text(
                    _warningMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                    ),
                  ))
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: userClickedOnUpdate,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 25),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage("assets/images/4.png"),
                                fit: BoxFit.fill)),
                        child: const Text(
                          'تحديث',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Amiri',
                            fontSize: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
