import 'package:flutter/material.dart';
import 'package:untitled/screens/regular_users/creating_reservation_screens/confirmation_screen.dart';
import 'package:untitled/utilities/networking/reservation_management/reservation_creation.dart';
import 'package:untitled/utilities/notifications/notifications-api.dart';

class LoadingScreenUtilities extends StatefulWidget {
  const LoadingScreenUtilities(
      {super.key,
      required this.title,
      required this.finishDateTime,
      required this.startDateTime,
      required this.docId,
      required this.description,
      required this.userName,
        required this.demandAccepted,
        this.adminMadeTheReservation = false,
        required this.email,
      });
  final String docId;
  final DateTime startDateTime;
  final DateTime finishDateTime;
  final String title;
  final String description;
  final String userName;
  final bool demandAccepted;
  final bool adminMadeTheReservation;
  final String email;

  @override
  State<LoadingScreenUtilities> createState() => _LoadingScreenUtilitiesState();
}

class _LoadingScreenUtilitiesState extends State<LoadingScreenUtilities>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.ease);
    _controller.forward();
    _controller.addListener(() {
      setState(() {
        // ....
      });
    });
    _nextPage();
  }

  void _goToConfirmationPage() {
    if (mounted) {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => const ConfirmationScreen(goBackManyTimes: 4,)));
    }
  }
  
  Future<void> _nextPage() async {
    Future.delayed(const Duration(milliseconds: 100), () async {
      try {
        await ReservationCreation.createUtilityReservation(
            widget.docId,
            widget.title,
            widget.startDateTime,
            widget.finishDateTime,
            widget.description,
            widget.userName,
            widget.demandAccepted,
          widget.email
          );
        if (!widget.adminMadeTheReservation){
          await NotificationsApi.sendNotificationForAdmins(NotificationObject.newUtilityReservationPending());
        } else {
          await NotificationsApi.sendNotifications(widget.email, NotificationObject.notifyRegularUserOfAcceptedUtilityReservation());
        }
        _goToConfirmationPage();

      } catch (e) {
        if (mounted) Navigator.pop(context);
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
                    "جار إرسال الطلب",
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
                    child: LinearProgressIndicator(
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
