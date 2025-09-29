import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/utility_reservation_management_screen.dart';
import 'package:untitled/screens/regular_users/monitoring_reservation/utility_reservation_detailed_screen.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/utility_reservation.dart';

class UtilitiesReusableContainerForAdmin extends StatelessWidget {
  const UtilitiesReusableContainerForAdmin({
    super.key,
    required this.utilityReservation,
    required this.height,
    required this.width,
    required this.utilityDocID
  });


  final UtilityReservation utilityReservation;
  final double height;
  final double width;
  final String utilityDocID;


  String getDateDescriptionString(DateTime date) =>
      "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')} : ${arabicDayIfTheWeek[date.weekday]}";

  @override
  Widget build(BuildContext context) {
    Map<ReservationState, Color> boxColor = {
      ReservationState.Processing : const Color(0xFFB2AB01),
      ReservationState.Accepted : const Color(0xFF01B233),
      ReservationState.Rejected : const Color(0xFFB20101),
    };
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => UtilityReservationManagementScreen(
                utilityReservation: utilityReservation,
                utilityDocID: utilityDocID,
              )),
        );
      },
      child: Container(
        width: width * 0.9,
        height: height * 0.13,
        decoration: BoxDecoration(
            border: Border.all(width: 4, color: const Color(0xFF0172B2)),
            borderRadius: BorderRadius.circular(16)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(10, 0, 0, 15),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border:
                    Border.all(width: 2, color: const Color(0xFF0172B2)),
                    color: boxColor[utilityReservation.reservationState],
                  ),
                  child: Text(
                    getDateDescriptionString(utilityReservation.dateOfReservation),
                    style: const TextStyle(
                        color: Colors.white,
                        fontFamily: "Amiri",
                        fontWeight: FontWeight.bold,
                        fontSize: 13),
                  ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      utilityReservation.title,
                      style: const TextStyle(
                          fontFamily: "Amiri",
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  "تاريخ التسليم",
                  style: TextStyle(
                      fontFamily: "Amiri",
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                )
              ],
            ),
            Container(
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 0.25,
                  blurRadius: 2,
                  offset: const Offset(3, 4),
                ),
              ], shape: BoxShape.circle),
              child: CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Image.asset(
                  "assets/images/9.png",
                  width: 50,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
