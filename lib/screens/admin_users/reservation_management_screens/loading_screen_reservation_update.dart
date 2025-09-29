import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/confirmation_screen.dart';
import 'package:untitled/utilities/notifications/notifications-api.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';


class LoadingScreenReservationUpdate extends StatefulWidget {
  const LoadingScreenReservationUpdate({
    super.key,
    required this.docID,
    required this.newReservation,
    required this.demandAccepted,
});
  final String docID;
  final Reservation newReservation;
  final bool demandAccepted;

  @override
  State<LoadingScreenReservationUpdate> createState() => _LoadingScreenReservationUpdateState();
}

class _LoadingScreenReservationUpdateState extends State<LoadingScreenReservationUpdate> with SingleTickerProviderStateMixin{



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

  Future sendNotifications() async{
    try {
      QuerySnapshot users =
          await FirebaseFirestore.instance.collection('users').get();

      if (users.docs.isNotEmpty) {
        for (DocumentSnapshot document in users.docs){
          if (document.id == widget.newReservation.companionDocID || document.id == widget.newReservation.userDocID){
            final data = document.data() as Map<String, dynamic>;
            String email = data['email'];
            await NotificationsApi.sendNotifications(email,
                (widget.demandAccepted)? NotificationObject.confirmingReservation()
                    : NotificationObject.rejectingReservation()
            );
          }
        }
      }
    } catch (e){

    }
  }

  Future<void> nextPage() async {
    Future.delayed(const Duration(microseconds: 100), () async{
      try {
        if (widget.demandAccepted){
          await FirebaseFirestore.instance.collection('reservations').doc(widget.docID).update({
            'lastUpdated': Timestamp.now(),
            'status' : 1,
            'assignedRooms': widget.newReservation.assignedRooms.getAsList(),
            'adminComment' : widget.newReservation.adminComment
          });
        } else {
          await FirebaseFirestore.instance.collection('reservations').doc(widget.docID).update({
            'lastUpdated': Timestamp.now(),
            'status' : 0,
            'assignedRooms': [false, false, false, false, false, false],
            'adminComment' : widget.newReservation.adminComment
          });
        }
        // go to confirmation page
        await sendNotifications();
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
