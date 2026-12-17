import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/provider/user_provider.dart';
import 'package:mes_depenses/utils/date_formatter2.dart';
import 'package:mes_depenses/widget/awesome_dialog_error.dart';
import 'package:provider/provider.dart';

class DetailsObjectifAtteint extends StatefulWidget {
  final String idObjectif;
  final String nomObjectif;
  const DetailsObjectifAtteint({
    super.key,
    required this.idObjectif,
    required this.nomObjectif,
  });

  @override
  State<DetailsObjectifAtteint> createState() => _DetailsObjectifAtteintState();
}

class _DetailsObjectifAtteintState extends State<DetailsObjectifAtteint> {
  bool isLoading = false;
  Future<void> deleteGoal() async {
    try {
      setState(() {
        isLoading = true;
      });

      final userProvider = Provider.of<UserProvider>(context, listen: false);

      final objectifRef = FirebaseFirestore.instance
          .collection('users')
          .doc(userProvider.idUser)
          .collection('objectifs')
          .doc(widget.idObjectif);

      final versements = await objectifRef.collection('versements').get();

      final batch = FirebaseFirestore.instance.batch();

      for (var doc in versements.docs) {
        batch.delete(doc.reference);
      }

      batch.delete(objectifRef);

      await batch.commit();

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      print("Erreur suppression : $e");
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Stream<DocumentSnapshot> getGoal() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    return FirebaseFirestore.instance
        .collection('users')
        .doc(userProvider.idUser)
        .collection('objectifs')
        .doc(widget.idObjectif)
        .snapshots();
  }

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

  Stream<QuerySnapshot> getVersements() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    return FirebaseFirestore.instance
        .collection('users')
        .doc(userProvider.idUser)
        .collection('objectifs')
        .doc(widget.idObjectif)
        .collection('versements')
        .orderBy('date', descending: true)
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.primaryLight,
        title: Text(
          widget.nomObjectif,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: screenWith * 0.048,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: screenHeigth * 0.030,
          horizontal: screenWith * 0.025,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StreamBuilder(
              stream: getHistoriqe(),
              builder: (context, snapshot) {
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
                            fontSize: screenWith * 0.040,
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                final doc = snapshot.data!.docs.first;
                int nbrMois = doc['dureeMois'];
                int joursAvance = doc['joursAvance'];
                int nbVersements = doc['nbVersements'];
                return Row(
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
                              "${nbrMois} ${S.of(context).months}",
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
                              "${nbVersements}",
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
                );
              },
            ),

            SizedBox(height: screenHeigth * 0.019),

            StreamBuilder<DocumentSnapshot>(
              stream: getGoal(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }

                if (!snapshot.data!.exists) {
                  return const Text("Objectif introuvable");
                }

                final objectif = snapshot.data!.data() as Map<String, dynamic>;
                final Timestamp timestamp = objectif['dateAtteint'];
                final Timestamp timestamp2 = objectif['createdAt'];
                final Timestamp timestamp3 = objectif['dateLimit'];

                final DateTime dateAtteint = timestamp.toDate();
                final DateTime createdAt = timestamp2.toDate();
                final DateTime dateLimit = timestamp3.toDate();
                final categorie = objectif['categorie'];
                return Container(
                  padding: EdgeInsets.all(15),
                  width: double.infinity,
                  height: screenHeigth * 0.27,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).created_on,
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWith * 0.038,
                            ),
                          ),
                          Text(
                            formatDate2(createdAt, context),
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWith * 0.038,
                            ),
                          ),
                        ],
                      ),
                      Divider(),
                      SizedBox(height: screenHeigth * 0.005),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).achieved_on,
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWith * 0.038,
                            ),
                          ),
                          Text(
                            formatDate2(dateAtteint, context),
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWith * 0.038,
                            ),
                          ),
                        ],
                      ),
                      Divider(),
                      SizedBox(height: screenHeigth * 0.005),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).deadline,
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWith * 0.038,
                            ),
                          ),
                          Text(
                            formatDate2(dateLimit, context),
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWith * 0.038,
                            ),
                          ),
                        ],
                      ),
                      Divider(),
                      SizedBox(height: screenHeigth * 0.005),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).category,
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWith * 0.038,
                            ),
                          ),
                          Text(
                            categorie,
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWith * 0.038,
                            ),
                          ),
                        ],
                      ),
                      Divider(),
                    ],
                  ),
                );
              },
            ),

            SizedBox(height: screenHeigth * 0.025),

            Text(
              S.of(context).payment_history,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: screenWith * 0.037,
              ),
            ),
            SizedBox(height: screenHeigth * 0.012),
            Expanded(
              child: Container(
                width: double.infinity,
                height: screenHeigth * 0.20,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),
                ),
                child: StreamBuilder<QuerySnapshot>(
                  stream: getVersements(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(
                        child: Center(
                          child: SizedBox(
                            width: screenWith * 0.06,
                            height: screenHeigth * 0.028,
                            child: CircularProgressIndicator(
                              strokeWidth: screenWith * 0.005,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      );
                    }
                    final versements = snapshot.data!.docs;
                    if (versements.isEmpty) {
                      return Center(
                        child: Text(
                          S.of(context).no_payments,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWith * 0.038,
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      separatorBuilder: (_, __) => const Divider(),
                      itemCount: versements.length,

                      itemBuilder: (context, index) {
                        final versement = versements[index];
                        final montant = (versement['montant'] as num)
                            .toDouble();

                        final date = (versement['date'] as Timestamp).toDate();
                        final date1 = formatDate2(date, context);
                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  date1,
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: screenWith * 0.038,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "+ $montant ${userProvider.currencySymbole}",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: screenWith * 0.038,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),

            SizedBox(height: screenHeigth * 0.015),
            InkWell(
              onTap: () {
                ShowDialogInfo(
                  context,
                  S.of(context).delete_objective_confirmation,
                  S.of(context).delete_objective_message,
                  () async {
                    Navigator.pop(context);
                    await deleteGoal();
                  },
                  () {},
                );
              },
              child: Container(
                height: screenHeigth * 0.065,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.red, width: 1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: isLoading
                      ? SizedBox(
                          width: screenWith * 0.06,
                          height: screenHeigth * 0.028,
                          child: CircularProgressIndicator(
                            strokeWidth: screenWith * 0.005,
                            color: Colors.red,
                          ),
                        )
                      : Text(
                          S.of(context).delete_objective,
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: screenWith * 0.039,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
