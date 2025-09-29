import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled/screens/regular_users/main_screens/main_page.dart' as regular_user;
import 'package:untitled/screens/no_internet_warning_screen.dart';
import 'package:untitled/screens/update_password_screen.dart';
import 'package:untitled/screens/welcome_screen.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:untitled/screens/admin_users/main_screens/main_page.dart' as admin_user;
import 'package:untitled/utilities/networking/login_management.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:untitled/utilities/notifications/notifications-api.dart';

class InitialLoadingScreen extends StatefulWidget {
  const InitialLoadingScreen({super.key});

  @override
  State<InitialLoadingScreen> createState() => _InitialLoadingScreenState();
}

class _InitialLoadingScreenState extends State<InitialLoadingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.ease);
    _controller.forward();
    _controller.addListener(() {
      setState(() {
        // ....
      });
    });
    checkInternetConnexion();
    nextPage();
  }



  Future checkInternetConnexion() async {
    Future.delayed(const Duration(milliseconds: 300), () async{
      bool result = await InternetConnectionChecker().hasConnection;
      if (!result && mounted) {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => const NoInternetWarningScreen()));
      }
    });
  }

  Future nextPage() async {
    Future.delayed(const Duration(seconds: 1), () async {
      checkInternetConnexion();
      await NotificationsApi.getPermissions();
      final authInstance = FirebaseAuth.instance;
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Scaffold(
              body: StreamBuilder<User?>(
                stream: authInstance.authStateChanges(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    User user = FirebaseAuth.instance.currentUser!;
                    return TempWidget(email: user.email!);
                  } else {
                    return const WelcomeScreen();
                  }
                },
              ),
            ),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 33, 105, 248),
        body: Container(
          width: width * 1,
          height: height * 1,
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                Color.fromARGB(255, 33, 105, 248),
                Color.fromARGB(255, 28, 91, 216),
                Color.fromARGB(255, 22, 73, 173),
                Color.fromARGB(255, 18, 58, 138),
              ])),
          child: Center(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Samae e-reservation",
                style: TextStyle(
                    fontSize: 21,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 15,
              ),
              SizedBox(
                width: 195,
                child: LinearProgressIndicator(
                  color: Colors.white,
                  value: _animation.value * 0.97,
                  semanticsLabel: 'Linear progress indicator',
                ),
              ),
            ],
          )),
        ));
  }
}



class TempWidget extends StatefulWidget {
  const TempWidget({super.key, required this.email});
  final String email;

  @override
  State<TempWidget> createState() => _TempWidgetState();
}

class _TempWidgetState extends State<TempWidget> {


  Future getToNextScreen() async{
    Map<String, dynamic> userInfo = await LoginManagement.userLoggingInformation(widget.email);
    bool needToChangePassword = userInfo['userData']["needToChangePassword"]!;
    bool isAdmin = userInfo['userData']["userIsAdmin"]!;
    bool accountIsActivated = userInfo['userData']["accountIsActivated"]!;
    if (!accountIsActivated) {
      FirebaseAuth.instance.signOut();
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const WelcomeScreen(),
          ),
        );
      }
    }
    else if (needToChangePassword){
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => UpdatePasswordScreen(email: widget.email)),
              (Route<dynamic> route) => false,
        );
      }
    } else {
      await NotificationsApi.storeTokenForUsers(widget.email);
      if (mounted) {
        if (isAdmin) {
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (context) => admin_user.MainPage(userInfo: userInfo,)),
                (Route<dynamic> route) => false,);
        } else {
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (context) => regular_user.MainPage(userInfo: userInfo,)),
                (Route<dynamic> route) => false,);
        }
      }
    }
  }

  @override
  void initState() {
    super.initState();
    try {
      getToNextScreen();
    } catch(e) {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const WelcomeScreen()));
    }
  }


  @override
  Widget build(BuildContext context) {
    return const Scaffold(backgroundColor: Colors.white,
    body: Center(
      child: SpinKitFadingCircle(
        color: Color(0xFF699BF7),
        size: 60,
      ),
    ),);
  }
}
