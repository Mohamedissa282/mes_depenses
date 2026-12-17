import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/provider/user_provider.dart';

import 'package:provider/provider.dart';

class AddGoalPage extends StatefulWidget {
  const new({super.key});

  @override
  State<AddGoalPage> createState() => _AddGoalPageState();
}

class _AddGoalPageState extends State<AddGoalPage> {
  String selectedCategorie = "voyage";
  DateTime? selectedDate;
  bool isLoading = false;
  TextEditingController nomController = TextEditingController();
  TextEditingController montantController = TextEditingController();
  GlobalKey<FormState> key = GlobalKey();

  String getGoalCategoryName(BuildContext context, String categorie) {
    switch (categorie.toLowerCase()) {
      case "voyage":
        return S.of(context).goalCategoryTravel;

      case "achat":
        return S.of(context).goalCategoryPurchase;

      case "urgence":
        return S.of(context).goalCategoryEmergency;

      case "autres":
        return S.of(context).goalCategoryOthers;

      default:
        return categorie;
    }
  }

  Future<void> addGoal() async {
    try {
      setState(() {
        isLoading = true;
      });

      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final montantCible = double.tryParse(montantController.text);
      final joursRestants = selectedDate!.difference(DateTime.now()).inDays;
      final nbrPeriodes = (joursRestants / 5).ceil();

      final montantConseille = montantCible! / nbrPeriodes;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(userProvider.idUser)
          .collection('objectifs')
          .add({
            'nom': nomController.text.trim(),
            'montantCible': double.tryParse(montantController.text),
            'categorie': selectedCategorie,
            'dateLimit': Timestamp.fromDate(selectedDate!),
            'montantActuel': 0.0,
            'status': "encours",
            'frequenceRappel': 5,
            'montantConseille': montantConseille.toInt(),
            'createdAt': Timestamp.now(),
          });

      setState(() {
        isLoading = false;
      });

      Navigator.of(context).pop();
    } catch (e) {
      print(e);
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> choisirDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.primaryLight,
        title: Text(
          S.of(context).new_objective,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: screenWith * 0.052,
            color: Colors.white,
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWith * 0.043,
          vertical: screenHeigth * 0.030,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: screenWith * 0.039,
                    color: AppColors.text,
                  ),
                ),
                SizedBox(height: screenHeigth * 0.010),
                TextFormField(
                  controller: nomController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.of(context).depensePage3;
                    }
                  },
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    hintText: S.of(context).goalExample,
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: screenWith * 0.034,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(screenWith * 0.032),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: screenHeigth * 0.015),
                Text(
                  S.of(context).target_amount,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: screenWith * 0.039,
                    color: AppColors.text,
                  ),
                ),
                SizedBox(height: screenHeigth * 0.010),
                TextFormField(
                  controller: montantController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.of(context).depensePage3;
                    }
                    final val = double.tryParse(value);
                    if (val == null) {
                      return S.of(context).invalid_amount;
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
                    hintText: S.of(context).enter_amount,
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: screenWith * 0.034,
                    ),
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
                    fontSize: screenWith * 0.039,
                  ),
                ),
                SizedBox(height: screenHeigth * 0.010),
                Wrap(
                  spacing: screenWith * 0.030,
                  runSpacing: screenHeigth * 0.012,
                  children: [
                    Categorie("voyage"),
                    Categorie("achat"),
                    Categorie("urgence"),
                    Categorie("autres"),
                  ],
                ),
                SizedBox(height: screenHeigth * 0.046),

                GestureDetector(
                  onTap: choisirDate,
                  child: Container(
                    height: screenHeigth * 0.066,
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedDate == null
                              ? S.of(context).choose_deadline
                              : DateFormat('dd/MM/yyyy').format(selectedDate!),
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const Icon(Icons.calendar_month),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: screenHeigth * 0.18),

                InkWell(
                  onTap: () {
                    if (key.currentState!.validate()) {
                      if (selectedDate == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(S.of(context).choose_deadline),
                          ),
                        );
                        return;
                      }
                      addGoal();
                      nomController.clear();
                      montantController.clear();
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
                              width: screenWith * 0.06,
                              height: screenHeigth * 0.028,
                              child: CircularProgressIndicator(
                                strokeWidth: screenWith * 0.005,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              S.of(context).add_objective,
                              style: TextStyle(
                                color: Colors.white,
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
        height: screenHeigth * 0.050,
        width: screenWith * 0.23,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(screenWith * 0.065),
        ),
        child: Center(
          child: Text(
            getGoalCategoryName(context, nom),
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
