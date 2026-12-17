import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/color/categorie_color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/navigation/butom_navigation_bar.dart';

import 'package:mes_depenses/provider/budget_provider.dart';
import 'package:mes_depenses/provider/notification_provider.dart';
import 'package:mes_depenses/provider/user_provider.dart';
import 'package:mes_depenses/services/notification_service.dart';

import 'package:mes_depenses/widget/awesome_dialog_succes.dart';
import 'package:provider/provider.dart';


class AjouteDepense extends StatefulWidget {
  final bool isEdit;
  final String? expenseId;
  final double? montant;
  final String? note;
  final String? categorie;
  const AjouteDepense({
    super.key,
    this.isEdit = false,
    this.expenseId,
    this.montant,
    this.note,
    this.categorie,
  });

  @override
  State<AjouteDepense> createState() => _AjouteDepenseState();
}

class _AjouteDepenseState extends State<AjouteDepense> {
  @override
  void initState() {
    super.initState();
    if (widget.isEdit) {
      montantController.text = widget.montant.toString();
      noteController.text = widget.note ?? "";
      selectedCategorie = widget.categorie ?? "sorties";
    }
  }

  TextEditingController montantController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  GlobalKey<FormState> key = GlobalKey();
  String selectedCategorie = "sorties";
  DateTime dateTime = new DateTime.now();

  bool isLoading = false;

  Future<void> ajouteDepense() async {
    try {
      setState(() {
        isLoading = true;
      });

      final budgetProvider = Provider.of<Budgetprovider>(
        context,
        listen: false,
      );
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final notifProvider = Provider.of<NotificationProvider>(
        context,
        listen: false,
      );

      DateTime now = DateTime.now();
      String moisActuel = DateFormat('MMMM', 'fr_FR').format(now);
      int anneeActuelle = now.year;
      double ancienTotal = budgetProvider.totalDepense;

      double ancienPourcentage = (ancienTotal / userProvider.budegtMax) * 100;

      await FirebaseFirestore.instance
          .collection("users")
          .doc(userProvider.idUser)
          .collection("expenses")
          .add({
            "montant": double.tryParse(montantController.text) ?? 0.0,
            "categorie": selectedCategorie,
            "note": noteController.text.trim(),
            "date": now,
            "mois": moisActuel,
            "annee": anneeActuelle,
          });

      setState(() {
        isLoading = false;
      });

      await budgetProvider.chargerDepensesDuMois(
        userProvider.idUser,
        userProvider.budegtMax,
      );

      double nouvelleTotal = budgetProvider.totalDepense;

      double nouvellePourcentage =
          (nouvelleTotal / userProvider.budegtMax) * 100;

      if (ancienTotal <= userProvider.budegtMax &&
          nouvelleTotal >= userProvider.budegtMax) {
        await NotificationService.showBudgetNotification();
      }

      if (notifProvider.notif50 &&
          ancienPourcentage < 50 &&
          nouvellePourcentage >= 50) {
        await NotificationService.show50BudgetNotification();
      }

      if (notifProvider.notif70 &&
          ancienPourcentage < 70 &&
          nouvellePourcentage >= 70) {
        await NotificationService.show70BudgetNotification();
      }

      if (ancienPourcentage < 80 && nouvellePourcentage >= 80) {
        await NotificationService.show80BudgetNotification();
      }
      ShowDialogSucces(context, S.of(context).depensePage11);
    } catch (e) {
      print("###################### ${e}");
    }
  }

  Future<void> updateExpense() async {
    try {
      setState(() {
        isLoading = true;
      });

      final budgetProvider = Provider.of<Budgetprovider>(
        context,
        listen: false,
      );
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final notifProvider = Provider.of<NotificationProvider>(
        context,
        listen: false,
      );

      DateTime now = DateTime.now();
      String moisActuel = DateFormat('MMMM', 'fr_FR').format(now);
      int anneeActuelle = now.year;
      double ancienTotal = budgetProvider.totalDepense;

      double ancienPourcentage = (ancienTotal / userProvider.budegtMax) * 100;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(userProvider.idUser)
          .collection('expenses')
          .doc(widget.expenseId)
          .update({
            "montant": double.tryParse(montantController.text) ?? 0.0,
            "categorie": selectedCategorie,
            "note": noteController.text.trim(),
            "date": now,
            "mois": moisActuel,
            "annee": anneeActuelle,
          });

      setState(() {
        isLoading = false;
      });

      await budgetProvider.chargerDepensesDuMois(
        userProvider.idUser,
        userProvider.budegtMax,
      );

      double nouvelleTotal = budgetProvider.totalDepense;

      double nouvellePourcentage =
          (nouvelleTotal / userProvider.budegtMax) * 100;

      if (ancienTotal <= userProvider.budegtMax &&
          nouvelleTotal >= userProvider.budegtMax) {
        await NotificationService.showBudgetNotification();
      }

      if (notifProvider.notif50 &&
          ancienPourcentage < 50 &&
          nouvellePourcentage >= 50) {
        await NotificationService.show50BudgetNotification();
      }

      if (notifProvider.notif70 &&
          ancienPourcentage < 70 &&
          nouvellePourcentage >= 70) {
        await NotificationService.show70BudgetNotification();
      }

      if (ancienPourcentage < 80 && nouvellePourcentage >= 80) {
        await NotificationService.show80BudgetNotification();
      }
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        (MaterialPageRoute(
          builder: (_) => ButomNavigationBarPage(initialIndex: 0),
        )),
        (_) => false,
      );
    } catch (e) {
      print("###################### ${e}");
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    final budgetProvider = Provider.of<Budgetprovider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    final moisActuel = DateFormat(
      'MMMM',
      Localizations.localeOf(context).toString(),
    ).format(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.primaryLight,
        title: Text(
          widget.isEdit
              ? "${S.of(context).edit_expense}"
              : S.of(context).depensePage1,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: screenWith * 0.052,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWith * 0.043,
            vertical: screenHeigth * 0.022,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.isEdit
                        ? "${S.of(context).amount_added}"
                        : S.of(context).depensePage2,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWith * 0.036,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: screenHeigth * 0.010),
                  TextFormField(
                    controller: montantController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return S.of(context).depensePage3;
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
                        borderRadius: BorderRadius.circular(screenWith * 0.032),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  SizedBox(height: screenHeigth * 0.040),
                  Text(
                    S.of(context).depensePage4,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWith * 0.040,
                    ),
                  ),
                  SizedBox(height: screenHeigth * 0.010),
                  Wrap(
                    spacing: screenWith * 0.016,
                    runSpacing: screenHeigth * 0.012,
                    children: [
                      Categorie("sorties"),
                      Categorie("etudes"),
                      Categorie("restaurant"),
                      Categorie("transport"),
                      Categorie("santé"),
                      Categorie("sport"),
                      Categorie("autres"),
                    ],
                  ),
                  SizedBox(height: screenHeigth * 0.046),

                  Text(
                    widget.isEdit ? "Note" : S.of(context).depensePage5,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWith * 0.040,
                    ),
                  ),
                  SizedBox(height: screenHeigth * 0.012),
                  TextFormField(
                    controller: noteController,
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: S.of(context).depensePage6,
                      hintStyle: TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(screenWith * 0.032),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeigth * 0.13),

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
                          budgetProvider.resteBudget <= 0
                              ? "${S.of(context).depensePage7} ${userProvider.budegtMax} ${userProvider.currencySymbole} ${S.of(context).depensePage12}"
                              : "${S.of(context).depensePage8} ${budgetProvider.resteBudget} ${userProvider.currencySymbole} ${S.of(context).depensePage9} ${moisActuel}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWith * 0.034,
                            color: AppColors.primaryLight,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: screenHeigth * 0.020),
                  InkWell(
                    onTap: () async {
                      if (!key.currentState!.validate()) return;

                      if (widget.isEdit) {
                        await updateExpense();
                      } else {
                        await ajouteDepense();

                        montantController.clear();
                        noteController.clear();

                        setState(() {
                          selectedCategorie = "sorties";
                        });
                      }
                    },
                    child: Container(
                      height: screenHeigth * 0.062,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(screenWith * 0.032),
                      ),
                      child: Center(
                        child: isLoading
                            ? SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                widget.isEdit
                                    ? S.of(context).edit
                                    : S.of(context).depensePage10,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenWith * 0.040,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget Categorie(String nom) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    bool isSelected = selectedCategorie == nom;
    return InkWell(
      onTap: () {
        setState(() {
          selectedCategorie = nom;
        });
      },
      child: Container(
        height: screenHeigth * 0.053,
        width: screenWith * 0.21,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(screenWith * 0.065),
        ),
        child: Center(
          child: Text(
            BaktaCegoryStyle.getExpenseCategoryName(context, nom),
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
