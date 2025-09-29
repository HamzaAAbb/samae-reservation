import 'package:flutter/material.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/utility_reservation.dart';


class UtilityReservationDetailedScreen extends StatefulWidget {
  const UtilityReservationDetailedScreen({
    super.key,
    required this.utilityReservation,
});



  final UtilityReservation utilityReservation;



  @override
  State<UtilityReservationDetailedScreen> createState() => _UtilityReservationDetailedScreenState();
}

class _UtilityReservationDetailedScreenState extends State<UtilityReservationDetailedScreen> {



  String displayStringFromDateTime(DateTime date) =>
      '${date.day}-${date.month}-${date.year}    ';

  @override
  Widget build(BuildContext context) {
    Map<ReservationState, Color> boxColor = {
      ReservationState.Processing : const Color(0xFFB2AB01),
      ReservationState.Accepted : const Color(0xFF01B233),
      ReservationState.Rejected : const Color(0xFFB20101),
    };

    Map<ReservationState, String> reservationStateString = {
      ReservationState.Processing : "قيد المعالجة",
      ReservationState.Accepted : "مقبول",
      ReservationState.Rejected : "مرفوض",
    };
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 65),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          width: width * 0.25,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: boxColor[widget.utilityReservation.reservationState]
                          ),
                          child: Text(
                            textAlign: TextAlign.center,
                            reservationStateString[widget.utilityReservation.reservationState]!,
                            style: const TextStyle(
                                color: Colors.white,
                                fontFamily: "Amiri",
                                fontSize: 16
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  widget.utilityReservation.title,
                                  style: const TextStyle(
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 15),
                            Container(
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 1.5,
                                    offset: const Offset(1, 2.5),
                                  ),
                                ],
                              ),
                              child: Image.asset("assets/images/9.png", width: 60,),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.only(top: 10, bottom: 10, right: 10),
                            decoration: BoxDecoration(
                                border: Border.all(
                                  width: 1.5,
                                  color: const Color(0xFF0172B2),
                                ),
                                borderRadius: BorderRadius.circular(16)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(displayStringFromDateTime(widget.utilityReservation.dateOfEndOfReservation)),
                                const Icon(
                                  Icons.calendar_month,
                                  size: 20,
                                  color: Color(0xFF0172B2),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 25),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.only(top: 10, bottom: 10, right: 10),
                            decoration: BoxDecoration(
                                border: Border.all(
                                  width: 1.5,
                                  color: const Color(0xFF0172B2),
                                ),
                                borderRadius: BorderRadius.circular(16)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(displayStringFromDateTime(widget.utilityReservation.dateOfReservation)),
                                const Icon(
                                  Icons.calendar_month,
                                  size: 20,
                                  color: Color(0xFF0172B2),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "تعليق",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Amiri",
                            fontSize: 22
                        ),
                      ),
                      SizedBox(width: 25)
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        (widget.utilityReservation.userComment == '')? "... ،" + "مثال: أغطية، ألعاب" : widget.utilityReservation.userComment,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                            fontFamily: "Amiri",
                            fontSize: 18
                        ),
                      ),
                      const SizedBox(width: 25)
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "تعليق مسير المنصة",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Amiri",
                            fontSize: 22
                        ),
                      ),
                      SizedBox(width: 25)
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        (widget.utilityReservation.adminComment == '')? 'لا يوجد تعليق لمسير المنصة' : widget.utilityReservation.adminComment,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                            fontFamily: "Amiri",
                            fontSize: 18
                        ),
                      ),
                      const SizedBox(width: 25)
                    ],
                  ),
                ],
              ),
            ),
            Container(
              height: 65,
              color: const Color(0xFF001645),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'تفاصيل الطلب',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Amiri",
                        fontSize: 22.5),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
