import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/authentification/connexion_inscription_page.dart';
import 'package:mes_depenses/provider/language_provider.dart';
import 'package:provider/provider.dart';

class Page1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    double screenHeigth = MediaQuery.of(context).size.height;
     double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PopupMenuButton(
                icon: Icon(Icons.language, color: Colors.black, size: 28),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    onTap: () {
                      languageProvider.changeLangue("fr");
                    },
                    child: Text(
                      S.of(context).profilPage2,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  PopupMenuItem(
                    onTap: () {
                      languageProvider.changeLangue("an");
                    },
                    child: Text(
                      S.of(context).profilPage3,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => ConnexionInscriptionPage(),
                    ),
                  );
                },
                child: Text(
                  S.of(context).skip,
                  style: TextStyle(
                    fontSize: screenWidth * 0.043,
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          Lottie.asset("animation/animation2.json"),
          Text(
            S.of(context).onboardingTitle1,
            style: TextStyle(
              fontSize: screenWidth * 0.056,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            S.of(context).onboardingDescription1,
            style: TextStyle(
              fontSize: screenWidth * 0.036,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/*  













*/
