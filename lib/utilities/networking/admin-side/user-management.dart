import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UserBackendManagement {

  static Future createUserWithCloudFunction(String email, String password) async {
    final FirebaseFunctions firebaseFunctions = FirebaseFunctions.instance;
    final HttpsCallable createUser = firebaseFunctions.httpsCallable('createUser');

    try {
      final results = await createUser.call({
        'email': email,
        'password': password,
      });
      //print('here there is an error message : ${results.data['message']}');
      if (results.data['status'] == 'success') {
        print('User created with UID: ${results.data['uid']}');
      } else {
        throw(results.data['message']);
      }
    } catch (error) {
      // Handle any errors that occur during the Cloud Function call
      //print('Error calling createUser function: $error');
      throw(error);
    }
  }
/*
  static Future updatePassword(String email, String newPassword) async {
    final FirebaseFunctions firebaseFunctions = FirebaseFunctions.instance;
    final HttpsCallable createUser = firebaseFunctions.httpsCallable('updateUserPassword');
    try {
      final results = await createUser.call(<String, dynamic>{
        'email': email,
        'password': newPassword,
      });
      print(results.data['message']);
    } catch(e) {

    }
  }
*/




  static Future<void> updatePassword(String email, String newPassword) async {
    HttpsCallable callable = FirebaseFunctions.instance.httpsCallable('updateUserPassword');
    try {
      final response = await callable.call(<String, dynamic>{
        'email': email,
        'newPassword': newPassword,
      });

      // Handle the response from the Cloud Function
      if (response.data['success']) {

      } else {
        throw('ha ha ha ha');
      }
    } catch (e) {
      // Handle different error scenarios
      rethrow;
    }
  }

  // Handle specific Firebase exceptions
  static String handleFirebaseException(dynamic exception) {
    if (exception is FirebaseFunctionsException) {
      switch (exception.code) {
        case 'invalid-argument':
          return 'Invalid input provided.';
        case 'not-found':
          return 'User with this email does not exist.';
        default:
          return exception.message ?? 'An unexpected error occurred.';
      }
    } else {
      return 'حدث خطء، المرجو إعادة المحاولة';
    }
  }

  // Display a dialog to the user
  /*
  static void _showDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }*/


  static Future storeUserDataForFirstTime(
      bool gender, // false if male true if woman
      String fullName,
      String phoneNumber,
      String email,
      String password,
      bool accountIsActivated,
      bool newUserIsAdmin,
      Timestamp lastTimeUpdated,
      ) async{
    try {
      await FirebaseFirestore.instance.collection('users').add({
        'full-name': fullName.trim(),
        'email': email.trim(),
        'accountIsActivated': accountIsActivated,
        'gender': gender,
        'phone-number': phoneNumber.trim(),
        'userIsAdmin': newUserIsAdmin,
        'lastTimeUpdated' : lastTimeUpdated,
        'needToChangePassword' : true
      });
    } catch(e) {
      print('this is the error ..... .... .... ... .... \n\n\”\”\”\”\”\n\n\n\”\n\n\n\n');
      print(e);
    }
  }

  static Future updateUserData(
      bool gender, // false if male true if woman
      String fullName,
      String phoneNumber,
      String email,
      String password,
      bool accountIsActivated,
      bool newUserIsAdmin,
      Timestamp lastTimeUpdated,
      String docId,
      bool needToChangePassword,
      ) async {
    await FirebaseFirestore.instance.collection('users').doc(docId).update({
        'full-name': fullName.trim(),
        'email': email.trim(),
        'accountIsActivated': accountIsActivated,
        'gender': gender,
        'phone-number': phoneNumber.trim(),
        'userIsAdmin': newUserIsAdmin,
        'lastTimeUpdated' : lastTimeUpdated,
        'needToChangePassword' : needToChangePassword
    });
  }

  static Map<String, String> warningMessageFromUserCreationErrorMessage = {
    'The email address is already in use by another account.' : 'البريد الالكترونيي يخص حسابا ٱخر',
    'The password must be a string with at least 6 characters.' : 'need at least 6 characters',
    'The email address is improperly formatted.' : 'email format is invalid'
  };

}