import 'package:cloud_firestore/cloud_firestore.dart';

class LoginManagement{
  static Future<Map<String, dynamic>> userLoggingInformation(String email) async {
    try {
      CollectionReference users = FirebaseFirestore.instance.collection('users');
      QuerySnapshot querySnapshot = await users.where('email', isEqualTo: email).get();
      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot documentSnapshot = querySnapshot.docs.first;
        String docId = documentSnapshot.id;
        Map<String, dynamic> data = documentSnapshot.data() as Map<String, dynamic>;
        String userName = data['full-name'] as String;
        return {
          'docID' : docId,
          'userData' : data,
          'email' : email,
          'userName' : userName
        };
      } else {
        return {
          'userData' : {
            "needToChangePassword" : false,
            "userIsAdmin" : false,
            "accountIsActivated" : false
          },
          'email' : 'salam ana hamza',
          'docID' : 'salam ana hamza',
          'userName' : 'hamza'
        };
      }
    } catch (e) {
      // Handle any errors that occur during the query
      print('Error retrieving userIsAdmin value: $e');
      return {
        'userData' : {
          "needToChangePassword" : false,
          "userIsAdmin" : false,
          "accountIsActivated" : false
        },
        'email' : 'salam ana hamza',
        'docID' : 'salam ana hamza',
        'userName' : 'hamza'
      };
    }
  }


  static Future changeNeedToChangePasswordValue(String email, bool newValue) async {
    CollectionReference users = FirebaseFirestore.instance.collection('users');
    try {
      QuerySnapshot querySnapshot =
          await users.where('email', isEqualTo: email).get();
      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot documentSnapshot = querySnapshot.docs.first;
        users
            .doc(documentSnapshot.id)
            .update({'needToChangePassword': newValue});
      }
    } catch(e){
      rethrow;
    }
  }
}