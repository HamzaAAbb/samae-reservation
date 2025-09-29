import 'package:flutter/material.dart';
import 'package:untitled/screens/regular_users/monitoring_reservation/loading_screen_cacellation.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';

class ReservationDetailedScreen extends StatefulWidget {
  const ReservationDetailedScreen({
    super.key,
    required this.reservation,
    required this.docId,
  });

  final Reservation reservation;
  final String docId;

  @override
  State<ReservationDetailedScreen> createState() =>
      _ReservationDetailedScreenState();
}

class _ReservationDetailedScreenState extends State<ReservationDetailedScreen> {

  void _showFailingPopupMessage(BuildContext context, double height, double width) {
    double textSize = 18;
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Container(
              height: height * 0.35,
              //padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    width: 90,
                    padding: const EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFFCE214A), width: 1.5),
                      color: Colors.white,
                    ),
                    child: Image.asset(
                      "assets/images/22.png",
                      width: 80,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "تنبيه",
                            style: TextStyle(
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                                fontSize: textSize),
                          )
                        ],
                      ),
                      const SizedBox(height: 7.5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "فشل في إلغاء الطلب",
                            style: TextStyle(
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                                fontSize: textSize),
                          )
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(25),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            width: width * 0.6,
                            decoration: BoxDecoration(
                              color: const Color(0xFFCE214A),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              "رجوع",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: textSize),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  void _userClickedOnCancel(BuildContext context, double height, double width){
    _showFailingPopupMessage(context, height, width);
    Navigator.push(context, MaterialPageRoute(builder: (context) => LoadingScreen(docId: widget.docId)));
  }

  String _getImagePath(){
    if (widget.reservation.guests == Guests.Women){
      return "assets/images/13.png";
    } else if (widget.reservation.guests == Guests.Men){
      return "assets/images/14.png";
    } else {
      return "assets/images/15.png";
    }
  }

  String displayStringFromDateTime(DateTime date) =>
      '${date.day}-${date.month}-${date.year}    ';

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    Map<ReservationState, Color> boxColor = {
      ReservationState.Processing: const Color(0xFFB2AB01),
      ReservationState.Accepted: const Color(0xFF01B233),
      ReservationState.Rejected: const Color(0xFFB20101),
    };

    Map<ReservationState, String> reservationStateString = {
      ReservationState.Processing: "قيد المعالجة",
      ReservationState.Accepted: "مقبول",
      ReservationState.Rejected: "مرفوض",
    };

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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          width: width * 0.25,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: boxColor[
                                  widget.reservation.reservationState]),
                          child: Text(
                            textAlign: TextAlign.center,
                            reservationStateString[
                                widget.reservation.reservationState]!,
                            style: const TextStyle(
                                color: Colors.white,
                                fontFamily: "Amiri",
                                fontSize: 16),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  widget.reservation.title,
                                  style: const TextStyle(
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      "${widget.reservation.number0fAttendees.toString()} ",
                                      style: const TextStyle(
                                        fontSize: 16,
                                      ),
                                    ),
                                    const Icon(Icons.people_outline_outlined,
                                        size: 18)
                                  ],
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
                              child: Image.asset(
                                _getImagePath(),
                                width: 60,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (widget.reservation.dateOfReservation.day ==
                          widget.reservation.finishDate.day &&
                      widget.reservation.dateOfReservation.month ==
                          widget.reservation.finishDate.month &&
                      widget.reservation.dateOfReservation.year ==
                          widget.reservation.finishDate.year)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          const Expanded(
                            flex: 1,
                            child: SizedBox(),
                          ),
                          const SizedBox(width: 12.5),
                          Expanded(
                            flex: 2,
                            child: Container(
                              padding: const EdgeInsets.only(
                                  top: 10, bottom: 10, right: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 1.5,
                                    color: const Color(0xFF0172B2),
                                  ),
                                  borderRadius: BorderRadius.circular(16)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(displayStringFromDateTime(
                                      widget.reservation.dateOfReservation)),
                                  const Icon(
                                    Icons.calendar_month,
                                    size: 20,
                                    color: Color(0xFF0172B2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12.5),
                          const Expanded(
                            flex: 1,
                            child: SizedBox(),
                          ),
                        ],
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.only(
                                  top: 10, bottom: 10, right: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 1.5,
                                    color: const Color(0xFF0172B2),
                                  ),
                                  borderRadius: BorderRadius.circular(16)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(displayStringFromDateTime(
                                      widget.reservation.finishDate)),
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
                              padding: const EdgeInsets.only(
                                  top: 10, bottom: 10, right: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 1.5,
                                    color: const Color(0xFF0172B2),
                                  ),
                                  borderRadius: BorderRadius.circular(16)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(displayStringFromDateTime(
                                      widget.reservation.dateOfReservation)),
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
                  if (widget.reservation.isALongReservation())
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: const Color(0xFFC9984E)),
                              child: Text(
                                timeSelectedToArabicString[
                                    widget.reservation.finishTimeOfDay]!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const SizedBox(width: 25),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: const Color(0xFF5CBF78)),
                              child: Text(
                                timeSelectedToArabicString[
                                    widget.reservation.startTimeOfDay]!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          const Expanded(
                            child: SizedBox(),
                          ),
                          const SizedBox(width: 12.5),
                          Expanded(
                            flex: 2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: const Color(0xFF5CBF78)),
                              child: Text(
                                timeSelectedToArabicString[
                                    widget.reservation.startTimeOfDay]!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12.5),
                          const Expanded(
                            child: SizedBox(),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 25),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "صاحب(ة) الطلب",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Amiri",
                            fontSize: 22),
                      ),
                      SizedBox(width: 25)
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        widget.reservation.userName,
                        textAlign: TextAlign.right,
                        style:
                        const TextStyle(fontFamily: "Amiri", fontSize: 18),
                      ),
                      const SizedBox(width: 25)
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "المرافق(ة)",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Amiri",
                            fontSize: 22),
                      ),
                      SizedBox(width: 25)
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        (widget.reservation.companionName == '')? 'لا يوجد مرافق لهذا الطلب' : widget.reservation.companionName,
                        textAlign: TextAlign.right,
                        style:
                        const TextStyle(fontFamily: "Amiri", fontSize: 18),
                      ),
                      const SizedBox(width: 25)
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: widget.reservation.isALongReservation(),
                          activeColor: checkBoxColor,
                          splashRadius: 0,
                          onChanged: (value){
                            //do nothing
                          },
                        ),
                      ),
                      /*
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: FlutterSwitch(
                          padding: 1.5,
                          borderRadius: 16,
                          activeToggleColor: const Color(0xFF699BF7),
                          inactiveColor: const Color(0xFF699BF7),
                          activeColor: Colors.white,
                          switchBorder: Border.all(
                              color: const Color(0xFF699BF7), width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !widget.reservation.isALongReservation(),
                          onToggle: (value) {},
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "لقاء مطول",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: widget.reservation.needKitchen,
                          activeColor: checkBoxColor,
                          splashRadius: 0,
                          onChanged: (value){
                            //do nothing
                          },
                        ),
                      ),
                      /*
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: FlutterSwitch(
                          padding: 1.5,
                          borderRadius: 16,
                          activeToggleColor: const Color(0xFF699BF7),
                          inactiveColor: const Color(0xFF699BF7),
                          activeColor: Colors.white,
                          switchBorder: Border.all(
                              color: const Color(0xFF699BF7), width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !widget.reservation.needKitchen,
                          onToggle: (value) {},
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "الحاجة إلى المطبخ",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: widget.reservation.needProjectorScreen,
                          activeColor: checkBoxColor,
                          splashRadius: 0,
                          onChanged: (value){
                            //do nothing
                          },
                        ),
                      ),
                      /*
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: FlutterSwitch(
                          padding: 1.5,
                          borderRadius: 16,
                          activeToggleColor: const Color(0xFF699BF7),
                          inactiveColor: const Color(0xFF699BF7),
                          activeColor: Colors.white,
                          switchBorder: Border.all(
                              color: const Color(0xFF699BF7), width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !widget.reservation.needProjectorScreen,
                          onToggle: (value) {},
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "الحاجة إلى شاشة العرض",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  if (widget.reservation.reservationState ==
                      ReservationState.Accepted)
                    Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 35),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 20),
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 1.5,
                              offset: const Offset(0.25, 0.5),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: (widget.reservation.assignedRooms
                                            .firstFloorSecondRoom)
                                        ? const Color(0xFF699BF7)
                                        : Colors.white,
                                    border: Border.all(
                                        color: (widget.reservation.assignedRooms
                                                .firstFloorSecondRoom)
                                            ? const Color(0xFF699BF7)
                                            : const Color(0xFF0172B2),
                                        width: 1.5),
                                  ),
                                  child: Text(
                                    "الغرفة 2",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (widget.reservation.assignedRooms
                                              .firstFloorSecondRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 25),
                              Expanded(
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: (widget.reservation.assignedRooms
                                            .firstFloorFirstRoom)
                                        ? const Color(0xFF699BF7)
                                        : Colors.white,
                                    border: Border.all(
                                        color: (widget.reservation.assignedRooms
                                                .firstFloorFirstRoom)
                                            ? const Color(0xFF699BF7)
                                            : const Color(0xFF0172B2),
                                        width: 1.5),
                                  ),
                                  child: Text(
                                    "الغرفة 1",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (widget.reservation.assignedRooms
                                              .firstFloorFirstRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: const Color(0xFF0172B2),
                                        width: 1.5),
                                    borderRadius: BorderRadius.circular(5)),
                                child: const Text(
                                  '1',
                                  style: TextStyle(
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: (widget.reservation.assignedRooms
                                            .secondFloorSecondRoom)
                                        ? const Color(0xFF699BF7)
                                        : Colors.white,
                                    border: Border.all(
                                        color: (widget.reservation.assignedRooms
                                                .secondFloorSecondRoom)
                                            ? const Color(0xFF699BF7)
                                            : const Color(0xFF0172B2),
                                        width: 1.5),
                                  ),
                                  child: Text(
                                    "الغرفة 2",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (widget.reservation.assignedRooms
                                              .secondFloorSecondRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 25),
                              Expanded(
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: (widget.reservation.assignedRooms
                                            .secondFloorFirstRoom)
                                        ? const Color(0xFF699BF7)
                                        : Colors.white,
                                    border: Border.all(
                                        color: (widget.reservation.assignedRooms
                                                .secondFloorFirstRoom)
                                            ? const Color(0xFF699BF7)
                                            : const Color(0xFF0172B2),
                                        width: 1.5),
                                  ),
                                  child: Text(
                                    "الغرفة 1",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (widget.reservation.assignedRooms
                                              .secondFloorFirstRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: const Color(0xFF0172B2),
                                        width: 1.5),
                                    borderRadius: BorderRadius.circular(5)),
                                child: const Text(
                                  '2',
                                  style: TextStyle(
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: (widget.reservation.assignedRooms
                                            .thirdFloorSecondRoom)
                                        ? const Color(0xFF699BF7)
                                        : Colors.white,
                                    border: Border.all(
                                        color: (widget.reservation.assignedRooms
                                                .thirdFloorSecondRoom)
                                            ? const Color(0xFF699BF7)
                                            : const Color(0xFF0172B2),
                                        width: 1.5),
                                  ),
                                  child: Text(
                                    "الغرفة 2",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (widget.reservation.assignedRooms
                                              .thirdFloorSecondRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 25),
                              Expanded(
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: (widget.reservation.assignedRooms
                                            .thirdFloorFirstRoom)
                                        ? const Color(0xFF699BF7)
                                        : Colors.white,
                                    border: Border.all(
                                        color: (widget.reservation.assignedRooms
                                                .thirdFloorFirstRoom)
                                            ? const Color(0xFF699BF7)
                                            : const Color(0xFF0172B2),
                                        width: 1.5),
                                  ),
                                  child: Text(
                                    "الغرفة 1",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (widget.reservation.assignedRooms
                                              .thirdFloorFirstRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: const Color(0xFF0172B2),
                                        width: 1.5),
                                    borderRadius: BorderRadius.circular(5)),
                                child: const Text(
                                  '3',
                                  style: TextStyle(
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    )
                  else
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
                            fontSize: 22),
                      ),
                      SizedBox(width: 25)
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        (widget.reservation.userComment == '')
                            ? 'لم يترك صاحب(ة) الطلب أي تعليق'
                            : widget.reservation.userComment,
                        textAlign: TextAlign.right,
                        style:
                            const TextStyle(fontFamily: "Amiri", fontSize: 18),
                      ),
                      const SizedBox(width: 25)
                    ],
                  ),
                  if (widget.reservation.reservationState !=
                      ReservationState.Processing)
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "ملاحظة المشرف",
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontFamily: "Amiri",
                              fontSize: 22),
                        ),
                        SizedBox(width: 25)
                      ],
                    ),
                  if (widget.reservation.reservationState !=
                      ReservationState.Processing)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          (widget.reservation.adminComment == '')
                              ? 'لا يوجد تعليق لمسير المنصة'
                              : widget.reservation.adminComment,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                              fontFamily: "Amiri", fontSize: 18),
                        ),
                        const SizedBox(width: 25)
                      ],
                    ),
                  const SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      children: [
                        const Expanded(
                          child: SizedBox(),
                        ),
                        const SizedBox(width: 12.5),
                        Expanded(
                          flex: 2,
                          child: GestureDetector(
                            onTap: (){
                              _userClickedOnCancel(context, height, width);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: const Color(0xFFB20101)),
                              child: Text(
                                'إلغاء الموعد',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12.5),
                        const Expanded(
                          child: SizedBox(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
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
                    "تفاصيل الموعد",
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
