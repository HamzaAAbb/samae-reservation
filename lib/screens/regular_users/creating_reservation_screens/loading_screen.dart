import 'package:flutter/material.dart';
import 'package:untitled/screens/regular_users/creating_reservation_screens/confirmation_screen.dart';
import 'package:untitled/utilities/networking/reservation_management/reservation_creation.dart';
import 'package:untitled/utilities/notifications/notifications-api.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({
    super.key,
    required this.userDocID,
    required this.startDateTime,
    required this.finishDateTime,
    required this.startTimeOfDay,
    required this.finishTimeOfDay,
    required this.needKitchen,
    required this.needProjectorScreen,
    required this.guestNature,
    required this.numberOfGuests,
    required this.title,
    required this.comment,
    required this.userName,
    required this.companionDocID,
    required this.companionName,
    required this.companionEmail,
  });

  final String userDocID;
  final DateTime startDateTime;
  final DateTime finishDateTime;
  final int startTimeOfDay;
  final int finishTimeOfDay;
  final bool needKitchen;
  final bool needProjectorScreen;
  final int guestNature; // men or women or children
  final int numberOfGuests;
  final String title;
  final String comment;
  final String userName;
  final String companionDocID;
  final String companionName;
  final String companionEmail;

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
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
          MaterialPageRoute(builder: (context) => const ConfirmationScreen()));
    }
  }

  Future<void> _nextPage() async {
    Future.delayed(const Duration(milliseconds: 100), () async {
      try {
        await ReservationCreation.createReservation(
            widget.userDocID,
            widget.startDateTime,
            widget.finishDateTime,
            widget.startTimeOfDay,
            widget.finishTimeOfDay,
            widget.needKitchen,
            widget.needProjectorScreen,
            widget.guestNature,
            widget.numberOfGuests,
            widget.title,
            widget.comment,
            widget.userName,
          widget.companionDocID,
          widget.companionName
        );
        await NotificationsApi.sendNotificationForAdmins(NotificationObject.newReservationPending());
        if (widget.companionName != ''){
          await NotificationsApi.sendNotifications(widget.companionEmail, NotificationObject.notifyRegularUserOfPendingReservation());
        }
        _goToConfirmationPage();

      } catch (e) {
        if (mounted) Navigator.pop(context);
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
