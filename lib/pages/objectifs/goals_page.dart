import 'package:flutter/material.dart';

import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/objectifs/add_goal_page.dart';
import 'package:mes_depenses/pages/objectifs/goal_atteint_page.dart';

import 'package:mes_depenses/pages/objectifs/list_goal_page.dart';

class GoalsPage extends StatefulWidget {
  const GoalsPage({super.key});

  @override
  State<GoalsPage> createState() => _GoalsPageState();
}

class _GoalsPageState extends State<GoalsPage> {
  bool isSeledcted = true;

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => AddGoalPage()));
        },
        child: Icon(Icons.add, color: Colors.white, size: 28),
      ),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.primaryLight,
        title: Text(
          S.of(context).my_objectives,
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
            horizontal: screenWith * 0.040,
            vertical: screenHeigth * 0.030,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Categorie(
                    S.of(context).inProgress,
                    () {
                      setState(() {
                        isSeledcted = true;
                      });
                    },
                    isSeledcted ? AppColors.primary : Colors.white,
                    isSeledcted ? Colors.white : Colors.black,
                  ),
                  SizedBox(width: screenWith * 0.057),
                  Categorie(
                    S.of(context).achieved2,
                    () {
                      setState(() {
                        isSeledcted = false;
                      });
                    },
                    isSeledcted ? Colors.white : AppColors.primary,
                    isSeledcted ? Colors.black : Colors.white,
                  ),
                ],
              ),
              SizedBox(height: screenHeigth * 0.050),
              Expanded(
                child: isSeledcted ? ListGoalsPage() : GoalAtteintPage(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget Categorie(
    String nom,
    void Function()? onTap,
    Color? bakgColor,
    Color? textColor,
  ) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: screenHeigth * 0.047,
        width: screenWith * 0.30,
        decoration: BoxDecoration(
          color: bakgColor,
          borderRadius: BorderRadius.circular(screenWith * 0.065),
        ),
        child: Center(
          child: Text(
            nom,
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
