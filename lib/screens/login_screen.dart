import 'package:flutter/material.dart';
import 'package:untitled/screens/preprocessing_login_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _email = '';
  String _password = '';
  bool _passwordIsVisible = false;
  String errorMessage = '';

  Future login() async {
    setState(() {
      errorMessage = '';
    });
    //todo handle input validation
    /*
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: _email.trim(), password: _password.trim());
      Map<int, bool> userInfo = await LoginManagement.userLoggingInformation(_email.trim());
      bool needToChangePassword = userInfo[1]!;
      bool isAdmin = userInfo[2]!;
      if (needToChangePassword){
        if (mounted) {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => UpdatePasswordScreen(email: _email.trim()))
          );
        }
      } else {
        if (mounted) {
          if (isAdmin) {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => const admin_user.MainPage()));
          } else {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => const regular_user.MainPage()));
          }
        }
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        if (e.code == 'invalid-credential') {
          errorMessage = 'Wrong email or password.';
        } else {
          errorMessage = 'Error, try again';
        }
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Error, try again';
      });
    }*/
    Navigator.push(context, MaterialPageRoute(builder: (context) => PreprocessingLoginScreen(email: _email.trim(), password: _password)));
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: height * 0.11),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/3.png",
                  ),
                ],
              ),
              SizedBox(height: height * 0.12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          'تسجيل الدخول',
                          style: TextStyle(
                              fontFamily: 'Amiri',
                              fontWeight: FontWeight.bold,
                              fontSize: 25),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  SingleChildScrollView(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: const Color(0xFF0172B2),
                      ),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 7.5),
                      child: TextFormField(
                        textAlign: TextAlign.right,
                        keyboardType: TextInputType.emailAddress,
                        cursorColor: Colors.white,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                        decoration: const InputDecoration(
                          hintText: "اسم المستخدم",
                          hintStyle: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Amiri',
                              fontWeight: FontWeight.w100),
                          suffixIcon: Icon(
                            Icons.person_outline_rounded,
                            color: Colors.white,
                          ),
                          border: InputBorder.none,
                        ),
                        onChanged: (String value) {
                          setState(() {
                            _email = value;
                          });
                        },
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(17),
                      color: const Color(0xFF0172B2),
                    ),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 7.5),
                    child: TextFormField(
                      textAlign: TextAlign.right,
                      obscureText: !_passwordIsVisible,
                      cursorColor: Colors.white,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: "كلمة المرور",
                        hintStyle: const TextStyle(
                            color: Colors.white,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                        prefixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              _passwordIsVisible = !_passwordIsVisible;
                            });
                          },
                          child: _passwordIsVisible
                              ? const Icon(Icons.visibility,
                                  color: Colors.white)
                              : const Icon(
                                  Icons.visibility_off,
                                  color: Colors.white,
                                ),
                        ),
                        suffixIcon: const Icon(
                          Icons.lock_outline_rounded,
                          color: Colors.white,
                        ),
                        border: InputBorder.none,
                      ),
                      onChanged: (String value) {
                        setState(() {
                          _password = value;
                        });
                      },
                    ),
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'نسيت كلمة المرور',
                        style: TextStyle(
                            fontFamily: 'Amiri',
                            //fontWeight: FontWeight.bold,
                            fontSize: 21),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(width: 20),
                    ],
                  ),
                  const SizedBox(height: 30),
                  if (errorMessage != '')
                    Text(
                      errorMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, color: Colors.red),
                    )
                  else
                    const SizedBox(height: 23),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            login();
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage("assets/images/4.png"),
                                    fit: BoxFit.fill)),
                            child: const Text(
                              'التالي',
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
                ],
              ),
              const SizedBox(height: 40)
            ],
          ),
        ),
      ),
    );
  }
}

