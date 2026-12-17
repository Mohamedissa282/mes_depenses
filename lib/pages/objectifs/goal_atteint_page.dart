import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/color/categorie_color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/objectifs/details_objectif_atteint.dart';
import 'package:mes_depenses/pages/objectifs/goal_detail_page.dart';
import 'package:mes_depenses/provider/user_provider.dart';
import 'package:mes_depenses/utils/date_formatter.dart';
import 'package:mes_depenses/utils/date_formatter2.dart';
import 'package:provider/provider.dart';

class GoalAtteintPage extends StatefulWidget {
  const GoalAtteintPage({super.key});

  @override
  State<GoalAtteintPage> createState() => _GoalAtteintPageState();
}

class _GoalAtteintPageState extends State<GoalAtteintPage> {
  Stream<QuerySnapshot> getGoal(String uid) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('objectifs')
        .where('status', isEqualTo: 'atteint')
        .snapshots();
  }

  Stream<QuerySnapshot> getHistorique(String uid) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('objectifs')
        .where('status', isEqualTo: 'atteint')
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return StreamBuilder(
      stream: getGoal(userProvider.idUser),

      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: SizedBox(
              width: screenWith * 0.06,
              height: screenHeigth * 0.028,
              child: CircularProgressIndicator(
                strokeWidth: screenWith * 0.005,
                color: AppColors.primary,
              ),
            ),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: screenHeigth * 0.038),

                Text(
                  S.of(context).no_completed_objectives,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: screenWith * 0.037,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        }

        final objectifs = snapshot.data!.docs;

        return ListView.builder(
          itemCount: objectifs.length,

          itemBuilder: (context, index) {
            final objectif = objectifs[index];
            String id = objectif.id;
            String nomObjectif = objectif['nom'];
            double montantCible = objectif['montantCible'];

          final Timestamp timestamp = objectif['dateAtteint'];
            final DateTime dateAtteint = timestamp.toDate();
            final categorie = objectif['categorie'];
            Color bgIcon = BaktaCegoryStyle.getGoalBackground(categorie);

            IconData catIcon = BaktaCegoryStyle.getGoalIcon(categorie);
            Color iconColor = BaktaCegoryStyle.getGoalIconColor(categorie);

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      children: [
                        Container(
                          height: screenHeigth * 0.050,
                          width: screenWith * 0.11,
                          decoration: BoxDecoration(
                            color: bgIcon,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Icon(catIcon, color: iconColor, size: 20,),
                        ),
                        SizedBox(width: screenWith * 0.028),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${nomObjectif}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: screenWith * 0.041,
                              ),
                            ),
                            Text(
                              "${S.of(context).achieved} ${formatDate2(dateAtteint, context)}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: screenWith * 0.036,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Text(
                          "${montantCible} ${userProvider.currencySymbole}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWith * 0.043,
                            color: AppColors.primary,
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => DetailsObjectifAtteint(
                                  idObjectif: id,
                                  nomObjectif: nomObjectif,
                                ),
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.chevron_right,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                Divider(),
                SizedBox(height: screenHeigth * 0.012),
              ],
            );
          },
        );
      },
    );
  }
}
