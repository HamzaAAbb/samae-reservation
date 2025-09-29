import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled/screens/failing_message_screen.dart';
import 'package:untitled/screens/update_password_screen.dart';
import 'package:untitled/utilities/networking/login_management.dart';
import 'package:untitled/screens/admin_users/main_screens/main_page.dart' as admin_user;
import 'package:untitled/screens/regular_users/main_screens/main_page.dart' as regular_user;
import 'package:untitled/utilities/notifications/notifications-api.dart';

class PreprocessingLoginScreen extends StatefulWidget {
  const PreprocessingLoginScreen({super.key, required this.email, required this.password});
  final String email;
  final String password;

  @override
  State<PreprocessingLoginScreen> createState() => _PreprocessingLoginScreenState();
}

class _PreprocessingLoginScreenState extends State<PreprocessingLoginScreen> with SingleTickerProviderStateMixin{
  late AnimationController _controller;
  late Animation _animation;


  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.ease);
    _controller.forward();
    _controller.addListener((){
      setState(() {
        // ....
      });
    });
    nextPage();
  }


  void showErrorMessage(String message, bool canNavigateToPreviousPage) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => FailingMessageScreen(errorMessage: message, canNavigateToPreviousPage: canNavigateToPreviousPage,)));
  }

  Future<void> nextPage() async {
    Future.delayed(const Duration(milliseconds: 100), () async {
      try {
        await FirebaseAuth.instance
            .signInWithEmailAndPassword(email: widget.email.trim(), password: widget.password.trim());
        Map<String, dynamic> userInfo = await LoginManagement.userLoggingInformation(widget.email.trim());
        bool needToChangePassword = userInfo['userData']["needToChangePassword"]!;
        bool isAdmin = userInfo['userData']["userIsAdmin"]!;
        bool accountIsActivated = userInfo['userData']["accountIsActivated"]!;
        if (!accountIsActivated) {
          showErrorMessage('حسابك غير مفعل، المرجو التواصل مع مسير التطبيق', false);
        }
        else if (needToChangePassword){
          if (mounted) {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => UpdatePasswordScreen(email: widget.email.trim()))
            );
          }
        } else {
          await NotificationsApi.storeTokenForUsers(widget.email);
          if (mounted) {
            if (isAdmin) {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) => admin_user.MainPage(userInfo: userInfo)),
                    (Route<dynamic> route) => false,
              );
            } else {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) => regular_user.MainPage(userInfo: userInfo,)),
                    (Route<dynamic> route) => false,
              );
            }
          }
        }
      } on FirebaseAuthException catch (e) {
        if (e.code == 'invalid-credential') {
          showErrorMessage('يوجد خطء في البريد الإلكتروني أو كلمة المرور', true);
        } else {
          showErrorMessage('حدث خطء، المرجو إعادة المحاولة', true);
        }
      } catch (e) {
        showErrorMessage('حدث خطء، المرجو إعادة المحاولة', true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/21.png",
                width: width * 0.7,
              ),
              const SizedBox(height: 30),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "جار ولوج الحساب",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "Amiri",
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7.5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 195,
                    child:LinearProgressIndicator(
                      color: const Color(0xFF01184B),
                      value: _animation.value * 0.97,
                      semanticsLabel: 'Linear progress indicator',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


