import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  late String senderName;
  late String messageBody;
  late DateTime dateTime;
  late bool currentUserIsSender;

  Message({
    required this.messageBody,
    required this.senderName,
    required this.dateTime,
    required this.currentUserIsSender,
});

}