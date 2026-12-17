import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/color/categorie_color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/objectifs/goal_detail_page.dart';
import 'package:mes_depenses/provider/user_provider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';

class ListGoalsPage extends StatefulWidget {
  const ListGoalsPage({super.key});

  @override
  State<ListGoalsPage> createState() => _ListObjectifsPageState();
}

class _ListObjectifsPageState extends State<ListGoalsPage> {
  Stream<QuerySnapshot> getGoal(String uid) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('objectifs')
        .where('status', isEqualTo: 'encours')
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
                  S.of(context).no_active_objectives,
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
            double montantActuelle = objectif['montantActuel'];
            double percent = montantCible == 0
                ? 0
                : montantActuelle / montantCible;
            percent = percent.clamp(0.0, 1.0);
            final dateLimit = (objectif['dateLimit'] as Timestamp).toDate();
            final bool enRetard = DateTime.now().isAfter(dateLimit);
            int montantConseille = objectif['montantConseille'];
             final categorie = objectif['categorie'];
            IconData catIcon = BaktaCegoryStyle.getGoalIcon(categorie);
            return Column(
              children: [
             //   SizedBox(height: screenHeigth * 0.011),
                Container(
                  width: double.infinity,
                  height: screenHeigth * 0.18,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(screenWith * 0.034),
                  ),

                  child: Padding(
                    padding: EdgeInsets.all(9.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CircularPercentIndicator(
                                  radius: 36,
                                  lineWidth: 8,
                                  percent: percent,
                                  circularStrokeCap: CircularStrokeCap.round,
                                  progressColor: const Color(
                                    0xFF1565C0,
                                  ), // bleu foncé
                                  backgroundColor: const Color(
                                    0xFFC5DEF8,
                                  ), // bleu clair (partie vide)
                                  center:  Icon(
                                    catIcon,
                                    color: Color(0xFF1565C0),
                                    size: 28,
                                  ),
                                ),
                                SizedBox(width: screenWith * 0.039),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      nomObjectif,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: screenWith * 0.042,
                                      ),
                                    ),
                                    SizedBox(height: screenHeigth * 0.007),
                                    Text(
                                      "${montantActuelle} ${userProvider.currencySymbole}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                        fontSize: screenWith * 0.042,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => GoalDetailPage(
                                      idObjectif: id,
                                      nomObjectif: nomObjectif,
                                      montantConseille: montantConseille,
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                height: screenHeigth * 0.047,
                                width: screenWith * 0.30,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: AppColors.primary,
                                    width: 1,
                                  ),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add, color: AppColors.primary),
                                      SizedBox(width: screenWith * 0.020),
                                      Text(
                                        S.of(context).add,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primary,
                                          fontSize: screenWith * 0.039,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: screenHeigth * 0.016),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: screenHeigth * 0.041,
                              width: screenWith * 0.30,
                              decoration: BoxDecoration(
                                color: enRetard
                                    ? Colors.red.shade100
                                    : Color(0xFFDAEBE7),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Center(
                                child: Text(
                                  enRetard ? S.of(context).overdue : S.of(context).on_track,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: enRetard
                                        ? Colors.red
                                        : AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              "${S.of(context).deadline} : ${DateFormat('dd / MM / yyyy').format((objectif['dateLimit'] as Timestamp).toDate())}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
