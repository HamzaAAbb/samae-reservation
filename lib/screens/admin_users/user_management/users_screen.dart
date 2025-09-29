import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:untitled/screens/admin_users/user_management/create_new_user_screen.dart';
import 'package:untitled/utilities/administration/user_management/reusable_user_information_bar.dart';
import 'package:untitled/utilities/administration/user_management/user_information.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  /*
  List<UserInformation> listOfUsers = [
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: false,
    ),
    UserInformation(
      email: "hamza@gmail.com",
      fullName: "حمزة عبابو",
      isAdmin: true,
      phoneNumber: "0612345678",
      gender: false,
      accountActivated: true,
    ),
  ];
*/

/*
  List<Widget> listViewItems() {
    List<Widget> res = [const SizedBox(height: 80)];

    for (UserInformation user in listOfUsers) {
      res.add(ReusableUserInformationBar(user: user, docId: '',));
    }


    return res;
  }
*/
  late Stream<QuerySnapshot> _streamOfUsers;


  @override
  void initState() {
    super.initState();
    _streamOfUsers = FirebaseFirestore.instance.collection('users').orderBy('lastTimeUpdated', descending: true).snapshots();
  }

  UserInformation getUserInformationObjectFromJSON(Map<String, dynamic> data){
    return UserInformation(email: data['email'], fullName: data['full-name'], isAdmin: data['userIsAdmin'], phoneNumber: data['phone-number'], gender: data['gender'], accountActivated: data['accountIsActivated'], needToChangePassword: data['needToChangePassword']);
  }

  @override
  void dispose() {
    _streamOfUsers.drain();
    super.dispose();
  }

  List<Widget> _listOfUsersWidgetForListView = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(height: 80),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: _streamOfUsers,
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      List documentsList = snapshot.data!.docs;
                      _listOfUsersWidgetForListView = [];
                      for (DocumentSnapshot document in documentsList){
                        Map<String, dynamic> data = document
                            .data() as Map<String, dynamic>;
                        _listOfUsersWidgetForListView.add(ReusableUserInformationBar(user: getUserInformationObjectFromJSON(data), docId: document.id,));
                      }
                      return ListView.builder(
                        itemCount: documentsList.length,
                        itemBuilder: (context, index){
                          return _listOfUsersWidgetForListView[index];
                        },
                      );
                    }
                    return const SpinKitFadingCircle(
                      color: Color(0xFF699BF7),
                      size: 60,
                    );
                  },
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CreateNewUserScreen(),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 5, 20, 15),
                        decoration: BoxDecoration(boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 0.25,
                            blurRadius: 2,
                            offset: const Offset(3, 4),
                          ),
                        ], shape: BoxShape.circle),
                        child: const CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.add_task,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            Container(
              height: 65,
              color: const Color(0xFF001645),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'إدارة المستخدمين',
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
