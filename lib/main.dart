import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/firebase_options.dart';
import 'package:mes_depenses/navigation/butom_navigation_bar.dart';
import 'package:mes_depenses/pages/acceuil/aceuil_page.dart';
import 'package:mes_depenses/pages/authentification/connexion_inscription_page.dart';

import 'package:mes_depenses/pages/questions/questions_page.dart';
import 'package:mes_depenses/provider/budget_provider.dart';
import 'package:mes_depenses/provider/language_provider.dart';
import 'package:mes_depenses/provider/monaie_budget.dart';
import 'package:mes_depenses/provider/notification_provider.dart';
import 'package:mes_depenses/provider/user_provider.dart';
import 'package:mes_depenses/services/notification_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr_FR', null);
  await NotificationService.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final prefs = await SharedPreferences.getInstance();
  final bool ouiDejaVu = prefs.getBool('deja_vu') ?? false;

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MonaieBudget()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => Budgetprovider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(
          create: (_) => NotificationProvider()..loadNotification(),
        ),
      ],
      child: MyApp(ouiDejaVu: ouiDejaVu),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool ouiDejaVu;
  const MyApp({super.key, required this.ouiDejaVu});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: Provider.of<LanguageProvider>(context).local,
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      debugShowCheckedModeBanner: false,
      home: _DemarrageGate(ouiDejaVu: ouiDejaVu),
    );
  }
}

class _DemarrageGate extends StatefulWidget {
  final bool ouiDejaVu;
  const _DemarrageGate({required this.ouiDejaVu});

  @override
  State<_DemarrageGate> createState() => _DemarrageGateState();
}

class _DemarrageGateState extends State<_DemarrageGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _verifierSession();
    });
  }

  Future<void> _verifierSession() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) =>
              widget.ouiDejaVu ? ConnexionInscriptionPage() : AceuilPage(),
        ),
      );
      return;
    }

    try {
      await user.reload();
      final currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser == null || !currentUser.emailVerified) {
        await FirebaseAuth.instance.signOut();
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => ConnexionInscriptionPage()),
        );
        return;
      }

      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(currentUser.uid)
          .get();

      if (!mounted) return;

      final data = doc.data() ?? {};
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.setName(data['nom'] ?? '');
      userProvider.setEmail(data['email'] ?? currentUser.email ?? '');
      userProvider.setId(currentUser.uid);

      final onboardingDone = data['onboardingCompleted'] != false;
      if (onboardingDone) {
        userProvider.setCurrency(
          data['currencyCode'] ?? 'EUR',
          data['currencyName'] ?? 'Euro',
          data['currencySymbole'] ?? '€',
        );
        userProvider.setBudget(data['budgetMaxe'] ?? 0);

        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => ButomNavigationBarPage(initialIndex: 0),
          ),
        );
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => QuestionsPage(uid: currentUser.uid),
          ),
        );
      }
    } catch (e) {
      debugPrint("Erreur vérification session : $e");
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => ConnexionInscriptionPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
          strokeWidth: 3,
        ),
      ),
    );
  }
}
