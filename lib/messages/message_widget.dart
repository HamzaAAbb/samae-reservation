import 'package:flutter/material.dart';
import 'package:untitled/messages/message.dart';
import 'package:intl/intl.dart' as intl;



class MessageWidget extends StatelessWidget {
  const MessageWidget({super.key, required this.message,});
  final Message message;
  bool textIsInArabic() {
    return intl.Bidi.detectRtlDirectionality(message.messageBody);
  }

  bool usernameIsInArabic() {
    return intl.Bidi.detectRtlDirectionality(message.senderName);
  }

  String _getProperStringFromInteger(int number){
    if (number < 10){
      return '0$number';
    }
    return number.toString();
  }

  String displayDateText(){
    return '${_getProperStringFromInteger(message.dateTime.day)} / ${_getProperStringFromInteger(message.dateTime.month)} / ${message.dateTime.year} @ ${_getProperStringFromInteger(message.dateTime.hour)} : ${_getProperStringFromInteger(message.dateTime.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    if (message.currentUserIsSender) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(80, 7, 20, 7),
        child: Align(
          alignment: Alignment.centerRight, // Align messages to the right
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 5),
            decoration: BoxDecoration(
                color: Color(0xFF0172B2),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12))
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        message.messageBody,
                        textAlign: (textIsInArabic())? TextAlign.right : TextAlign.left,
                        style: (textIsInArabic())? TextStyle(
                            color: Colors.white,
                            fontFamily: "Amiri",
                            //fontWeight: FontWeight.bold,
                            fontSize: 15.5
                        ) :
                        TextStyle(
                            color: Colors.white,
                            fontSize: 16
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      displayDateText(),
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      );
    }
    else {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 7, 80, 7),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  message.senderName,
                  style: (usernameIsInArabic())? TextStyle(
                      fontFamily: "Amiri",
                      fontSize: 15
                  )
                      : TextStyle(
                      fontSize: 15
                  ),
                )
              ],
            ),
            Align(
              alignment: Alignment.centerLeft, // Align messages to the right
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 5),
                decoration: BoxDecoration(
                    color: Color(0xFF0172B2),
                    borderRadius: BorderRadius.only(topRight: Radius.circular(12), bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12))
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            message.messageBody,
                            textAlign: (textIsInArabic())? TextAlign.right : TextAlign.left,
                            style: (textIsInArabic())? TextStyle(
                                color: Colors.white,
                                fontFamily: "Amiri",
                                //fontWeight: FontWeight.bold,
                                fontSize: 15.5
                            ) :
                            TextStyle(
                                color: Colors.white,
                                fontSize: 16
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          displayDateText(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
