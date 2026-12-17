import 'package:flutter/material.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/provider/monaie_budget.dart';
import 'package:provider/provider.dart';

class Question2 extends StatefulWidget {
  const new({super.key});

  @override
  State<Question2> createState() => _Question2State();
}

class _Question2State extends State<Question2> {
  TextEditingController budgetController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    final userProvider = Provider.of<MonaieBudget>(context, listen: false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).questionPage7,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: screenWith * 0.043,
          ),
        ),
        SizedBox(height: screenHeigth * 0.005),

        Text(
          S.of(context).questionPage8,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
        ),
        SizedBox(height: screenHeigth * 0.026),
        TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return S.of(context).profilPage15;
            }
            final budget = double.tryParse(value);
            if (budget! <= 0) {
              return S.of(context).budgetError;
            }
          },
          controller: budgetController,
          onChanged: (value) {
            double budget = double.tryParse(value) ?? 0.0;
            userProvider.addBudget(budget);
          },
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: S.of(context).questionPage11,
            hintStyle: TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.grey[400],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(screenWith * 0.037),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
