import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:permission_handler/permission_handler.dart';



class NotificationObject{
  late String title;
  late String body;

  NotificationObject({
    required this.title,
    required this.body,
});

  NotificationObject.confirmingReservation({
    this.title = 'تأكيد الحجز',
    this.body = 'تم تأكيد حجزك، ادخل للتطبيق للإطلاع على الطابق و الغرفة',
});


  NotificationObject.rejectingReservation({
    this.title = 'رفض الحجز',
    this.body = 'تم رفض حجزك، تواصل معنا مباشرة لنراجع حالتك',
  });


  NotificationObject.confirmingUtilityReservation({
    this.title = 'توصلنا بطلبيتكم',
    this.body = 'لقد تم قبول طلبيتكم، هي الآن قيد الإعداد، نعلمكم حال جاهزيتها.',
  });


  NotificationObject.rejectingUtilityReservation({
    this.title = 'رفض الطلبية',
    this.body = 'لقد تم رفض طلبيتكم، المرجو التواصل مع الإدارة...',
  });

  NotificationObject.newReservationPending({
    this.title = 'حجز جديد',
    this.body = 'حجز في انتظار جوابكم'
});


  NotificationObject.newUtilityReservationPending({
    this.title = 'طلبية جديدة',
    this.body = 'طلبية في انتظار جوابكم'
  });

  NotificationObject.notifyRegularUserOfPendingReservation({
    this.title = 'حجز جديد',
    this.body = 'لقد تم إنشاء حجز جديد و إضافتك إليه، و هذا الطلب قيد المعالجة الآن'
  });


  NotificationObject.notifyRegularUserOfAcceptedReservation({
    this.title = 'حجز جديد',
    this.body = 'لقد تم إنشاء حجز جديد و إضافتك إليه'
  });

  NotificationObject.notifyRegularUserOfAcceptedUtilityReservation({
    this.title = 'طلبية جديدة',
    this.body = 'لقد تم إنشاء طلبية جديدة و إضافتك إليها'
  });
}

class NotificationsApi {

  static Future sendNotificationForAdmins(NotificationObject notificationObject) async {
    Future sendNotification(String token, String title, String message) async {
      final HttpsCallable sendCustomNotification = FirebaseFunctions.instance.httpsCallable('sendCustomNotification');
      if (token != 'do not send' && token != ''){
        await sendCustomNotification.call(<String, dynamic>{
          'token': token,
          'title': title,
          'message': message,
        });
      }
    }


    List<String> listOfEmails = [];

    QuerySnapshot users = await FirebaseFirestore.instance.collection('users')
        .where('userIsAdmin', isEqualTo: true)
        .get();

    if (users.docs.isNotEmpty){
      for (DocumentSnapshot document in users.docs){
        final data = document.data()! as Map<String, dynamic>;
        listOfEmails.add(data['email']);
      }
    }


    /*QuerySnapshot documents = await FirebaseFirestore.instance.collection('notification_tokens').get();

    if (documents.docs.isNotEmpty){

      for (DocumentSnapshot document in documents.docs){
        final data = document.data()! as Map<String, dynamic>;
        if (listOfEmails.contains(data['email'])){
          String token = data['token'] as String;
          await sendNotification(token, notificationObject.title, notificationObject.body);
        }
      }
    }*/

    for (String email in listOfEmails){
      await sendNotifications(email, notificationObject);
    }

  }


  static Future sendNotificationForAllUsers(NotificationObject notificationObject, String senderEmail) async {
    Future sendNotification(String token, String title, String message) async {
      final HttpsCallable sendCustomNotification = FirebaseFunctions.instance.httpsCallable('sendCustomNotification');
      if (token != 'do not send' && token != ''){
        await sendCustomNotification.call(<String, dynamic>{
          'token': token,
          'title': title,
          'message': message,
        });
      }
    }


    List<String> listOfEmails = [];

    QuerySnapshot users = await FirebaseFirestore.instance.collection('users').get();

    if (users.docs.isNotEmpty){
      for (DocumentSnapshot document in users.docs){
        final data = document.data()! as Map<String, dynamic>;
        listOfEmails.add(data['email']);
      }
    }


    /*QuerySnapshot documents = await FirebaseFirestore.instance.collection('notification_tokens').get();

    if (documents.docs.isNotEmpty){

      for (DocumentSnapshot document in documents.docs){
        final data = document.data()! as Map<String, dynamic>;
        if (listOfEmails.contains(data['email'])){
          String token = data['token'] as String;
          await sendNotification(token, notificationObject.title, notificationObject.body);
        }
      }
    }*/

    for (String email in listOfEmails){
      if (email.trim() != senderEmail.trim()){
        await sendNotifications(email, notificationObject);
      }
    }

  }

  static Future sendNotifications(String email, NotificationObject notificationObject) async{

    Future sendNotification(String token, String title, String message) async {
      final HttpsCallable sendCustomNotification = FirebaseFunctions.instance.httpsCallable('sendCustomNotification');

      try {
        await sendCustomNotification.call(<String, dynamic>{
          'token': token,
          'title': title,
          'message': message,
        });
      } catch (error) {
        print('Failed to send notification: $error');
      }
    }




    QuerySnapshot documents = await FirebaseFirestore.instance.collection('notification_tokens')
        .where('email', isEqualTo: email)
        .get();

    if (documents.docs.isNotEmpty){

      final data = documents.docs.first.data()! as Map<String, dynamic>;

      String token = data['token'] as String;
      print('found the token. \n token is : $token');
      await sendNotification(token, notificationObject.title, notificationObject.body);
    }
  }


  static Future storeTokenForUsers(String email) async {

    FirebaseMessaging messaging = FirebaseMessaging.instance;
    String? notification_token_temp = await messaging.getToken();
    String notification_token = (notification_token_temp == null)? 'do not send' : notification_token_temp;

    CollectionReference notification_tokens_collection = FirebaseFirestore.instance.collection('notification_tokens');
    try {
      QuerySnapshot documents = await notification_tokens_collection
          .where('email', isEqualTo: email)
          .get();

      if (documents.docs.isEmpty) {
        await notification_tokens_collection.add({
          'email' : email,
          'token' : notification_token
        });
      } else {
        await notification_tokens_collection.doc(documents.docs.first.id).update({
          'email' : email,
          'token' : notification_token
        });
      }
    }
    catch(e) {
      await notification_tokens_collection.add({
        'email' : email,
        'token' : notification_token
      });
    }
  }


  static Future getPermissions() async{
    if (await Permission.notification.isDenied){
      await Permission.notification.request();
    }
  }
}


