import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/user_management/update_existing_user_screen.dart';
import 'package:untitled/utilities/administration/user_management/user_information.dart';




class UserInformationsWidgetFromDocID extends StatelessWidget {
  const UserInformationsWidgetFromDocID({super.key, required this.docId});

  final String docId;

  UserInformation getUserInformationObjectFromJSON(Map<String, dynamic> data){
    return UserInformation(email: data['email'], fullName: data['full-name'], isAdmin: data['userIsAdmin'], phoneNumber: data['phone-number'], gender: data['gender'], accountActivated: data['accountIsActivated'], needToChangePassword: data['needToChangePassword']);
  }


  @override
  Widget build(BuildContext context) {

    CollectionReference users = FirebaseFirestore.instance.collection('users');
    return FutureBuilder<DocumentSnapshot>(
      future: users.doc(docId).get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done){
          Map<String, dynamic> data = snapshot.data!.data() as Map<String, dynamic>;
          return ReusableUserInformationBar(user: getUserInformationObjectFromJSON(data), docId: docId,);
        } else {
          return const Text('جار التحميل ...', textAlign: TextAlign.left, style: TextStyle(fontFamily: "Amiri"),);
        }
      },
    );
  }
}


class LoadingAlternative extends StatefulWidget {
  const LoadingAlternative({super.key});

  @override
  State<LoadingAlternative> createState() => _LoadingAlternativeState();
}

class _LoadingAlternativeState extends State<LoadingAlternative> {
  @override
  Widget build(BuildContext context) {
    Color darkColor = Colors.white38;
    Color lightColor = Colors.white70;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 40,
            decoration: BoxDecoration(
              color: lightColor,
              shape: BoxShape.circle
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    width: 50,
                    height: 25,
                    decoration: BoxDecoration(
                      color: lightColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  Container(
                    width: 70,
                    height: 25,
                    decoration: BoxDecoration(
                      color: lightColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 15),
              Container(
                width: 55,
                decoration: BoxDecoration(
                  color: lightColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class ReusableUserInformationBar extends StatefulWidget {
  const ReusableUserInformationBar({
    super.key,
    required this.user,
    required this.docId,
});
  
  final UserInformation user;
  final String docId;

  @override
  State<ReusableUserInformationBar> createState() => _ReusableUserInformationBarState();
}

class _ReusableUserInformationBarState extends State<ReusableUserInformationBar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
      child: Column(
        children: [
          GestureDetector(
            onTap: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UpdateExistingUserScreen(user: widget.user, docID: widget.docId,),
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (widget.user.accountActivated) Image.asset(
                    "assets/images/24.png",
                  width: 40,
                ) else Image.asset(
                    "assets/images/25.png",
                  width: 37.5,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          (widget.user.isAdmin)? "مسؤول" : "مستخدم",
                          style: const TextStyle(
                            fontFamily: "Amiri",
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              widget.user.fullName,
                              style: const TextStyle(
                                fontFamily: "Amiri",
                                fontSize: 18,
                                fontWeight: FontWeight.bold
                              ),
                            ),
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
                      child: Image.asset((widget.user.gender)? "assets/images/13.png" : "assets/images/14.png", width: 60,),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Container(
            height: 1,
            color: const Color(0xFFD9D9D9),
          ),
        ],
      ),
    );
  }
}
