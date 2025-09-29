import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/loading_screen_reservation_update.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/loading_screen_utility_reservation_update.dart';
import 'package:untitled/screens/welcome_screen.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/utility_reservation.dart';
import 'package:intl/intl.dart' as intl;

class UtilityReservationManagementScreen extends StatefulWidget {
  const UtilityReservationManagementScreen({
    super.key,
    required this.utilityReservation,
    required this.utilityDocID
  });



  final UtilityReservation utilityReservation;
  final String utilityDocID;


  @override
  State<UtilityReservationManagementScreen> createState() => _UtilityReservationManagementScreenState();
}

class _UtilityReservationManagementScreenState extends State<UtilityReservationManagementScreen> {


  bool textFieldIsArabic(String text) {
    if (text == '') {
      return true;
    }
    return intl.Bidi.detectRtlDirectionality(text);
  }

  void userClickedOnNext(BuildContext context, double height, double width, bool demandIsAccepted){
    double textSize = 18;
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Container(
              height: height * 0.4,
              //padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    width: 90,
                    padding: const EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFF0172B2),
                          width: 1.5
                      ),
                      color: Colors.white,
                    ),
                    child: Image.asset("assets/images/20.png", width: 80,),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            (demandIsAccepted)? 'سيتم تأكيد الطلب' : 'سيتم رفض الطلب',
                            style: TextStyle(
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                                fontSize: textSize
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 7.5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "المرجو التأكد من صحة المعلومات",
                            style: TextStyle(
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                                fontSize: textSize
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(25),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: (){
                            Navigator.pop(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            width: width * 0.315,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              "رجوع",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: textSize
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: (){
                            userClickedOnConfirm(context, width, height, demandIsAccepted);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            width: width * 0.3,
                            decoration: BoxDecoration(
                                color: const Color(0xFF0172B2),
                                borderRadius: BorderRadius.circular(14)
                            ),
                            child: Text(
                              "تأكيد",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: textSize
                              ),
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
        }
    );
  }



  void userClickedOnConfirm(BuildContext context, double width, double height, bool demandAccepted){
    Navigator.pop(context);
    showFailingPopupMessage(context, height, width);
    Navigator.push(
        context,
        // todo create a proper page for this
        MaterialPageRoute(builder: (context) => LoadingScreenUtilityReservationUpdate(utilityReservation: _utilityReservation, docID: widget.utilityDocID, demandAccepted: demandAccepted))
    );
  }


  void showFailingPopupMessage(BuildContext context, double height, double width){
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
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    width: 90,
                    padding: const EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFFCE214A),
                          width: 1.5
                      ),
                      color: Colors.white,
                    ),
                    child: Image.asset("assets/images/22.png", width: 80,),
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
                                fontSize: textSize
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 7.5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "فشل في إرسال الطلب",
                            style: TextStyle(
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                                fontSize: textSize
                            ),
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
                          onTap: (){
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
                                  fontSize: textSize
                              ),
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
        }
    );
  }





  late UtilityReservation _utilityReservation;

  @override
  void initState() {
    super.initState();
    _utilityReservation = widget.utilityReservation;
  }



  String adminComment = '';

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
    double height = MediaQuery.of(context).size.height;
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
                        "صاحب(ة) الطلب",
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
                        widget.utilityReservation.userName,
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
                        "تعليق صاحب(ة) الطلب",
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
                        (widget.utilityReservation.userComment == '')? "... ،" "مثال: أغطية، ألعاب" : widget.utilityReservation.userComment,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                            fontFamily: "Amiri",
                            fontSize: 18
                        ),
                      ),
                      const SizedBox(width: 25)
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1.75,
                            blurRadius: 3,
                            offset: const Offset(0, 1.5)),
                      ],
                    ),
                    child: TextFormField(
                      minLines: 4,
                      maxLines: 4,
                      textDirection: (textFieldIsArabic(adminComment)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(adminComment))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: (_utilityReservation.adminComment == '')? "...أضف تعليقا" : _utilityReservation.adminComment,
                        hintStyle: const TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          adminComment = value;
                          _utilityReservation.adminComment = value;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: height * 0.15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 45),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: (){
                            userClickedOnNext(context, height, width, false);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            width: width * 0.4,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: const Color(0xFFB20101)
                            ),
                            child: const Text(
                              'رفض',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: (){
                            userClickedOnNext(context, height, width, true);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            width: width * 0.4,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: const Color(0xFF01B233)
                            ),
                            child: const Text(
                              'تأكيد',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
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
