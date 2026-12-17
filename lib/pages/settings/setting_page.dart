import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/authentification/connexion_inscription_page.dart';

import 'package:mes_depenses/pages/settings/modifier_profil_page.dart';

import 'package:mes_depenses/pages/settings/notifications_page.dart';
import 'package:mes_depenses/provider/language_provider.dart';
import 'package:mes_depenses/provider/user_provider.dart';
import 'package:mes_depenses/widget/awesome_dialog_error.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  bool isLoading = false;
  Future<void> supprimerCompte() async {
    try {
      setState(() {
        isLoading = true;
      });
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        setState(() {
          isLoading = false;
        });
        return;
      }
      final uid = user.uid;
      final expenses = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('expenses')
          .get();
      final objectifs = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('objectifs')
          .get();

      final settings = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('objectifs')
          .get();

      for (var doc in expenses.docs) {
        doc.reference.delete();
      }
      for (var doc in objectifs.docs) {
        doc.reference.delete();
      }
      for (var doc in settings.docs) {
        doc.reference.delete();
      }
      await FirebaseFirestore.instance.collection('users').doc(uid).delete();

      // suppression compte
      await user.delete();

      setState(() {
        isLoading = false;
      });
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => ConnexionInscriptionPage()),
        (route) => false,
      );
    } catch (e) {
      print(e);
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final langueProvider = Provider.of<LanguageProvider>(
      context,
      listen: false,
    );
    final userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.045,
            vertical: screenHeight * 0.045,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: screenHeight * 0.065,
                        width: screenWidth * 0.14,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(
                            screenWidth * 0.088,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "${userProvider.nom[0].toUpperCase()}",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.050,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.025),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${userProvider.nom.toUpperCase()}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.044,
                            ),
                          ),
                          Text(
                            "${userProvider.email}",
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.038,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => ModifierProfilPage()),
                      );
                    },
                    icon: Icon(Icons.edit, size: 20),
                  ),
                ],
              ),

              SizedBox(height: screenHeight * 0.032),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    S.of(context).notifications,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.039,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => NotificationsPage()),
                      );
                    },
                    icon: Icon(Icons.chevron_right),
                  ),
                ],
              ),

              Divider(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    S.of(context).profilPage1,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.039,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        langueProvider.local.languageCode == "fr"
                            ? S.of(context).profilPage2
                            : S.of(context).profilPage3,
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          afficherChoixLangue();
                        },
                        icon: Icon(Icons.chevron_right),
                      ),
                    ],
                  ),
                ],
              ),

              Divider(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    S.of(context).profilPage11,
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.039,
                    ),
                  ),
                  IconButton(
                    onPressed: () async {
                      await FirebaseAuth.instance.signOut();

                      if (!context.mounted) return;

                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (_) => ConnexionInscriptionPage(),
                        ),
                        (route) => false,
                      );
                    },
                    icon: const Icon(Icons.chevron_right, color: Colors.red),
                  ),
                ],
              ),
              Divider(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    S.of(context).delete_account_confirmation,
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.039,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      ShowDialogInfo(
                        context,
                        S.of(context).delete_account_confirmation,
                        S.of(context).delete_account_message,
                        () {
                          supprimerCompte();
                        },
                        () {},
                      );
                    },
                    icon: const Icon(Icons.chevron_right, color: Colors.red),
                  ),
                ],
              ),

              Divider(),

              Spacer(),

              Column(
                children: [
                  Text(
                    "Mes Dépenses",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: screenWidth * 0.041,
                    ),
                  ),
                  const SizedBox(height: 8),
                  FutureBuilder<PackageInfo>(
                    future: PackageInfo.fromPlatform(),
                    builder: (context, snapshot) {
                      final version = snapshot.data?.version ?? '...';
                      // Si tu veux aussi le numéro de build (+1), utilise :
                      // final buildNumber = snapshot.data?.buildNumber ?? '';
                      // "Version $version ($buildNumber)"

                      return Text(
                        "Version $version",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void afficherChoixLangue() {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    final langueProvider = Provider.of<LanguageProvider>(
      context,
      listen: false,
    );
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context).profilPage1,
                style: TextStyle(
                  fontSize: screenWith * 0.045,
                  fontWeight: FontWeight.bold,
                ),
              ),
              //  SizedBox(height:screenHeigth * 0.045),
              ListTile(
                leading: Icon(Icons.language),
                title: Text(
                  S.of(context).profilPage2,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: langueProvider.local.languageCode == "fr"
                    ? Icon(Icons.check, color: Colors.green)
                    : null,

                onTap: () {
                  langueProvider.changeLangue("fr");
                },
              ),
              ListTile(
                leading: Icon(Icons.language),
                title: Text(
                  S.of(context).profilPage3,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: langueProvider.local.languageCode == "en"
                    ? Icon(Icons.check, color: Colors.green)
                    : null,
                onTap: () {
                  langueProvider.changeLangue("en");
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
