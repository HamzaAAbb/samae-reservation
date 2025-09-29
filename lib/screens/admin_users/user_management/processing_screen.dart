import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/main_screens/main_page.dart';
import 'package:untitled/screens/admin_users/user_management/create_new_user_screen.dart';
import 'package:untitled/screens/failing_message_screen.dart';
import 'package:untitled/utilities/networking/admin-side/user-management.dart';


class ProcessingScreenUserCreation extends StatefulWidget {
  const ProcessingScreenUserCreation({
    super.key,
    required this.userStatus,
    required this.userGender,
    required this.accountActivated,
    required this.phoneNumber,
    required this.email,
    required this.fullName,
    required this.password,
});

  final Gender userGender;
  final String fullName;
  final String phoneNumber;
  final String email;
  final String password;
  final bool accountActivated;
  final UserStatus userStatus;



  @override
  State<ProcessingScreenUserCreation> createState() => _ProcessingScreenUserCreationState();
}

class _ProcessingScreenUserCreationState extends State<ProcessingScreenUserCreation> with SingleTickerProviderStateMixin{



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

  // todo change the way to show error messages like with login creens
  /*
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
  }*/

  void showErrorMessage(String message){
    Navigator.push(context, MaterialPageRoute(builder: (context) => FailingMessageScreen(errorMessage: message, canNavigateToPreviousPage: true)));
  }

  String warningMessage = '';

  Future<void> nextPage() async {
    Future.delayed(const Duration(milliseconds: 100), () async {
      try {
        await UserBackendManagement.createUserWithCloudFunction(
            widget.email.trim().toLowerCase(), widget.password);
      } catch (e) {
        warningMessage = (UserBackendManagement
            .warningMessageFromUserCreationErrorMessage[e] !=
            null)
            ? UserBackendManagement
            .warningMessageFromUserCreationErrorMessage[e]!
            : 'حدث خطء، المرجو إعادة المحاولة';
        showErrorMessage(warningMessage);
        return;
      }
      try {
        await UserBackendManagement.storeUserDataForFirstTime(
          widget.userGender != Gender.Man,
          widget.fullName,
          widget.phoneNumber,
          widget.email.trim().toLowerCase(),
          widget.password,
          widget.accountActivated,
          widget.userStatus == UserStatus.Admin,
          Timestamp.now(),
        );
      } catch (e) {
        showErrorMessage('حدث خطء، المرجو إعادة المحاولة');
        return;
      }
      if (mounted) {
        /*
        Navigator.pushReplacement(
        context,
        //todo handle passing data here
        MaterialPageRoute(builder: (context) => const MainPage(initialPage: 4, userIDAndData: {},)),
      );*/
        Navigator.pop(context);
        Navigator.pop(context);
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
                    "جار إنشاء الحساب",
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





class ProcessingScreenUserUpdate extends StatefulWidget {
  ProcessingScreenUserUpdate({
    super.key,
    required this.userStatus,
    required this.userGender,
    required this.accountActivated,
    required this.phoneNumber,
    required this.email,
    required this.fullName,
    required this.password,
    required this.docId,
    required this.needToChangePassword
  });

  final Gender userGender;
  final String fullName;
  final String phoneNumber;
  final String email;
  final String password;
  final bool accountActivated;
  final UserStatus userStatus;
  final String docId;
  bool needToChangePassword;

  @override
  State<ProcessingScreenUserUpdate> createState() => _ProcessingScreenUserUpdateState();
}

class _ProcessingScreenUserUpdateState extends State<ProcessingScreenUserUpdate> with SingleTickerProviderStateMixin{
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

  /*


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


   */

  void showErrorMessage(String message){
    Navigator.push(context, MaterialPageRoute(builder: (context) => FailingMessageScreen(errorMessage: message, canNavigateToPreviousPage: true)));
  }
  String warningMessage = '';

  Future<void> nextPage() async {
    Future.delayed(const Duration(milliseconds: 100), () async {
      if (widget.password != ''){
        try {
          await UserBackendManagement.updatePassword(widget.email, widget.password);
          widget.needToChangePassword = true;
        } catch (e) {
          showErrorMessage('حدث خطء، المرجو إعادة المحاولة');
          return;
        }
      }
      try {
        await UserBackendManagement.updateUserData(
          widget.userGender != Gender.Man,
          widget.fullName,
          widget.phoneNumber,
          widget.email.trim().toLowerCase(),
          widget.password,
          widget.accountActivated,
          widget.userStatus == UserStatus.Admin,
          Timestamp.now(),
          widget.docId,
          widget.needToChangePassword
        );
      } catch (e) {
        showErrorMessage('حدث خطء، المرجو إعادة المحاولة');
        return;
      }
      if (mounted) {
        Navigator.pop(context);
        Navigator.pop(context);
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
                    "جار تحديث الحساب",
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

