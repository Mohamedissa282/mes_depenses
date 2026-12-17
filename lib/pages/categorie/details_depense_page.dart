import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/color/categorie_color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/categorie/depense_page.dart';
import 'package:mes_depenses/provider/budget_provider.dart';
import 'package:mes_depenses/provider/user_provider.dart';
import 'package:mes_depenses/widget/awesome_dialog_error.dart';
import 'package:mes_depenses/widget/objectif_buton.dart';
import 'package:provider/provider.dart';

class DetailsDepensePage extends StatefulWidget {
  final String expenseId;
  final String categorie;
  final String note;
  final String date;
  final IconData? icon;
  final Color iconColor;
  final Color bgColor;
  final double montant;
  const DetailsDepensePage({
    super.key,
    required this.expenseId,
    required this.categorie,
    required this.note,
    required this.date,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.montant,
  });

  @override
  State<DetailsDepensePage> createState() => _DetailsDepensePageState();
}

class _DetailsDepensePageState extends State<DetailsDepensePage> {
  bool isLoading = false;
  Future<void> deleteExpense() async {
    try {
      setState(() {
        isLoading = true;
      });

      final budgetProvider = Provider.of<Budgetprovider>(
        context,
        listen: false,
      );
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      final uid = user.uid;
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('expenses')
          .doc(widget.expenseId)
          .delete();
      if (!mounted) return;
      setState(() {
        isLoading = false;
      });
      await budgetProvider.chargerDepensesDuMois(
        userProvider.idUser,
        userProvider.budegtMax,
      );
    } catch (e) {
      print(e);
      if (!mounted) return;
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    final userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.primaryLight,
        title: Text(
         S.of(context).details ,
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
            vertical: screenHeigth * 0.040,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
              
                  SizedBox(height: screenHeigth * 0.015),
                  Column(
                    children: [
                      Container(
                        height: screenHeigth * 0.097,
                        width: screenWith * 0.20,
                        decoration: BoxDecoration(
                          color: widget.bgColor,

                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Icon(
                          widget.icon,
                          color: widget.iconColor,
                          size: 34,
                        ),
                      ),
                      SizedBox(height: screenHeigth * 0.015),
                      Text(
                        "${widget.montant} ${userProvider.currencySymbole}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: screenWith * 0.055,
                        ),
                      ),

                      Text(
                        BaktaCegoryStyle.getExpenseCategoryName(
                                context,
                                widget.categorie,
                              ),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: screenWith * 0.038,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeigth * 0.030),

                  Container(
                    height: screenHeigth * 0.22,
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              S.of(context).category,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: screenWith * 0.040,
                                color: Colors.grey,
                              ),
                            ),

                            Text(
                              BaktaCegoryStyle.getExpenseCategoryName(
                                context,
                                widget.categorie,
                              ),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: screenWith * 0.038,
                                color: AppColors.text,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: screenHeigth * 0.008),
                        Divider(),
                        SizedBox(height: screenHeigth * 0.008),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              S.of(context).date,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: screenWith * 0.040,
                                color: Colors.grey,
                              ),
                            ),

                            Text(
                              "${widget.date}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: screenWith * 0.038,
                                color: AppColors.text,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: screenHeigth * 0.008),
                        Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              S.of(context).note,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: screenWith * 0.040,
                                color: Colors.grey,
                              ),
                            ),

                            Text(
                              widget.note.isEmpty
                                  ? "${S.of(context).no_note}"
                                  : "${widget.note}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: screenWith * 0.038,
                                color: AppColors.text,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Column(
                children: [
                  ObjectifButon(
                    child: Center(
                      child: Text(
                        S.of(context).edit,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWith * 0.039,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AjouteDepense(
                            isEdit: true,
                            expenseId: widget.expenseId,
                            montant: widget.montant,
                            note: widget.note,
                            categorie: widget.categorie,
                          ),
                        ),
                      );
                    },
                    bkgColor: AppColors.primary,
                    colorText: Colors.white,
                  ),
                  SizedBox(height: screenHeigth * 0.015),
                  InkWell(
                    onTap: () {
                      ShowDialogInfo(
                        context,
                        S.of(context).delete_expense_confirmation,
                        S.of(context).delete_expense_message,
                        () async {
                          await deleteExpense();
                          if (!mounted) return;
                          Navigator.of(context).pop();
                        },
                        () {},
                      );

                      //    if (!mounted) return;
                      //    Navigator.of(context).pop();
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
                                S.of(context).delete,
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
            ],
          ),
        ),
      ),
    );
  }
}
