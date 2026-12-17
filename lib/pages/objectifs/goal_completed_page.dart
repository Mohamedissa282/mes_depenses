import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/navigation/butom_navigation_bar.dart';


import 'package:mes_depenses/provider/user_provider.dart';
import 'package:mes_depenses/widget/objectif_buton.dart';
import 'package:provider/provider.dart';

class GoalCompletedPage extends StatefulWidget {
  final String idObjectif;
  const GoalCompletedPage({super.key, required this.idObjectif});

  @override
  State<GoalCompletedPage> createState() => _GoalCompletedPageState();
}

class _GoalCompletedPageState extends State<GoalCompletedPage> {
  Stream<QuerySnapshot> getHistoriqe() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    return FirebaseFirestore.instance
        .collection('users')
        .doc(userProvider.idUser)
        .collection('objectifs')
        .doc(widget.idObjectif)
        .collection('historique')
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: AppColors.background,

      body: StreamBuilder(
        stream: getHistoriqe(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return CircularProgressIndicator();
          }

          if (snapshot.data!.docs.isEmpty) {
            return Text("Aucune historique");
          }

          final historique = snapshot.data!.docs.first;
          final nomObjectif = historique['nomObjectif'];
          final int nbrVersement = historique['nbVersements'];
          final double montantCible = (historique['montantCible'] as num)
              .toDouble();
          final int joursAvance = historique['joursAvance'];
          final int dureeMois = historique['dureeMois'];

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWith * 0.035,
              vertical: screenHeigth * 0.13,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Center(
                      child: Container(
                        height: screenHeigth * 0.15,
                        width: screenWith * 0.32,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: screenWith * 0.14,
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeigth * 0.015),
                    Text(
                     S.of(context).objective_achieved,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: screenWith * 0.049,
                      ),
                    ),
                    SizedBox(height: screenHeigth * 0.015),
                    Text(
                      "${S.of(context).you_saved} ${montantCible} ${userProvider.currencySymbole} pour ${nomObjectif}",
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.bold,
                        fontSize: screenWith * 0.039,
                      ),
                    ),
                    SizedBox(height: screenHeigth * 0.010),
                    Text(
                     S.of(context).congratulations,
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.bold,
                        fontSize: screenWith * 0.041,
                      ),
                    ),
                    SizedBox(height: screenHeigth * 0.040),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: screenHeigth * 0.070,
                            width: screenWith * 0.26,
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  "${dureeMois} ${S.of(context).months}",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWith * 0.039,
                                  ),
                                ),
                                Text(
                                  S.of(context).duration,
                                  style: TextStyle(
                                    color: AppColors.textMuted,
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWith * 0.038,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: screenWith * 0.027),
                        Expanded(
                          child: Container(
                            height: screenHeigth * 0.070,
                            width: screenWith * 0.26,
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  "${nbrVersement}",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWith * 0.039,
                                  ),
                                ),
                                Text(
                                  S.of(context).installments,
                                  style: TextStyle(
                                    color: AppColors.textMuted,
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWith * 0.038,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: screenWith * 0.027),
                        Expanded(
                          child: Container(
                            height: screenHeigth * 0.070,
                            width: screenWith * 0.26,
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  "${joursAvance} ${S.of(context).days}",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWith * 0.039,
                                  ),
                                ),
                                Text(
                                 S.of(context).in_advance,
                                  style: TextStyle(
                                    color: AppColors.textMuted,
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWith * 0.038,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                Column(
                  children: [
                    ObjectifButon(
                      child: Center(
                        child: Text(
                          S.of(context).view_my_objectives,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: screenWith * 0.039,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      onTap: () {

                        Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=> ButomNavigationBarPage(initialIndex: 3,)), (_)=> false);
                        
                      },
                      bkgColor: AppColors.primary,
                      colorText: Colors.white,
                    ),
                    
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
