import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/authentification/forget_password_page.dart';

class Connexion extends StatefulWidget {
  final TextEditingController? emailController;
  final TextEditingController? passwordController;
  const Connexion({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  @override
  State<Connexion> createState() => _ConnexionState();
}

class _ConnexionState extends State<Connexion> {
  bool _obscurePassword = true;
  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).connexionPage1,
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: screenWith * 0.036,
          ),
        ),
        SizedBox(height: screenHeigth * 0.007),
        TextFormField(
          controller: widget.emailController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return S.of(context).connexionPage2;
            }
            bool email = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$")
                .hasMatch(value);

            if (!email) {
              return S.of(context).connexionPage3;
            }
          },
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(screenWith * 0.025),
              borderSide: BorderSide(color: AppColors.border),
            ),
            prefixIcon: Icon(Icons.email),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.border),
              borderRadius: BorderRadius.circular(screenWith * 0.025),
            ),
            hintText: S.of(context).connexionPage22,
          ),
        ),
        SizedBox(height: screenHeigth * 0.018),

        Text(
          S.of(context).connexionPage4,
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: screenWith * 0.036,
          ),
        ),
        SizedBox(height: screenHeigth * 0.007),
        TextFormField(
          obscureText: _obscurePassword,
          controller: widget.passwordController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return S.of(context).connexionPage5;
            }

            if (value.length < 4) {
              return S.of(context).connexionPage6;
            }
          },
          decoration: InputDecoration(
            hintText: S.of(context).connexionPage8,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
              icon: Icon(
                _obscurePassword ? Icons.visibility_off : Icons.visibility,
                color: AppColors.primaryLight,
              ),
            ),
            prefixIcon: Icon(Icons.lock_outline),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(screenWith * 0.025),
              borderSide: BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.border),
              borderRadius: BorderRadius.circular(screenWith * 0.025),
            ),
          ),
        ),
        SizedBox(height: screenHeigth * 0.002),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => Forgotpasswordpage()));
              },
              child: Text(
                S.of(context).connexionPage7,
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: screenWith * 0.038,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
