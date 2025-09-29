import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled/screens/failing_message_screen.dart';
import 'package:untitled/screens/welcome_screen.dart';
import 'package:untitled/utilities/networking/admin-side/user-management.dart';
import 'package:untitled/utilities/networking/login_management.dart';



class PreprocessingUpdatePasswordScreen extends StatefulWidget {
  const PreprocessingUpdatePasswordScreen({
    super.key,
    required this.email,
    required this.password,
});
  final String email;
  final String password;

  @override
  State<PreprocessingUpdatePasswordScreen> createState() => _PreprocessingUpdatePasswordScreenState();
}

class _PreprocessingUpdatePasswordScreenState extends State<PreprocessingUpdatePasswordScreen> with SingleTickerProviderStateMixin {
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

  void showErrorMessage(String message) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => FailingMessageScreen(errorMessage: message, canNavigateToPreviousPage: true,)));
  }

  Future<void> nextPage() async {
    Future.delayed(const Duration(milliseconds: 100), () async {
      try {
        await UserBackendManagement.updatePassword(widget.email, widget.password);
        try {
          await LoginManagement.changeNeedToChangePasswordValue(widget.email, false);
        } catch (e) {
          //todo handle later errors
        }
      } catch (e) {
        showErrorMessage(UserBackendManagement.handleFirebaseException(e));
        return;
      }

      await FirebaseAuth.instance.signOut();
      if (mounted) {
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const WelcomeScreen()));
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
                    "جار تحديث كلمة المرور",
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
