import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/provider/notification_provider.dart';
import 'package:mes_depenses/widget/objectif_buton.dart';
import 'package:provider/provider.dart';

class NotificationsPage extends StatefulWidget {
  const new({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  Future<void> addNotifi50(bool val) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        return;
      }
      final uid = user.uid;
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('settings')
          .doc('notifications')
          .set({'notif50': val}, SetOptions(merge: true));
    } catch (e) {
      print(e);
    }
  }

  Future<void> addNotifi70(bool val) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        return;
      }
      final uid = user.uid;
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('settings')
          .doc('notifications')
          .set({'notif70': val}, SetOptions(merge: true));
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    final provider = Provider.of<NotificationProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.background,

       appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.primaryLight,
        title: Text(
           S.of(context).notifications,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: screenWidth * 0.052,
            color: Colors.white,
          ),
        ),
      ),
     
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.045,
            vertical: screenHeigth * 0.025,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).notify_me_when,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.037,
                    ),
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).budget_80_percent,
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,fontSize: screenWidth * 0.037
                            ),
                          ),
                          Text(
                             S.of(context).enable_by_default,
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Checkbox(
                        activeColor: AppColors.primary,
                        value: true,
                        onChanged: (val) {},
                      ),
                    ],
                  ),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                             S.of(context).budget_exceeded,
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,fontSize: screenWidth * 0.037
                            ),
                          ),
                          Text(
                             S.of(context).enable_by_default,
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Checkbox(
                        activeColor: AppColors.primary,
                        value: true,
                        onChanged: (val) {},
                      ),
                    ],
                  ),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).budget_70_percent,
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,fontSize: screenWidth * 0.037
                            ),
                          ),
                          Text(
                             S.of(context).budget_example_70,
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Checkbox(
                        activeColor: AppColors.primary,
                        value: provider.notif70,
                        onChanged: (val) {
                          provider.addNotif70(val!);
                          addNotifi70(val);
                        },
                      ),
                    ],
                  ),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                             S.of(context).budget_50_percent,
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,fontSize: screenWidth * 0.037
                            ),
                          ),
                          Text(
                           S.of(context).budget_example_50,
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Checkbox(
                        activeColor: AppColors.primary,
                        value: provider.notif50,

                        onChanged: (val) {
                          provider.addNotif50(val!);
                          addNotifi50(val);
                        },
                      ),
                    ],
                  ),
                  Divider(height: 2, color: Colors.grey),
                  SizedBox(height: screenHeigth * 0.020),
                  Text(
                     S.of(context).notification_permission_message,
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,fontSize: screenWidth * 0.037
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
