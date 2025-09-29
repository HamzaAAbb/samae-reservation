import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/confirmation_screen.dart';
import 'package:untitled/utilities/notifications/notifications-api.dart';
import 'package:untitled/utilities/reservation_management/utility_reservation.dart';


class LoadingScreenUtilityReservationUpdate extends StatefulWidget {
  const LoadingScreenUtilityReservationUpdate({
    super.key,
    required this.utilityReservation,
    required this.docID,
    required this.demandAccepted,
});
  final UtilityReservation utilityReservation;
  final String docID;
  final bool demandAccepted;

  @override
  State<LoadingScreenUtilityReservationUpdate> createState() => _LoadingScreenUtilityReservationUpdateState();
}

class _LoadingScreenUtilityReservationUpdateState extends State<LoadingScreenUtilityReservationUpdate> with SingleTickerProviderStateMixin {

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
    _controller.addListener((){
      setState(() {
        // ....
      });
    });
    nextPage();
  }

  Future<void> nextPage() async {
    Future.delayed(const Duration(microseconds: 100), () async{
      try {
        if (widget.demandAccepted){
          await FirebaseFirestore.instance
              .collection('utilities')
              .doc(widget.docID)
              .update({
            'adminComment' : widget.utilityReservation.adminComment,
            'status' : 1,
            'lastUpdated' : Timestamp.now()
          });
        } else {
          await FirebaseFirestore.instance
              .collection('utilities')
              .doc(widget.docID)
              .update({
            'adminComment' : widget.utilityReservation.adminComment,
            'status' : 0,
            'lastUpdated' : Timestamp.now()
          });
        }
        await NotificationsApi.sendNotifications(widget.utilityReservation.email,
            (widget.demandAccepted)?
            NotificationObject.confirmingUtilityReservation()
                : NotificationObject.rejectingUtilityReservation()
        );
        // go to confirmation page
        if (mounted) Navigator.push(context, MaterialPageRoute(builder: (context) => const ConfirmationScreen()));


      } catch (e){
        if (mounted) {
          Navigator.pop(context);
        }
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
