import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:untitled/messages/message.dart';
import 'package:untitled/messages/message_widget.dart';
import 'package:intl/intl.dart' as intl;
import 'package:untitled/utilities/notifications/notifications-api.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key, required this.userInfo});
  final Map<String, dynamic> userInfo;

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  TextEditingController _textEditingController = TextEditingController();
  late Stream _streamOfMessage;

  bool _textFieldIsArabic(String text) {
    if (text == '') {
      return true;
    }
    return intl.Bidi.detectRtlDirectionality(text);
  }

  Future _sendMessage() async {
    if (_textEditingController.text != '') {
      String message = _textEditingController.text;
      setState(() {
        _textEditingController.clear();
      });
      try {
        print('this is the message');
        print(_textEditingController.text);
        await FirebaseFirestore.instance.collection('messages').add({
          'timestamp': Timestamp.now(),
          'senderName': widget.userInfo['userName'],
          'senderEmail': widget.userInfo['email'].toString().trim(),
          'messageBody': message
        });
        _sendNotifications(message);
      } catch (e) {
        return;
      }
    }
  }

  Future _sendNotifications(String message) async{
    String notificationTitle = 'مجموعة الإعلانات';
    String notificationBody = '${widget.userInfo['userName']} : $message';

    await NotificationsApi.sendNotificationForAllUsers(NotificationObject(
      title: notificationTitle,
      body: notificationBody,
    ),
        widget.userInfo['email'].toString().trim()
    );
  }

  List<Widget> _listOfWidgets = [];

  @override
  void initState() {
    super.initState();
    _streamOfMessage = FirebaseFirestore.instance
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }


  @override
  void dispose() {
    _streamOfMessage.drain();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: StreamBuilder(
                    stream: _streamOfMessage,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting){
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SpinKitFadingCircle(
                              color: Color(0xFF699BF7),
                              size: 60,
                            ),
                          ],
                        );
                      }
                      if (snapshot.hasData) {
                        if (snapshot.data!.docs.isEmpty) {
                          return SizedBox();
                        } else {
                          _listOfWidgets = [];
                          for (DocumentSnapshot document in snapshot.data!.docs) {
                            final data = document.data() as Map<String, dynamic>;
                            String senderEmail = data['senderEmail'];
                            Timestamp timestamp = data['timestamp'] as Timestamp;
                            _listOfWidgets.add(MessageWidget(
                                message: Message(
                                messageBody: data['messageBody'],
                                senderName: data['senderName'],
                                dateTime: timestamp.toDate(),
                                currentUserIsSender:
                                senderEmail == widget.userInfo['email']),

                            ));
                          }
                          if (_listOfWidgets.isEmpty){
                            return SizedBox();
                          }
                          else {
                            _listOfWidgets.add(const SizedBox(height: 65));
                            return ListView(
                              //shrinkWrap: true, // Wrap around the content
                              children: _listOfWidgets,
                              reverse: true,
                            );
                          }
                        }
                      } else {
                        return SizedBox();
                      }
                    },
                  ),
                ),
                Stack(
                  children: [
                    Container(
                      margin:
                      const EdgeInsets.fromLTRB(20, 10, 67, 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE1EEF6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextFormField(
                        controller: _textEditingController,
                        textDirection: (_textFieldIsArabic(_textEditingController.text))
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                        textAlign: (_textFieldIsArabic(_textEditingController.text))
                            ? TextAlign.right
                            : TextAlign.left,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: '...' 'اكتب إعلاما للجميع',
                          hintStyle: const TextStyle(
                            fontFamily: 'Amiri',
                            fontSize: 14,
                          ),
                          contentPadding: EdgeInsets.all(10),
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(5, 15, 20, 0),
                          child: CircleAvatar(
                            backgroundColor: const Color(0xFF001645),
                            radius: 20,
                            child: GestureDetector(
                              onTap: _sendMessage,
                              child: Icon(
                                Icons.send_rounded,
                                color: Colors.white,
                                size: 17,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Container(
              height: 65,
              color: const Color(0xFF001645),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "إعلانات",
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

/*
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});


  Future sendNot() async{

    String email = 'hamza@samae.ma';
    QuerySnapshot documents = await FirebaseFirestore.instance.collection('notification_tokens')
        .where('email', isEqualTo: email)
        .get();

    if (documents.docs.isNotEmpty){

      final data = documents.docs.first.data()! as Map<String, dynamic>;

      String token = data['token'] as String;
      print('found the token. \n token is : $token');
      try{
        await sendNotification(token, 'عنوان الاشعار', 'نص الاشعار، هنا الرسالة للمستخدم');
      } catch(e){
        print(e);
      }

    } else {
      print('did not find token');
    }
  }

  Future<void> sendNotification(String token, String title, String message) async {
    final HttpsCallable sendCustomNotification = FirebaseFunctions.instance.httpsCallable('sendCustomNotification');

    try {
      final result = await sendCustomNotification.call(<String, dynamic>{
        'token': token,
        'title': title,
        'message': message,
      });
      print('Notification sent successfully: ${result.data}');
    } catch (error) {
      print('Failed to send notification: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: sendNot,
                child: Image.asset(
                  "assets/images/10.png",
                  height: 0.13 * height + 70,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
*/
