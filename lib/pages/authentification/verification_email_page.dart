import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/authentification/connexion_inscription_page.dart';
import 'package:mes_depenses/pages/questions/questions_page.dart';
import 'package:mes_depenses/widget/awesome_dialog_error.dart';
import 'package:mes_depenses/widget/myButon.dart';

class VerificationEmailPage extends StatefulWidget {
  final String email;
  final String uid;
  const VerificationEmailPage({
    super.key,
    required this.email,
    required this.uid,
  });

  @override
  State<VerificationEmailPage> createState() => _ForgotpasswordpageState();
}

class _ForgotpasswordpageState extends State<VerificationEmailPage> {
  bool estLoading = false;

  bool estLoading2 = false;
  Future<void> verificationEmail() async {
    try {
      setState(() {
        estLoading = true;
      });
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;

      setState(() {
        estLoading = false;
      });
      if (user != null && user.emailVerified) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => QuestionsPage(uid: widget.uid)),
        );
      } else {
        ShowDialog(context, "Votre adresse email n'est pas encore vérifiée.");
      }
    } catch (e) {
      print("####################### ${e}");
      setState(() {
        estLoading = false;
      });
    }
  }

  Future<void> renvoyerEmail() async {
  try {
    setState(() {
      estLoading2 = true;
    });

    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      await user.sendEmailVerification();
    }

  } on FirebaseAuthException catch (e) {
    print("Firebase Error : ${e.code}");
  } catch (e) {
    print("Erreur : $e");
  } finally {
    if (mounted) {
      setState(() {
        estLoading2 = false;
      });
    }
  }
}

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(
          horizontal: screenWith * 0.07,
          vertical: screenHeigth * 0.03,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: screenHeigth * 0.03),
                Container(
                  height: screenHeigth * 0.06,
                  width: screenWith * 0.12,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(screenWith * 0.03),
                  ),
                  child: Icon(
                    Icons.email,
                    color: Colors.white,
                    size: screenWith * 0.06,
                  ),
                ),
                SizedBox(height: screenHeigth * 0.018),
                Text(
                  "Vérifier votre e-mail",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: screenWith * 0.058,
                  ),
                ),
                SizedBox(height: screenHeigth * 0.012),

                Text(
                  "Nous vous avons envoyé un lien de vérifications. Ouvrez votre boite mail pour activer votre compte",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: screenWith * 0.038,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: screenHeigth * 0.024),
                TextFormField(
                  enabled: false,
                  decoration: InputDecoration(
                    hintText: widget.email,
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                    prefixIcon: Icon(Icons.email),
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
              ],
            ),
            Column(
              children: [
                Mybuton(
                  onTap: () {
                    verificationEmail();
                  },
                  child: estLoading
                      ? SizedBox(
                          width: screenWith * 0.06,
                          height: screenHeigth * 0.028,
                          child: CircularProgressIndicator(
                            strokeWidth: screenWith * 0.005,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          "J'ai vérifé mon e-mail",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: screenWith * 0.040,
                          ),
                        ),
                ),
                SizedBox(height: screenHeigth * 0.028),
                InkWell(
                  onTap: () {
                    renvoyerEmail();
                  },
                  child: Container(
                    height: screenHeigth * 0.066,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: AppColors.primary, width: 1),
                    ),
                    child: estLoading2
                        ? Center(
                          child: SizedBox(
                            width: screenWith * 0.06,
                            height: screenHeigth * 0.028,
                            child: CircularProgressIndicator(
                              strokeWidth: screenWith * 0.005,
                              color: AppColors.primary,
                            ),
                          ),
                        )
                        : Center(
                            child: Text(
                              "Renvoyer l'email",
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: screenWith * 0.040,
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
    );
  }
}
