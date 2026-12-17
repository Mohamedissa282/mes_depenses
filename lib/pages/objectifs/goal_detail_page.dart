import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/objectifs/goal_completed_page.dart';
import 'package:mes_depenses/provider/user_provider.dart';
import 'package:mes_depenses/widget/awesome_dialog_error.dart';
import 'package:mes_depenses/widget/objectif_buton.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';

class GoalDetailPage extends StatefulWidget {
  final String idObjectif;
  final String nomObjectif;
  final int montantConseille;
  const GoalDetailPage({
    super.key,
    required this.idObjectif,
    required this.nomObjectif,
    required this.montantConseille,
  });

  @override
  State<GoalDetailPage> createState() => _GoalDetailPageState();
}

class _GoalDetailPageState extends State<GoalDetailPage> {
  TextEditingController montantController = TextEditingController();
  GlobalKey<FormState> key = GlobalKey();
  bool isLoading = false;

  Future<void> addGoal() async {
    try {
      setState(() {
        isLoading = true;
      });

      final userProvider = Provider.of<UserProvider>(context, listen: false);

      final montant = double.parse(montantController.text);

      final objectifRef = FirebaseFirestore.instance
          .collection('users')
          .doc(userProvider.idUser)
          .collection('objectifs')
          .doc(widget.idObjectif);

      await objectifRef.collection('versements').add({
        'montant': montant,
        'date': Timestamp.now(),
      });

      await objectifRef.update({
        'montantActuel': FieldValue.increment(montant),
      });
      final doc = await objectifRef.get();

      final montantActuel = (doc['montantActuel'] as num).toDouble();

      final montantCible = (doc['montantCible'] as num).toDouble();

      if (montantActuel >= montantCible) {
        await objectifRef.update({
          'status': 'atteint',
          'dateAtteint': Timestamp.now(),
        });

        final createAt = (doc['createdAt'] as Timestamp).toDate();
        final dateLimit = (doc['dateLimit'] as Timestamp).toDate();
        final dateAtteint = DateTime.now();

        final dureJours = dateAtteint.difference(createAt).inDays;
        final dureeMois = (dureJours / 30).floor();

        final joursAvance = dateLimit.difference(dateAtteint).inDays;

        final versements = await objectifRef.collection('versements').get();
        final nbVersements = versements.docs.length;

        await objectifRef.collection('historique').add({
          'nomObjectif': doc['nom'],
          'montantCible': montantCible,
          'dateAtteint': Timestamp.now(),
          'dureeMois': dureeMois,
          'joursAvance': joursAvance,
          'nbVersements': nbVersements,
        });

        await objectifRef.update({'dateAteint': dateAtteint});
        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => GoalCompletedPage(idObjectif: widget.idObjectif),
          ),
        );

        return;
      }

      setState(() {
        isLoading = false;
      });

      montantController.clear();

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      print(e);

      setState(() {
        isLoading = false;
      });
    }
  }

  Stream<DocumentSnapshot> getObjectif() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    return FirebaseFirestore.instance
        .collection('users')
        .doc(userProvider.idUser)
        .collection('objectifs')
        .doc(widget.idObjectif)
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
  // suppression objectif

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

  void ajouterArgent() {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;

    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: Form(
                key: key,
                child: Column(
                  // mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).add_money,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWith * 0.038,
                        color: AppColors.text,
                      ),
                    ),
                    SizedBox(height: screenHeigth * 0.025),

                    TextFormField(
                      controller: montantController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.of(context).depensePage3;
                        }
                        final val = double.tryParse(value);
                        if (val == null) {
                          return S.of(context).amount_not_added;
                        }
                        if (val <= 0) {
                          return S.of(context).amount_must_be_greater_than_zero;
                        }
                      },
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText:
                            "0 ${Provider.of<UserProvider>(context).currencySymbole}",
                        hintStyle: TextStyle(color: Colors.black),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.primary,
                            width: 5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.border,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeigth * 0.025),
                    ObjectifButon(
                      onTap: () async {
                        if (key.currentState!.validate()) {
                          setModalState(() {
                            isLoading = true;
                          });

                          await addGoal();

                          setModalState(() {
                            isLoading = false;
                          });
                        }
                      },
                      child: Center(
                        child: isLoading
                            ? SizedBox(
                                width: screenWith * 0.06,
                                height: screenHeigth * 0.028,
                                child: CircularProgressIndicator(
                                  strokeWidth: screenWith * 0.005,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                               S.of(context).add_money,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: screenWith * 0.039,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                      bkgColor: Colors.black,
                      colorText: Colors.white,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(
          widget.nomObjectif,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: screenWith * 0.048,
          ),
        ),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: getObjectif(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.data!.exists) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          final data = snapshot.data!.data() as Map<String, dynamic>;

          final montantActuel = (data['montantActuel'] as num).toDouble();

          final montantCible = (data['montantCible'] as num).toDouble();

          final reste = montantCible - montantActuel;
          double percent = montantCible == 0 ? 0 : montantActuel / montantCible;

          // Ne jamais dépasser 100 %
          percent = percent.clamp(0.0, 1.0);

          // Texte en pourcentage
          int percentText = (percent * 100).toInt();

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWith * 0.043,
                vertical: screenHeigth * 0.025,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xFF0E8A72),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            CircularPercentIndicator(
                              radius: 58,
                              lineWidth: 12,
                              percent: percent,
                              circularStrokeCap: CircularStrokeCap.round,
                              progressColor: Colors.white,
                              backgroundColor: Colors.white24,
                              center: Text(
                                "${percentText} %",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                ),
                              ),
                            ),
                            Text(
                              "${montantActuel} ${userProvider.currencySymbole}",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              "${S.of(context).objective} : ${"${montantCible}"} ${userProvider.currencySymbole} ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "${S.of(context).remaining} ${reste} ${userProvider.currencySymbole}",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeigth * 0.015),
                  Container(
                    height: screenHeigth * 0.065,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(screenWith * 0.032),
                      color: Color(0xFFD9EEE9),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(9.0),
                      child: Center(
                        child: Text(
                          "${S.of(context).i_recommend_adding} ${widget.montantConseille} ${userProvider.currencySymbole} ${S.of(context).every_5_days}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWith * 0.034,
                            color: AppColors.primaryLight,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: screenHeigth * 0.023),

                  Text(
                    S.of(context).payment_history,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: screenWith * 0.040,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: screenHeigth * 0.015),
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
                                  fontSize: screenWith * 0.038,color: AppColors.textMuted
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

                              final date = (versement['date'] as Timestamp)
                                  .toDate();
                              return Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "${date.day}/${date.month}/${date.year}",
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
                  ObjectifButon(
                    child: Center(
                      child: Text(
                        S.of(context).add_money,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWith * 0.039,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    onTap: () {
                      ajouterArgent();
                    },
                    bkgColor: AppColors.primary,
                    colorText: Colors.white,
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
        },
      ),
    );
  }
}
