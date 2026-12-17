import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/authentification/connexion_inscription_page.dart';
import 'package:mes_depenses/widget/awesome_dialog_error.dart';




class Forgotpasswordpage extends StatefulWidget {
  const Forgotpasswordpage({super.key});

  @override
  State<Forgotpasswordpage> createState() => _ForgotpasswordpageState();
}

class _ForgotpasswordpageState extends State<Forgotpasswordpage> {
  final TextEditingController emailController = TextEditingController();
  GlobalKey<FormState> _key = GlobalKey();

  bool estLoading = false;

Future<void> resetPassword() async {
  try {
    setState(() {
      estLoading = true;
    });

    await FirebaseAuth.instance.sendPasswordResetEmail(
      email: emailController.text.trim(),
    );

    setState(() {
      estLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Text(
          S.of(context).forgetPasswordPage1,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );

    await Future.delayed(const Duration(seconds: 2));

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const ConnexionInscriptionPage(),
      ),
    );
  } on FirebaseAuthException catch (e) {
    setState(() {
      estLoading = false;
    });

    print("Firebase Error : ${e.code}");

    if (e.code == 'user-not-found') {
      ShowDialog(
        context,
        "Aucun compte n'est associé à cette adresse e-mail.",
      );
    } else if (e.code == 'invalid-email') {
      ShowDialog(
        context,
        "Adresse e-mail invalide.",
      );
    } else {
      ShowDialog(
        context,
        "Une erreur est survenue. Veuillez réessayer.",
      );
    }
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
         S.of(context).forgetPasswordPage2 ,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: screenWith * 0.052,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 15),
        child: Form(
          key: _key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
             Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               Text(
               S.of(context).forgetPasswordPage3,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: screenWith * 0.035,
                ),
              ),

              SizedBox(height: screenHeigth * 0.018),
              TextFormField(
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return S.of(context).connexionPage2;
                  }

                  bool email = RegExp(
                    r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$",
                  ).hasMatch(value);

                  if (!email) {
                         S.of(context).connexionPage3;
                  }
                },
                decoration: InputDecoration(
                  hintText: S.of(context).connexionPage1,
                  hintStyle: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(screenWith * 0.025),
                    borderSide: BorderSide(color: AppColors.tabBackground),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(screenWith * 0.025),
                    borderSide: BorderSide(color: AppColors.tabBackground),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(screenWith * 0.025),
                    borderSide: BorderSide(color: AppColors.tabBackground),
                  ),
                ),
              ),
             ],),
             

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    if (_key.currentState!.validate()) {
                      resetPassword();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(screenWith * 0.025),
                    ),
                  ),
                  child: estLoading
                      ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                      : Text(
                          S.of(context).forgetPasswordPage4,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: screenWith * 0.040,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
